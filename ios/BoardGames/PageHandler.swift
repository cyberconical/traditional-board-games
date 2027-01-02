import Foundation
import WebKit

/// Hands index.html from the app to the web view. With an address of its own, instead of a file path,
/// the page may use the camera and keep its settings. The page knows by this address that it runs in the app.
final class PageHandler: NSObject, WKURLSchemeHandler {
    static let scheme = "boardgames"

    func webView(_ webView: WKWebView, start task: any WKURLSchemeTask) {
        guard let url = task.request.url, url.path == "/index.html",
              let file = Bundle.main.url(forResource: "index", withExtension: "html"),
              let page = try? Data(contentsOf: file),
              let response = HTTPURLResponse(url: url, statusCode: 200, httpVersion: "HTTP/1.1", headerFields: [
                  "Content-Type": "text/html; charset=utf-8",
                  "Content-Length": String(page.count),
                  "Cache-Control": "no-store",
              ])
        else {
            task.didFailWithError(URLError(.fileDoesNotExist))
            return
        }
        task.didReceive(response)
        task.didReceive(page)
        task.didFinish()
    }

    func webView(_ webView: WKWebView, stop task: any WKURLSchemeTask) {}
}
