# Traditional board games

90 traditional and historic board games on a world map, in one HTML file. Pick a game, learn it on the board, then play it against the computer, someone next to you, or a friend on another phone without internet.

There is nothing to install, no account and no tracking, and it works offline. Only the links to Wikipedia and other sources need a connection.

Created by [@maru_concepts](https://www.instagram.com/maru_concepts/) with Claude Opus.

## Files

- `index.html`: everything, in one file.
- `sw.js`: a small helper that keeps the page on a phone for offline use. Only needed on a website, next to `index.html`.

## Open it

**Android and computers:** download `index.html` and open it in Chrome or another modern browser.

**iPhone and iPad:** iOS only previews downloaded HTML files and does not run the games in them. Use a hosted copy instead (see "Host it yourself"):

1. Open the page in Safari.
2. Tap Share, then **Add to Home Screen**.
3. Open it once from the new icon while you are still online. After that it opens without internet.

## Play on two phones

Any mix of iPhone and Android. The phones talk to each other directly, without a server.

1. Put both phones on the same Wi-Fi, or turn on a hotspot on one and join it with the other. It does not need internet.
2. Open the page on both and tap **Two phones**.
3. One phone taps **Show my code**, the other taps **Scan a code**. Then the first phone scans the code that appears on the second.
4. Open a game and tap **Play with your friend**.

Undo, restart and changing the game ask the other player first. If the link drops, the game is kept on the open page and goes on when you connect again.

If the phones do not find each other, let the other phone make the hotspot, turn off any VPN, and avoid guest or hotel Wi-Fi.

**Why not Bluetooth?** Safari on iPhone gives web pages no access to it, and in other browsers a page can only connect to gadgets, not act as one. Two web pages can therefore not find each other over Bluetooth.

## What you can do

- **Explore the map.** Each game sits near the place it is best known from. The map uses the Equal Earth projection, so countries appear at their true relative size.
- **Find a game for your group.** Filter by number of players, and use "More filters" to narrow the list further.
- **Learn.** Short lessons cover the goal, the pieces, how to move, and how to take or win. You try each step on the board.
- **Play.** Choose an easy or a stronger computer opponent, someone beside you, or a friend on another phone.
- **Pick your side.** Use "You play as" to choose who you start as, such as the tigers or the goats. Your choice is remembered for each game.
- **Watch.** Let the computer play both sides, and pause or step through the moves.
- **Use the guide.** It shows which pieces can move, where they can go, which are in danger, and a good move with the reason.
- **Go full screen.** Crowded boards such as Go can also be zoomed.
- **Read the history.** Every game page ends with a short history and a link to Wikipedia.

## The games

| Family | Games | Examples |
| --- | ---: | --- |
| Capture games | 19 | Checkers, Fanorona, Surakarta, Kōnane |
| Race games | 16 | Royal Game of Ur, Senet, Pachisi, Backgammon |
| Chess family | 12 | Chess, Xiangqi, Shogi, Janggi |
| Hunt games | 11 | Bagh-Chal, Fox and Geese, Adugo |
| Line and blocking games | 11 | Nine Men's Morris, Mu Torere, Shisima |
| Tile, card and dice games | 7 | Mahjong, Dominoes, Koi-Koi |
| Mancala games | 6 | Oware, Bao, Toguz Korgool |
| Crossing and solo games | 4 | Halma, Chinese Checkers, Peg Solitaire |
| Tafl games | 3 | Hnefatafl, Tablut, Brandubh |
| Go | 1 | Go |

82 games are playable on screen, and 81 of them on two phones (Peg Solitaire is for one player). The other eight have step-by-step instructions for playing with your own set: Mahjong, Dominoes, Koi-Koi, Dudo, Langur Burja, Kauda, Carrom and Chaturaji.

## Host it yourself

There is no build step, so any static host with https works. For GitHub Pages:

1. Put `index.html` and `sw.js` in the root of the repository.
2. Go to **Settings**, then **Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, then your main branch and the `/ (root)` folder.

## Good to know

- **Rules vary.** Many of these games have regional versions. This collection uses one version of each and notes some of the common differences.
- **Some rules are reconstructions.** For ten ancient games the original rules are lost or incomplete, so modern reconstructions are used.
- **Sources.** The main rules of 88 games were compared with at least one published source. Chess and Reversi were checked by counting the possible opening moves against known totals.
- **Histories.** The short histories were written for this project with English Wikipedia as the main reference. Three games, Kungser, Kauda and Langur Burja, have no page of their own there, so they link to a related one.
- **The computer is not an expert.** Its suggestions are sensible, but weakest in large games such as Go, Shogi and Janggi.
- **Times and difficulty are estimates**, and some map positions are only a rough guide.
- **Your settings stay with you.** The file saves a few preferences in your browser. When you play on two phones, only the pairing details and the game itself go to the other phone.

## Found a mistake?

Open an issue with the name of the game, what the file says, and a source for the correct rule. Corrections from people who grew up with a game are especially welcome.

## Credits

- Country shapes: [Natural Earth](https://www.naturalearthdata.com/), public domain, by way of [world-atlas](https://github.com/topojson/world-atlas)
- Map projection: Equal Earth, drawn with [d3-geo](https://github.com/d3/d3-geo)
- Typeface: Familjen Grotesk, SIL Open Font License 1.1
- Reading QR codes: [jsQR](https://github.com/cozmo/jsQR), Apache License 2.0
- Drawing QR codes: [QR Code Generator](https://github.com/kazuhikoarase/qrcode-generator) by Kazuhiko Arase, MIT License
