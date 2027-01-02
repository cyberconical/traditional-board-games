# Change log: Traditional board games

Newest version first.

## Version 4.5 (2 January 2027)

**New**

- The **version number** is now at the top of the About page. Before, it was hidden in the last line about the makers.

**Corrected on the About page**

- It named only Netlify as the host. The page is also on GitHub Pages, and GitHub is now named for people who open it from there.
- "No app" is now "nothing to install".
- The list of saved settings now also names the closed welcome note.

**In preparation**

- An iOS app with the same games. It is not available yet. This page already has the wording the app needs.

## Version 4.4 (31 December 2026)

**Fixed: the first scan**

- The page gave up after 25 seconds. If a phone was still asking "Allow devices on your local network?", the first try failed and the second one worked. The page now keeps trying for three minutes and links about a second after you tap Allow.
- That question now comes up earlier, while the code is on the screen. If the browser holds the link back, the page says so and tells you what to tap.
- The second code can now be scanned with the normal camera too. Before, only the camera inside the page could read it.
- If the camera picture stays black or freezes, the page starts the camera again.
- The screen stays on while you scan.

**Fixed: losing each other**

- If a phone's connections were cut while the page stayed open, for example by a locked screen or a new Wi-Fi address, the phones often never found each other again. Now both phones look for a new way at once, without scanning.
- A phone that wakes up checks the link right away instead of waiting for silence.
- If they still cannot find each other, **Scan again** needs one scan instead of two for the next 20 minutes. The game goes on at the same position.

**New**

- **Connection log**, in the Admin view on the About page. It shows step by step what the link did, with a **Copy log** button there and in the two-phone window.
- The log runs only while the Admin view is on. It holds times, the kind of browser and what the link did. It never holds addresses, codes, names, games or moves. It stays on your phone, forgets lines after a day, and is deleted when you turn the Admin view off.

**Not proven yet**

- These faults were found with two simulated phones on their own network, in Chrome and partly in Safari's engine, not on real iPhones or Android phones. Whether they are the cause on real phones is what the connection log will show.

**Checked**

- All games were opened, learned and played in Safari's engine too, not only in Chrome. No problems.

## Version 4.3 (31 December 2026)

**New**

- **Timeline**, a third tab next to Map and Boards. 243 games run from oldest to newest, and 37 of unknown age are listed at the end. A filled dot means the game dates from then. An open dot means it was first written down then and is often much older.
- Lines show which game grew out of which. Pick a family, such as Chess, to see its full tree. Dashed lines are likely links, not certain ones.
- **Show on the map**: the map moves through time as you scroll, or by itself with Play.
- Game pages have a "Family" part: what the game grew out of and what it led to.

**Fixed: two phones**

- Pulling the list down at the top reloaded the page and ended the link. That is now blocked while two phones are linked.
- If a page is reloaded or closed by accident, it finds the other phone again by itself within a second or so, without scanning. A game in progress goes on at the same position. This works for 20 minutes and needs one of the two pages to stay open.
- If that fails, there is a Reconnect button.
- The code to scan appears faster.

**Fixed: games and computer players**

- Janggi: you could pass while in check, so the general could be taken and the game never ended.
- Mig-Mang: taken pieces change sides, and that did not count as taking. Games could end as a draw too early.
- Patolli: the computer blocked its own pieces and lost to random moves. It now plays sensibly.
- Mensch ärgere Dich nicht: a somewhat better computer player.
- Gioco dell'Orso, Haretavl, Hund efter Hare, Hare and Hounds, Uxrijn Ever and Kaooa: the stronger computer and the tips now play these perfectly.
- Three Wikipedia links led nowhere.
- Games that seat more people at a real board than on this screen now say so.

**Checked**

- No game appears twice. Shashki and Jekab, and Shisima and Ring, have the same rules but come from different places. Their pages now say so.

## Version 4.2 (31 December 2026)

**Changed**

- "Move freely" is gone. One button now says **Hide tips** or **Show tips**. Without tips you see no rings, dots or suggested moves, but the rules still apply and the computer still plays.
- The five-step guide explains the new button.

**Brought back**

- The lesson page **Which way you go**, with arrows for the direction of play, in 41 games. It was in version 3 and was left out of 4.0 and 4.1 by mistake.
- The tips button inside the lessons, lost in the same way.

## Version 4.1 (31 December 2026)

**New**

- Dominoes can be played, for 2 to 4 players, with hidden tiles. That makes 274 playable games.
- "Coming soon" badge on Mahjong, Koi-Koi, Dudo, Langur Burja, Kauda and Carrom.
- Five-step guide for new visitors. It can be skipped at any time.
- About page: what stays on the phone, what goes to the friend's phone, what the web host sees, and a button that deletes everything saved.
- Admin view, off by default: board sizes, e-ink comparison, drawing instructions, and filters for size and equipment.
- The opponent (Computer, Same phone, Two phones) is chosen right above the board.

**Fixed**

- Two phones: a locked phone or a gap in the Wi-Fi no longer ends the link. The phones find each other again by themselves.
- Two phones: an unfinished game is saved and goes on after linking again.
- Two phones: a friend can no longer start a game on your screen without asking. There is an invitation first.
- Play: the computer no longer moves before you tap Start or make a move.
- French Solitaire and Peg Solitaire no longer freeze the page while looking for a hint.
- Race games: a button brings in a new piece when your own piece stands on the start square.
- The two-phone status bar is back at the top of the screen.

## Version 4.0 (31 December 2026)

**New**

- 190 new games, for a total of 280, of which 273 could be played.
- Chaturaji, the four-player war game, can be played.
- New filters for region and for playable games.
- Two phones: a message appears if the other phone still has an older page.

**Fixed**

- Long games are no longer cut off after a fixed number of moves.
- Surakarta and Lau Kata Kati count the pieces when nobody can make progress.
- Backgammon asks which die to use when both can take a piece off.
- Dara: pieces in a row of three are protected.

**Lost by mistake**

- The lesson page "Which way you go" and the tips button inside lessons. Both are back in 4.2. The status bar moved to the bottom, and back to the top in 4.1.

## Version 3 (30 December 2026)

The version that was live on Netlify before 4.0. It had 90 games, 82 of them playable.

- Lesson page "Which way you go".
- "Tips on" and "Tips off" button, also inside the lessons.
- The two-phone status bar is at the top of the screen.

## Version 2 (30 December 2026)

The first version on GitHub. It had 90 games, 82 of them playable.

- Play on two phones, linked directly by scanning codes.
- The page is saved on the phone and opens without internet.
- A friend can join by scanning the code with the phone's normal camera.

## Version 1 (29 December 2026)

The first saved version, one HTML file to open on your own device. It had 90 games, 82 of them playable.

- World map that shows every country at its true relative size.
- Search, and filters such as the number of players.
- Learn, Play and Watch for every playable game, with a guide that marks the moves.
- Play against the computer, easy or stronger, or against someone next to you.
- Full screen, rules, sources and a short history for each game.

---

Dates for versions 1 to 3 come from the saved files, the GitHub history and the Netlify upload. Those files carried no version number, so the numbers 1 and 2 were given afterwards.
