<p align="center">
  <img src="assets/omagram.svg" alt="" width="112">
</p>

<h1 align="center">Omagram</h1>

<p align="center">
  <b>An unofficial Telegram client that lives in your <a href="https://omarchy.org">Omarchy</a> desktop, not in another window.</b><br>
  Reply from the bar with a voice note, a round video or a sticker; know who wrote from the sound alone;
  act on a message from its notification. Keyboard-first, in your theme.
</p>

![Omagram: the quick view under the bar, a notification, and a sound of their own for each person](preview.png)

![service](https://img.shields.io/badge/omarchy-service-blue) ![bar widget](https://img.shields.io/badge/omarchy-bar--widget-blue) ![overlay](https://img.shields.io/badge/omarchy-overlay-blue)

> **Unofficial, and a risk to know about.** Omagram is not made, endorsed or supported by Telegram.
> It is built on TDLib, Telegram's own client library, and you sign in with an API id of your own.
> Telegram places accounts that sign in from unofficial clients "under observation" and may limit
> accounts that misuse the API. Omagram uses the API as an ordinary client does, but the risk is
> yours to take.

## What makes it different

- **Answer from the bar.** The quick view opens under Omagram's mark, or over everything on a key.
  Find a chat by typing, then reply in words, with files or a picture you copied (`Ctrl+V`), with
  one of your recent stickers, or with a voice or round video message recorded on the spot. Voice and round video messages play right there, a round
  video moving in a big circle while you point at it or listen; photos and videos open over the
  whole screen, and older messages come as you scroll up. Close it in the
  middle of a conversation and for the next hour it opens back on that chat, with anything unsent.
- **Know who wrote without looking.** Every person has a notification sound of their own: a couple
  of soft drops generated from who they are. The same person always sounds the same, and a busy day
  never rings in your ears. Do Not Disturb silences them.
- **Notifications that do the work.** One per chat, with the photo, sticker or video that came in
  beside the text, and buttons to mark it read, mute the chat for an hour or react with 👍 without
  opening anything. Reply opens the quick view on that chat.
- **Built for Omarchy.** Your theme's colours with text kept readable, the keyboard first everywhere,
  every shortcut yours to change, global keys registered with Hyprland without touching your config,
  and silent sending per chat that your other Telegram apps follow.
- **Read in stealth.** Turn it on for a chat (its menu, or its info) and reading it here tells no
  one: nothing is marked read, no "typing…" goes out, a voice message you play stays unlistened, and
  the unread count stays put on all your devices. The mask button above the chat switches it on and
  off (`Ctrl+Shift+G`, or the chat's menu), lit while it is on, and the chat list shows the mask too;
  mark it read yourself when you choose (the ✓✓ button above the chat, `Ctrl+Shift+K`, or its menu). Sending a message there
  still counts as having read it, as Telegram has it.
- **Emoji by name, in three languages.** The emoji panel finds emoji, symbols and kaomoji by their
  English, Ukrainian or Russian names and keeps the ones you use and your skin tone. Reactions to your
  messages count as seen when you open the chat, instead of one by one.

## Everything else

- **Chats** — your chat list with folders as tabs (make, change, reorder and delete folders in
  Settings: the kinds of chats a folder takes, what it leaves out, chats always or never in it), pinned, muted and archived chats, unread
  counts (or mark a chat unread), and drafts that follow you to your other devices. Pin (`p`),
  archive (`a`) and mute (`m`) from the keyboard, or right-click a chat. Start a chat with a
  contact or anyone's @username, or create a group or a channel (`Ctrl+Shift+N`, or the pencil).
  Your chat with yourself is Saved Messages, and a forum group opens on its topics; a channel
  post's comments and the replies to a message open the same way (`c`, or the bar under it).
  Mark a whole chat read from the ✓✓ button above it, its menu or its info, and block or unblock
  a person (or a bot) from the same menu or info. In a wide window the sidebar button at the top
  left (`Ctrl+Shift+C`) puts the chat list away and brings it back, letting the open chat use the
  whole window. In a narrow window the chat list and the chat take
  turns, with a back arrow above the chat, and the buttons beside the message box that no longer
  fit move into a ⋯ menu.
- **Chat info** — a panel (`Ctrl+I`) with a person's bio, username and phone, or a group's
  description and invite link; its members; and everything shared in it: photos and videos,
  files, links, voice messages, music and GIFs. Leave a group, or clear or delete a chat, from it.
- **Messages** — send, reply, edit, forward, pin, react and delete (for you or for everyone),
  or select several and act on them at once: one reaction (`Shift+R`) goes on the whole selection,
  and one forward can go to several chats at once rather than one at a time. Read ticks, "typing…", last seen and the pinned
  message above the chat, with read state kept in sync with your other devices. Right-click a
  message (or press `m`) for everything Telegram allows on it: translation, who reacted to it, and
  in a group who has seen yours. Send without sound (one message, or everything in a chat set to silent sending with `Ctrl+Shift+B`, which the message box
  shows plainly), at a time you pick or once the other person is online (`Ctrl+Alt+Enter`). Search finds public
  groups and channels by name too; one you open is joined from the bar that takes the message box's
  place. The + button (`Ctrl+Shift+A`) sends a poll or a quiz, dice, a person's contact card, or a
  location: coordinates, or a Google Maps or OpenStreetMap link pasted in; stop a poll of yours from
  its menu. A message that could not be sent offers to try again from its menu. Inline bots work
  as in Telegram's apps: type `@gif cats` (or any inline bot's name and a space) at the start of the
  message box and pick from the results with the arrows and `Enter`.
- **Rich messages** — formatting (typed the way Telegram's own apps read it: `**bold**`,
  `__italic__`, `~~strikethrough~~`, `||spoiler||`, `` `code` ``, `[text](address)`, or with the keys
  below), links, mentions and hashtags, spoilers, link previews (shown as you type, under or above the text, or left out), polls
  you can vote in, places, contacts, albums, service messages ("Ann joined the group"), and
  bots' buttons and keyboards. Web links open in your browser; Telegram links open in Omagram.
  Typing `@` in a group suggests who to mention, and `/` suggests the commands of the chat's bots.
- **Media** — photos (with a full-size viewer), videos, GIFs, files, round video notes and
  voice messages with a waveform, played at 1×, 1.5× or 2× (`.`, or the chip beside them). Send photos, videos, music and files with `Ctrl+O`, by dropping
  them on the chat, or by pasting files copied in a file manager or a copied picture (`Ctrl+V`): they wait
  above the message box, which holds their caption, and go as albums of up to ten (`Ctrl+Shift+O` and
  `Ctrl+Shift+V` send them as files). Record voice
  messages (`Ctrl+R`) and round video messages (`Ctrl+Shift+R`). A file's menu opens it with its app or saves it to Downloads.
- **Emoji** — an emoji panel beside the message box (`Ctrl+;`), from the Omarchy emoji picker plugin's
  data and search: emoji, symbols and kaomoji found by their English, Ukrainian or Russian names, the
  ones you use most first, your skin tone kept (`Alt+0`–`Alt+5`). Type `:name` in a message for emoji
  suggestions, and choose **More reactions…** in a message's menu to find any reaction the chat allows.
- **Account** — Settings has your profile (change your name, username, bio and photo; a photo is cut
  to a centred square); privacy (who sees your last seen, photo, number, bio and birthday, who can
  find you by number, call you or add you to groups: Enter goes Everybody → My contacts → Nobody and
  keeps the exceptions you made), blocked users, two-step verification (turn it on with a hint and
  a recovery email, change the password, turn it off), how long you may be away before Telegram
  deletes the account, and after how long messages disappear in chats you start; notifications for private chats, groups and channels, and whether they show
  the message text; whether reactions to your messages count as seen once you open the chat (they do, unless you say
  otherwise); what downloads by itself (photos, GIFs and round video messages; videos and files
  up to 10 or 50 MB); how much Omagram keeps on this computer (and clears the cache), every device
  signed in to your account (sign any of them out), and signs you out here.
- **Proxies** — Settings → Connection adds SOCKS5, HTTP and MTProto proxies, or one from its
  t.me/proxy link, shows how fast each answers and which is in use; `Backspace` removes one. The
  sign-in screen takes a proxy link too, for where Telegram is blocked, and a proxy link in a chat
  asks before it is used.
- **Secret chats** — start one from a person's info. Like every Telegram secret chat it lives on
  this computer only; its info shows the encryption key to compare with the other device.
- **Stories** — the stories of the people and channels you follow, above the chat list
  (`Ctrl+Shift+S`): photos and videos one after another. Watching one shows you among its
  viewers, as in any Telegram app. Posting stories needs an official app.
- **Stickers and GIFs** — favorite stickers (`F` on a sticker in the picker, or a sticker's menu in a chat),
  a sticker set added from a sticker someone sent (`A` in the picker), static, animated (TGS) and video (WebM) stickers, custom emoji, and a
  picker with your recent stickers, your GIFs (or GIFs found through Telegram's @gif, as its own
  apps search them) and your installed sets.
- **Search** — chats in every list, and messages in all chats or in the open one.
- **Notifications** — one per chat, replaced as messages arrive and withdrawn when you read
  them anywhere, with the chat's photo beside them, or a thumbnail of a photo, sticker or video
  just sent. **Open** opens the chat; **Reply** opens the quick view on it; **Mark as
  read**, **Mute for an hour** and **👍** (a reaction to the message) work without opening anything.
  Each person has a quiet sound of their own, two or three soft low pops picked from who they are,
  so you can tell who wrote without looking and a busy day never rings in your ears; Settings picks
  what makes them (Drop, Pop or Knock, or none) and a person's info can play theirs or give them
  another. Not while Do Not Disturb is on.
  Telegram's own mute settings, Omarchy's Do Not Disturb and Omagram's own **Mute
  notifications** (in the bar menu) all apply.
- **In the bar** — Omagram's mark, with a dot while unmuted chats have unread messages. Left
  click opens the quick view under it; right click opens a menu: **Open Omagram**, **Mute
  notifications** (nothing pops up and nothing sounds until you turn it back on — the unread
  dot carries on, and Telegram's own settings are untouched) and **Quit**, which closes the
  window and lets the background service go until you reach for Omagram again.
- **Quick view** — in the bar's panel, or as an overlay on a key: find a chat by typing, read its
  latest messages and answer without leaving what you are doing — in words, with files or a picture
  you copied (`Ctrl+V`, or `Ctrl+Shift+V` to send them as files; they wait above the message box and
  `Esc` takes them away), with one of your recent stickers, or with a voice or round video message
  recorded on the spot (`Enter` sends it, `Esc` throws it away). Voice and round video messages play right there, a sticker someone sent
  shows bigger under the pointer, a round video moves in a big circle while you point at it or listen
  to it, and photos, videos and GIFs show as small sharp pictures that open
  over the whole screen (a video plays in your own video player). Scroll up for older messages.
  Close it in a chat and for the next hour it opens there again, with anything you had not sent;
  Omagram's mark in its corner opens the whole window.

Calls cannot be taken in Omagram: TDLib carries a call's signalling but no voice engine. An
incoming call is shown so you can decline it or answer in another Telegram app.

## Requirements

Omarchy with Hyprland 0.56 or newer, and these packages (most are already on a stock install):

```bash
sudo pacman -S --needed qt6-multimedia qt6-multimedia-ffmpeg qt6-lottie libsecret python-gobject qrencode
```

TDLib is not packaged for Arch, so Omagram builds the exact version it was tested with (1.8.67)
into your home directory. That needs, once:

```bash
sudo pacman -S --needed git cmake gperf clang openssl zlib
```

## Install

```bash
omarchy plugin add https://github.com/ReidenXerx/omarchy-omagram.git --enable
~/.config/omarchy/plugins/reidenxerx.omagram/bin/omagram-build-tdlib
```

The build takes about ten minutes and roughly 2 GB of memory per parallel job (it picks the
job count from your memory). Nothing is installed system-wide and nothing needs root:
the library ends up in `~/.local/share/omagram/lib/`. `omagram-build-tdlib --check` tells you
whether a usable library is installed.

Omagram shows up in the app launcher (Super + Space) by itself: when the shell starts it, it writes
`~/.local/share/applications/omagram.desktop`, which opens this copy of the plugin.

Optionally add Omagram to the Omarchy menu (Trigger → Omagram):

```bash
~/.config/omarchy/plugins/reidenxerx.omagram/bin/omagram-menu-install
```

## Sign in

1. Create your own API id at [my.telegram.org](https://my.telegram.org) → *API development
   tools*. Telegram requires every client to use its own id; Omagram does not ship one.
2. Open Omagram — search for it in the app launcher (Super + Space), from the menu, by
   right-clicking the bar icon, or with
   `/usr/bin/python3 ~/.config/omarchy/plugins/reidenxerx.omagram/bin/omagram`.
3. Enter the API id and hash, then your phone number, the code Telegram sends you, and your
   two-step verification password if you have one. Or choose **Use a QR code instead** and scan
   it with Telegram on your phone (Settings → Devices → Link Desktop Device); drawing the code
   needs `qrencode`.

The API id and hash go straight into your keyring; they are never written to a file.

## Keys

These are the defaults. **Every one of them can be changed in Settings** — the gear in the chat
list, or `Ctrl+,`: choose an action, press Enter and then the new keys (A adds a key, Backspace
removes one, R resets it). Settings shows when two actions would fight over the same keys, and its
own keys never change, so a bad choice can always be undone. Your choices are kept in
`~/.config/omagram/settings.json`.

**Window**

| key | action |
|---|---|
| `Ctrl+K` / `Ctrl+F` | search chats and messages |
| `Ctrl+Shift+F` | search in the open chat |
| `Alt+↑` / `Alt+↓` | previous / next chat |
| `Ctrl+PgUp` / `Ctrl+PgDn`, `Ctrl+[` / `Ctrl+]` | previous / next folder tab |
| `Ctrl+1` / `Ctrl+2` / `Ctrl+3` | chat list / messages / composer |
| `Ctrl+Shift+C` | show or hide the chat list in a wide window |
| `Ctrl+;` or `Ctrl+.` | the emoji panel: emoji, symbols and kaomoji by name |
| `Ctrl+M` | jump to the next message that mentions you |
| `Ctrl+Shift+E` | jump to the next reaction to your messages you have not seen |
| `Ctrl+Shift+J` | go to a date in the chat (today, yesterday, 1 Sep, 01.09.2026) |
| `Ctrl+Shift+M` | mute or unmute the open chat |
| `Ctrl+Shift+D` | set messages in the open chat to disappear after a day, a week or a month |
| `Ctrl+Shift+B` | silent sending in the open chat, on or off: Telegram's own setting, so your other apps follow it |
| `Ctrl+Shift+G` | read the open chat in stealth, on or off: nothing is marked read and no "typing…" goes out |
| `Ctrl+Shift+K` | mark everything in the open chat as read (in a stealth chat too) |
| `Ctrl+Shift+P` | go to the pinned message |
| `Ctrl+I` | the chat's info (`Tab` switches its tabs, `Enter` opens, `Esc` closes) |
| `Ctrl+Shift+N` | start a chat, a group or a channel (`Enter` opens or adds, `Ctrl+Enter` goes on) |
| `Alt+←` | from a forum's topic back to its topics, from comments back to their post |
| `Ctrl+,` | settings |

**Chat list**

| key | action |
|---|---|
| `↑` `↓` or `j` `k`, `g` / `G` | move, first / last |
| `Enter`, `l` or `→` | open the chat (or the message found) |
| `/` | search |
| `[` / `]` | previous / next tab |
| `p` | pin or unpin |
| `a` | archive or unarchive |
| `m` | mute or unmute |
| `Menu` or `Shift+F10` | the chat's menu (so does a right click) |
| `Tab` | go to the open chat |

**Messages**

| key | action |
|---|---|
| `↑` `↓` or `j` `k` | select a message |
| `Enter` or `o` | download or open its media |
| `Space` | play or pause |
| `r` / `e` / `y` | reply / edit yours / copy |
| `Shift+R` | react: find one by name, on the message or on everything selected |
| `f` / `p` / `s` | forward / pin or unpin / save its file to Downloads |
| `Shift+Y` | copy a link to the message |
| `c` | the post's comments, or the replies to the message |
| `.` | voice and video messages at 1×, 1.5× or 2× |
| `x` | select or unselect (so does Ctrl+click); `Shift+R`, `f`, `y` and `d` then act on everything selected |
| `m`, `Menu` or `Shift+F10` | the message's menu (so does a right click) |
| `d` or `Delete` | delete (press again to confirm) |
| `Esc` | back, one step at a time: clear the selection, leave scheduled messages or a topic, then the chat list |
| `i` | back to the message box |

**Composer**

| key | action |
|---|---|
| `Enter` / `Shift+Enter` | send / new line |
| `Ctrl+Shift+Enter` | send without sound |
| `Ctrl+B` / `Ctrl+Shift+I` | **bold** / __italic__ around the selection (again takes it off) |
| `Ctrl+Shift+X` / `Ctrl+E` / `Ctrl+Shift+H` | ~~strikethrough~~ / `code` / \|\|spoiler\|\| |
| `Ctrl+L` | a link: the selection becomes its text, then type the address |
| `Ctrl+Shift+L` | the link preview: under the text, above it, or none |
| `Ctrl+Alt+Enter` | send later or when they are online; scheduled messages are listed there too |
| `↑` in an empty composer | edit your last message |
| `Esc` | cancel a reply, an edit or the files waiting to go; with nothing to cancel, back to the chat list |
| `Ctrl+O` / `Ctrl+Shift+O` | attach photos / send files uncompressed |
| `Ctrl+Shift+A` | a poll, dice, a contact card or a location |
| `Ctrl+V` / `Ctrl+Shift+V` | with files or a picture copied: attach them / send them as files |
| `Ctrl+S` | stickers (arrows or `hjkl`, `Tab` switches sets, `Enter` sends) |
| `Ctrl+R` | record a voice message (`Enter` sends, `Esc` cancels) |
| `Ctrl+Shift+R` | record a round video message (`Enter` starts, then sends) |

**Menus and questions** — in a menu `↑` `↓` or `j` `k` choose, `Enter` picks, `Esc` closes, and
`1`–`8` pick a quick reaction. When the bar above the message box asks something (deleting,
joining a group, opening a file that could run a program), `Enter` answers yes and `Esc` no. In
the forward dialog, type to find a chat, `↑` `↓` or `Ctrl+N` `Ctrl+P` choose and `Enter` forwards;
`Tab` or `Ctrl+Space` ticks as many chats as you like and `Enter` then forwards to all of them.

**From anywhere** — pick keys for the quick view (as an overlay or in the bar's panel) and for
opening Omagram in Settings → *Shortcuts that work anywhere*. Omagram registers them with Hyprland
while it runs, never writes them into your Hyprland config, leaves combinations you already use
alone (Settings shows them as taken), and only ever removes bindings it made. Or bind the commands
yourself:

```bash
omarchy-shell shell toggle reidenxerx.omagram '{}'   # the quick view as an overlay
omarchy-shell reidenxerx.omagram.panel toggle        # the quick view in the bar's panel
```

In the quick view: type to search, `↑` `↓` or `Ctrl+J` `Ctrl+K` to choose, `Enter` to answer and
`Enter` again to send. In a chat, `Ctrl+R` records a voice message and `Ctrl+Shift+R` a round
video message (`Enter` sends it, `Esc` throws it away), `Ctrl+S` opens your recent stickers,
`Ctrl+V` pastes files or a picture you copied (`Ctrl+Shift+V` as files),
`Ctrl+P` plays the newest voice or round video message (again to stop; a round video shows big
while it plays), `Ctrl+O` opens the chat
in the window and `Esc` goes back. Over a photo or video: `←` `→` step through them, `Enter` plays
a video in your video player, `o` opens the chat in the window and `Esc` closes.

## How it is put together

- **`bin/omagramd`** — the service. It holds the Telegram session through TDLib and serves
  the window, the bar and the overlay over a Unix socket. Omarchy's shell keeps it running;
  the window starts it too if needed, and only one instance ever runs.
- **`bin/omagram`** — opens or focuses the window, a separate Quickshell process with its own
  Hyprland class `omagram`, so it tiles and takes window rules like any application.
  `omagram --chat <id>` opens it at a chat, and `omagram --desktop-entry` keeps its entry in the
  app launcher up to date (the shell service runs it whenever it starts).
- **`shell/`** — the parts that live inside Omarchy's shell: the service entry, the bar widget,
  and the quick view it shows in its panel and in the overlay.

## Privacy and security

- **Your data stays on your machine**, in `~/.local/share/omagram` (TDLib's database, encrypted
  with a key kept in your keyring, downloaded files, and in `sent/` the voice and video messages you
  send, so your own messages play from them) and `~/.cache/omagram` (the
  TDLib build, unpacked animated stickers, and the small silent animations that round videos move
  with in the quick view). Omagram sends nothing anywhere except to Telegram.
- **Omagram in the app launcher.** The shell writes `~/.local/share/applications/omagram.desktop`.
  It rewrites that file only while it is Omagram's own (marked `X-Omagram-Managed`) and out of
  date, never replaces a file there that it did not write, and keeps `NoDisplay=true` if you set
  it to take Omagram off the launcher.
- **Secrets are never in files, command lines or logs.** The API id, hash and database key
  move through `secret-tool` on stdin and stdout. TDLib's own log is off, because at higher
  verbosity it records message text.
- **Only you can talk to the service.** Its socket is `0600` in your runtime directory, and it
  checks every connection's user id.
- **The microphone and camera are used only while you record.** A voice or round video message
  records from the moment you start it until you send it or throw it away, in the window or in
  the quick view, which shows a bar the whole time; one you throw away is deleted at once.
- **Telegram content is shown as text.** Names and previews are rendered as plain text, message
  formatting is escaped before it is drawn, and notification bodies are escaped, because
  Omarchy's notifications render markup and links. Links lead only to web and mail addresses
  (opened in your browser) or inside Omagram; joining a group, starting a bot and opening a file
  that could run a program (a script, an executable, a `.desktop` file, a web page) ask first.
- **Bounded and checked.** Every request is validated field by field; network strings, lists
  and animated stickers are size-capped; files you send must be regular, readable files of at
  most 2 GB outside Omagram's own database; helpers run by absolute path as argument lists,
  never through a shell.
- **The library is only loaded if it is safe to.** `libtdjson.so` is used only if it is a
  regular file you own that nobody else can write, in directories you own.

`bin/plugin_safety.py` is a shared safety library vendored unchanged into each of these plugins.

```bash
python3 tests/state_test.py     # TDLib objects → what the UI sees, hostile values
python3 tests/daemon_test.py    # the service on a sandboxed socket with a fake TDLib
python3 tests/notify_test.py    # notifications with a fake bus
python3 tests/media_test.py     # preparing voice and video messages
python3 tests/settings_test.py  # settings and global shortcuts, with Hyprland faked
python3 tests/install_test.py   # the menu entries, the window's runtime root, the launcher entry
node tests/model-test.js        # the window's list, message and menu logic
node tests/keymap-test.js       # shortcuts: parsing, matching, clashes
```

## Remove

```bash
bin/omagram-menu-install remove                 # if you added the menu entries
omarchy plugin remove reidenxerx.omagram
rm ~/.local/share/applications/omagram.desktop  # its entry in the app launcher
rm -rf ~/.local/share/omagram ~/.cache/omagram  # the session, downloads and the TDLib build
secret-tool clear service omagram               # the API id, hash and database key
```

Removing the data does not end the session on Telegram's side: to do that, terminate it from
Settings → Devices in another Telegram app.

## Support

If Omagram is useful to you, you can support its development on [Donatello](https://donatello.to/DuduPhudu).

## License

MIT. TDLib is © Aliaksei Levin and Arseny Smirnov, under the Boost Software License 1.0;
Omagram downloads and builds it on your machine and does not redistribute it. Omagram is an
independent project and is not affiliated with Telegram.
