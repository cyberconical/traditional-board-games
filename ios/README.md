# Traditional board games for iPhone and iPad

Version 4.5. The app contains the whole collection, so it works without internet. It needs iOS 17.5 or later.

It builds with Xcode 26.6, and GitHub tests it in an iPhone simulator after every change on this branch. It has not been tried on a real iPhone yet.

## Put it on your iPhone

You need a Mac with Xcode 16 or later and a cable.

1. Open `BoardGames.xcodeproj`.
2. Click **BoardGames** at the top left, then **Signing & Capabilities**. Choose your name under **Team**. If Xcode says the identifier is taken, change `com.maruconcepts.boardgames` to one of your own.
3. Connect your iPhone, choose it at the top of the window, and press the play button.
4. The first time, the iPhone asks you to turn on **Developer Mode** and to trust your own certificate (Settings, General, VPN & Device Management).

With a free Apple account the app runs for 7 days, then you press play again. TestFlight and the App Store need the paid Apple Developer Program, and Xcode 26 or later.

## Try this first

These parts depend on a real iPhone:

- **Two phones, app and web page.** Show the code in the app and scan it with the other phone. iOS asks for the camera and for devices on your local network. Tap Allow both times.
- **Two phones, app and app.** On the second phone tap Two phones, then Scan a code.
- Lock one phone for a minute during a game, then unlock it. The game should go on.
- Open a Wikipedia link. It should open on top of the app.

## Update the games

`BoardGames/index.html` is the same file as on the website. Replace it with the newer one, then raise **Version** under General.

## What is inside

| File | What it does |
| --- | --- |
| `index.html` | All games, the map and the two-phone link |
| `GamesViewController.swift` | Shows the page, allows the camera, keeps the screen on while linked, opens outside links |
| `PageHandler.swift` | Hands the page from the app to the web view |
| `BoardGamesApp.swift` | Starts the app |
| `Assets.xcassets` | App icon, also for dark and tinted Home Screens |
| `PrivacyInfo.xcprivacy` | Tells Apple that the app collects nothing |
| `BoardGamesUITests` | The checks that GitHub runs: About, a game, saved settings, the two-phone code and outside links |
| `Licences.txt` | Licences of the typeface and the QR code parts |

## App Store

Apple sometimes rejects apps that are mainly a web page (guideline 4.2, Minimum Functionality). This one works offline and uses the camera and the local network, which helps, but approval is not certain.
