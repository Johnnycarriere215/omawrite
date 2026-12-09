# Omawrite

A dead-simple Markdown writing app built with Qt Quick and C++ that automatically follows system dark/light mode.

<img width="2948" height="3227" alt="screenshot-2026-06-23_15-24-08" src="https://github.com/user-attachments/assets/4e930c0d-edda-4046-b444-a59eff523329" />
<img width="2948" height="3227" alt="screenshot-2026-06-23_15-23-23" src="https://github.com/user-attachments/assets/8ced7c26-961b-4ded-b263-84403001a951" />

## What this fork adds

This fork builds on Omawrite to make it a better place to study and take notes,
while keeping the same calm, distraction-free writing feel.

- **Images in your notes.** Diagrams, screenshots, and photos show right in the
  document instead of as bare links, so notes can carry the visuals that help you
  learn. Paste, drag and drop, or press `Ctrl+Shift+I`; Omawrite saves the file
  next to your note and writes the Markdown for you. Click a picture to open it
  full size in your image viewer.
- **Live preview.** Markdown markers fade away while you write, so a note reads
  like a finished page, and they come back the moment the caret moves into them.
- **A caret you can always see.** The caret no longer vanishes next to hidden
  markers or under the mouse pointer. It stays full height and pulses gently,
  so you never lose your place.
- **A saved-files sidebar.** Recent notes are one click away, without digging
  through the file picker.
- **Follows your Omarchy theme on Linux.** Switch themes and Omawrite recolours
  itself to match, without a restart.

<img width="1280" height="720" alt="A study note in Omawrite with a water-cycle diagram shown inline" src="docs/screenshots/inline-images.png" />

## Install

Install via the Omarchy Package Repository via the `omawrite` package. It's installed by default in new installations of Omarchy (from Quattro forward).

That package is the original Omawrite. For this fork, download the Linux build
from [Releases](https://github.com/Johnnycarriere215/omawrite/releases), or build
it yourself (see [Build](#build)).

## Command line

`omawrite` opens an empty document and `omawrite FILE` opens a Markdown file.
`omawrite --help` answers in the terminal without opening a window.

## Shortcuts

- `Ctrl+S` saves. Unsaved documents use the XDG desktop portal file picker.
- `Ctrl+Shift+S` saves as.
- `Ctrl+O` opens a Markdown file through the portal picker.
- `Ctrl+P` opens the system print dialog.
- `Ctrl+N` opens a new Omawrite window.
- `Ctrl+Z`, `Ctrl+Shift+Z`, and `Ctrl+Y` handle undo and redo.
- `Super+F` toggles fullscreen. Qt maps this key as `Meta+F`.
- `Ctrl+F` searches the document. Use `Enter` or `Ctrl+G` for the next match and `Shift+Enter` for the previous match.
- `Ctrl+H` opens find and replace.
- `Ctrl+B`, `Ctrl+I`, and `Ctrl+Shift+X` toggle bold, italic, and strikethrough Markdown. `Ctrl+K` inserts a link.
- `Ctrl+Shift+I` inserts an image through the portal picker. You can also paste or drop one.
- `Ctrl+=` and `Ctrl+-` change the text size, `Ctrl+0` returns to the default.
  `Ctrl+scroll` does the same.
- `Ctrl+Shift+C` copies the rendered document as HTML, with plain text as a fallback.
- `Ctrl+?`, `Ctrl+/`, or `F1` shows the keyboard shortcut reference.
- In the unsaved-changes dialog, `C`, `D`, and `S` choose Cancel, Discard, and Save, with or without `Alt`. `Escape` cancels.

Once a document has been saved to a file, edits are auto-saved to that file a
moment after you stop typing, so `Ctrl+S` is rarely needed. Untitled drafts are
never auto-saved — they wait for an explicit save so Omawrite never picks a file
name for you. Unsaved drafts are recovered after an abnormal exit. Omawrite also
watches open files and warns before an external change can replace local work;
auto-save pauses until you reload, keep your version, or save. A recovered draft
is never auto-saved over its file — save it to keep it.

## Live preview and images

Markdown is styled as you write. Markers such as `**`, `_`, and `#` are hidden
so the text reads cleanly, and they reappear when the caret moves into them so
you can still edit them. A heading's `#` shows only while the caret is on its
line. The caret stays a full line tall beside hidden markers and pulses softly,
holding solid while you type. A click puts the caret right under the mouse's
I-beam pointer, so the pointer hides when you click or move the caret, and comes
back as soon as you move the mouse.

Images show inline, right in the document. Add one with `Ctrl+Shift+I`, by
pasting an image, or by dragging an image file into the window. A file copied or
dragged as its path (`/path/to/picture.png`, or a `file://` URL) counts too, as
some file managers hand files over that way. Pasted images are saved as PNG
files in an `images/` folder next to the note (or in `~/Pictures/Omawrite` for
an untitled draft), and Omawrite writes the Markdown link for you. Images inside
the note's folder are linked with a relative path, so the folder stays portable.
A new image shows as the picture as soon as the caret moves off its line.

Click a picture to open it in your default image viewer (`xdg-open`'s choice for
its file type). To edit an image's link, move the caret onto its line with the
arrow keys.

With the caret on an image's line, Omawrite shows the link text so you can edit it,
while the other images in the note stay drawn:

<img width="1280" height="720" alt="The caret on an image line shows its Markdown link for editing" src="docs/screenshots/image-link-editing.png" />

The sidebar lists recently saved files, so you can jump back to a note with one click.

On Linux, Omawrite follows the current Omarchy theme
(`~/.local/state/omarchy/current/theme/colors.toml`) and updates when the theme changes.

## Settings

The font button in the footer picks the writing font from any installed text font,
and Omawrite remembers the choice. IBM Plex Mono is the default.

Text follows the desktop text size — `omarchy display text size`, or GNOME's
`text-scaling-factor` — and re-flows without a restart. The default of 12px leaves
Omawrite at the size it is designed around; larger and smaller sizes scale from there.
`Ctrl+=`, `Ctrl+-`, and `Ctrl+scroll` set your own size on top of that, from 50% to
300% in browser-sized steps. It is remembered for the next window you open.

Omawrite speaks the language picked under Omarchy's Setup > Language and switches with it, without a restart. Right-to-left languages mirror the window. The translations live in `src/i18n/`, one JSON file per language keyed by the English text, and `src/i18n/en.json` lists every string to translate.

## Requirements

- Qt 6: `qt6-base` and `qt6-declarative` (which includes Qt Quick Controls)
- `xdg-desktop-portal` and a portal backend

The IBM Plex Mono font is bundled under the SIL Open Font License 1.1; see
`fonts/OFL.txt`. The font is copyright IBM Corp.

## Build

For a local build, install the Qt requirements above, a C++17 compiler such as `gcc`, `cmake`, and `make`. `bin/build` configures and builds into `build/`, and `bin/test` builds and runs the Qt test suite through `ctest`.

```sh
./bin/test
./build/omawrite
```

`bin/test` runs the Qt test suite with the offscreen platform, so it does not
require an active graphical session. To open a file with the local build:

```sh
./build/omawrite path/to/document.md
```
