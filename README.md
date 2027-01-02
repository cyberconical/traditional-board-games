# Traditional board games

280 traditional and historic board games on a world map, in one HTML file. You can play 274 of them: against the computer, with someone next to you, or on two phones without internet.

**[Open the games](https://traditional-board-games.netlify.app/)** · [What changed](CHANGELOG.md)

![Three phone screens: the world map, the list of boards, and the timeline](images/overview.png)

Nothing to install, no account, no ads, no tracking.

Created by [@maru_concepts](https://www.instagram.com/maru_concepts/) with Claude Opus.

## Five things to try

### 1. Learn a 4,500-year-old game in two minutes

Search for **Royal Game of Ur** and tap it. A short lesson starts on the board itself:

1. **The goal.** Bring all 7 pieces off the board first.
2. **Which way you go.** Arrows show your path across the board.
3. **How you move.** You throw the dice and make the move yourself. The dot shows where you can land.

![The first three lesson steps of the Royal Game of Ur](images/learn-ur.png)

Know it already? Tap **Skip**. Want to see a whole game first? Tap **Watch**.

### 2. Trap the tigers, with or without tips

Open **Bagh-Chal** from Nepal and tap **Play**. You place goats, and the computer moves the tigers. Rings and dots show what you can do, and a good move is marked. Tap **Hide tips** when you want to think for yourself. The rules stay the same.

![Bagh-Chal with tips on the left and without tips on the right](images/tips-bagh-chal.png)

### 3. Play dominoes on two phones

This works on a train or a campsite, without internet, on any mix of iPhone and Android. Open the page once on each phone while you are online.

1. Join the same Wi-Fi, or turn on a hotspot on one phone and join it with the other.
2. On the first phone tap **Two phones**, then **Show my code**. Your friend scans it with the normal camera.
3. Tap **Next: scan their code** and scan the code that appears on your friend's phone.
4. Open **Dominoes** and tap **Invite**.

![An invitation on one phone, then both phones in the same game of dominoes](images/two-phones-dominoes.png)

If a phone asks about devices on your local network, tap **Allow**. If a page reloads or the Wi-Fi drops for a moment, the phones find each other again and the game goes on.

Does it still not connect? Turn on the **Admin view** on the About page of both phones, try again, then tap **Copy log**. The log shows what the link did. It holds no addresses, codes, names or games, and it stays on your phone until you copy it.

### 4. See how chess grew up

Tap **Timeline** and pick **Chess**. Lines show which game grew out of which: Chaturanga from India, then Shatranj in Persia, then Chess in Europe. Dashed lines are likely, not certain.

![The family tree of chess, the same on the map, and the family part of the Shatranj page](images/timeline-chess.png)

Tap **Show on the map**, then **Play**, and watch the games appear around the world:

![The timeline moving on the map](images/timeline.gif)

### 5. Find a game for tonight

Tap a number for your group and use **More filters**.

| You are looking for | Some of what you get |
| --- | --- |
| 2 players, 10 minutes or less, no luck | Tapatan, Shisima, Hare and Hounds, Picaria |
| 3 players | Dominoes, Snakes and Ladders, Yut Nori, Ludo |
| Something for yourself | Peg Solitaire, Triangle Solitaire, Frogs and Toads |
| Easy, short and from Africa | Achi, Felli, Yoté, Shisima |
| A real challenge | Xiangqi, Tori Shōgi, Toguz Korgool, Byzantine Chess |

## On a bigger screen

![Hnefatafl next to the world map in a desktop browser](images/desktop.png)

## The games

| Family | Games | Playable | For example |
| --- | ---: | ---: | --- |
| Capture games | 71 | 71 | Checkers, Fanorona, Surakarta, Kōnane |
| Line and blocking games | 47 | 47 | Nine Men's Morris, Mu Torere, Gomoku |
| Hunt games | 41 | 41 | Bagh-Chal, Fox and Geese, Adugo |
| Race games | 37 | 37 | Senet, Pachisi, Backgammon |
| Mancala games | 31 | 31 | Oware, Bao, Toguz Korgool |
| Chess family | 27 | 27 | Chess, Xiangqi, Shogi, Janggi |
| Crossing and solo games | 10 | 10 | Halma, Peg Solitaire |
| Tile, card and dice games | 7 | 1 | Dominoes |
| Tafl games | 6 | 6 | Hnefatafl, Tablut, Brandubh |
| Go | 3 | 3 | Go, Atari Go, Sunjang Baduk |

They come from Asia (127), Europe (74), Africa (49), the Americas (24) and the Pacific (6). Mahjong, Koi-Koi, Dudo, Langur Burja, Kauda and Carrom are marked "Coming soon". You can already read how they are played.

## Your privacy

The page is built to be as local and private as possible.

- **On your phone:** your settings, an unfinished two-phone game, a one-time key for finding your friend again, and a copy of the page for offline use. With the Admin view on, also a connection log. One button on the About page deletes all of it.
- **To your friend's phone:** only your moves and the game itself, sent directly and encrypted. There is no game server.
- **To the web host:** what any website sees when you open it, such as your internet address. That is Netlify, or GitHub if you open the page from GitHub Pages.

## Run your own copy

There is no build step. Put these two files on any web host with https:

| File | What it does |
| --- | --- |
| `index.html` | The whole collection |
| `sw.js` | Keeps a copy on the phone, so the page opens without internet |

For GitHub Pages, go to **Settings**, then **Pages**, choose **Deploy from a branch**, and pick `main` and `/ (root)`.

You can also download `index.html` and open it in a browser on a computer. iPhones only preview downloaded files, so use the web page there.

## Good to know

- **Rules vary.** Many games have local versions. This collection uses one version of each and notes common differences.
- **Sources.** Every game page explains where its rules come from. 147 games follow rules recorded in the [Ludii Games Database](https://ludii.games/). For 43 games the rules were written from general knowledge with a link for further reading, and not compared line by line.
- **Some rules were filled in.** Old descriptions often leave gaps. The game page says when a game is a modern reconstruction.
- **Dates are not all of the same kind.** For many games only the year they were first written down is known. The timeline marks these with an open dot, because they are often much older.
- **The computer is not an expert.** It is weakest in very large games such as Go and Alea Evangelii.

## Found a mistake?

Open an issue with the name of the game, what the page says, and a source for the correct rule. Corrections from people who grew up with a game are especially welcome.

## Credits

- Rules research: Ludii Games Database, Digital Ludeme Project. All texts, boards and code here are our own.
- Country shapes: [Natural Earth](https://www.naturalearthdata.com/), public domain, by way of [world-atlas](https://github.com/topojson/world-atlas)
- Map projection: Equal Earth, drawn with [d3-geo](https://github.com/d3/d3-geo)
- Typeface: Familjen Grotesk, SIL Open Font License 1.1
- Reading QR codes: [jsQR](https://github.com/cozmo/jsQR), Apache License 2.0
- Drawing QR codes: [QR Code Generator](https://github.com/kazuhikoarase/qrcode-generator) by Kazuhiko Arase, MIT License
