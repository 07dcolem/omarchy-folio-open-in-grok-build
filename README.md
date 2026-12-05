# Open in Grok Build (Omarchy Folio)

Adds an **Open in Grok Build** item to the Folio (Files) context menu on
[Omarchy](https://omarchy.org/) when you right-click a single folder. It is
not shown for a multi-selection or for a right-click on empty space. Choosing
it opens a terminal with Grok Build in that folder.

It prefers the mise `grok` shim so a launch from the file manager uses the
same Grok Build as a login shell. It starts the terminal with
`xdg-terminal-exec`, falling back to kitty and other terminals if needed.

![The Folio context menu, with Open in Grok Build under Compress](screenshots/context-menu.png)

## Requirements

- [Omarchy](https://omarchy.org/) Linux with Folio (Files)
- [Grok Build](https://github.com/xai-org/grok-build) (`grok` on `PATH`, or the mise shim at `~/.local/share/mise/shims/grok`)

## Install

```bash
git clone https://github.com/07dcolem/omarchy-folio-open-in-grok-build.git
cd omarchy-folio-open-in-grok-build
./install.sh
```

Then press F5 in an open Folio window, or close and reopen Folio.

Super+Shift+F still opens Files on stock Omarchy (it may now be Folio rather
than Nautilus).

The plugin is copied to:

```
~/.local/share/folio/plugins/grok-build/
```

Nothing is written under `/usr/share/omarchy/` or `~/.config/omarchy/`.

## Remove

```bash
./uninstall.sh
```

Then press F5 in Folio, or close and reopen it.

That deletes only the plugin folder. Grok Build itself is left installed.

## License

MIT. See [LICENSE](LICENSE).
