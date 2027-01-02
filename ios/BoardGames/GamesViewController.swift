import SafariServices
import UIKit
import WebKit

/// Shows the games. They all live in index.html, which is part of the app, so nothing is loaded from the internet.
final class GamesViewController: UIViewController {
    private static let start = URL(string: "\(PageHandler.scheme)://localhost/index.html")!
    private var webView: WKWebView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let configuration = WKWebViewConfiguration()
        configuration.setURLSchemeHandler(PageHandler(), forURLScheme: PageHandler.scheme)
        // The camera picture for scanning a friend's code plays inside the page, without an extra tap.
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        configuration.userContentController.add(self, name: "screen")
        configuration.userContentController.addUserScript(
            WKUserScript(source: Self.wakeLock, injectionTime: .atDocumentStart, forMainFrameOnly: true))

        webView = WKWebView(frame: view.bounds, configuration: configuration)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        webView.allowsLinkPreview = false
        // No white flash in dark mode while the page starts.
        webView.isOpaque = false
        webView.backgroundColor = .systemBackground
        webView.scrollView.backgroundColor = .systemBackground
        #if DEBUG
        webView.isInspectable = true
        #endif

        webView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        view.addSubview(webView)
        webView.load(URLRequest(url: Self.start))
    }

    /// The page asks for a screen wake lock while two phones are linked. This passes the wish on to iOS.
    private static let wakeLock = """
    (() => {
      const locks = new Set(), tell = on => webkit.messageHandlers.screen.postMessage(on);
      class Lock extends EventTarget {
        type = 'screen';
        released = false;
        async release() {
          if (this.released) return;
          this.released = true;
          locks.delete(this);
          if (!locks.size) tell(false);
          this.dispatchEvent(new Event('release'));
        }
      }
      const wakeLock = {
        async request() {
          if (document.visibilityState != 'visible') throw new DOMException('The app is not visible', 'NotAllowedError');
          const lock = new Lock;
          locks.add(lock);
          tell(true);
          return lock;
        }
      };
      Object.defineProperty(Navigator.prototype, 'wakeLock', { configurable: true, get: () => wakeLock });
      document.addEventListener('visibilitychange', () => {
        if (document.visibilityState == 'hidden') for (const lock of [...locks]) lock.release();
      });
    })();
    """
}

extension GamesViewController: WKScriptMessageHandler {
    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        if message.name == "screen", let on = message.body as? Bool {
            UIApplication.shared.isIdleTimerDisabled = on
        }
    }
}

extension GamesViewController: WKNavigationDelegate {
    /// Links to Wikipedia and other sources open in a Safari sheet, so the game stays where it is.
    func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction) async -> WKNavigationActionPolicy {
        guard let url = action.request.url else { return .cancel }
        if url.scheme == PageHandler.scheme { return .allow }
        if url.scheme == "https" || url.scheme == "http" {
            present(SFSafariViewController(url: url), animated: true)
        }
        return .cancel
    }

    /// A new page starts without a wake lock.
    func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
        UIApplication.shared.isIdleTimerDisabled = false
    }

    /// iOS may close the page to free memory. The page then goes back to a linked phone and a saved game by itself.
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        webView.reload()
    }
}

extension GamesViewController: WKUIDelegate {
    /// iOS itself asks for the camera once. This only skips a second question from the web view.
    func webView(_ webView: WKWebView, decideMediaCapturePermissionsFor origin: WKSecurityOrigin,
                 initiatedBy frame: WKFrameInfo, type: WKMediaCaptureType) async -> WKPermissionDecision {
        origin.protocol == PageHandler.scheme && type == .camera ? .grant : .deny
    }
}
