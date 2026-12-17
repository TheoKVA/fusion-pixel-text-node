# Fusion Typography Tool

A simple web-based typography tool for DaVinci Resolve's Fusion.

![The struggle](assets/img_1.jpg)

If you know this struggle, you're in the right place.

Getting font sizes to match your original design in Fusion can be surprisingly frustrating. 

If you want to deal with fonts in pixels, this tool takes care of the math for you. Set your desired text size in pixels, select your font, and generate the expressions needed to reproduce it accurately in Fusion. No more guessing, no more manually calculating font metrics.

**[Launch the Web App →](https://theokva.github.io/fusion-pixel-text-node/)**

### Curious about the math?

Want to know what's happening under the hood? I wrote an article explaining how font sizing works, what makes Fusion different, and how I figured out the scaling logic behind it.

**[Read the full story on Medium →](https://medium.com/@TheoKVA/cracking-the-mystery-of-font-sizes-in-davinci-resolve-fusion-5578d09c97cf)**

## Features

- Set your typography size directly in pixels.
- Generate expressions for existing Text+ nodes.
- Generate a fully configured Text+ node, ready to copy and paste into the Fusion Node Graph.
- Automatic handling of line spacing, character tracking, and positioning.
- No installation, no login, no ads. Just a browser and your installed fonts.

## How to use

![alt text](assets/img_2.jpg)

1. Open the web app.
2. Configure your typography settings.
3. Choose one of the following methods:

### Method 1: Existing Text+ Node
Already have a Text+ node in your composition? Simply copy the generated expressions and paste them into the corresponding parameters of your existing node.

### Method 2: Prebuilt Text+ Node
Prefer a ready-to-use solution? Copy the generated Text+ node and paste it directly into your Fusion Node Graph. All the relevant expressions and settings are already configured for you.

![alt text](assets/img_3.jpg)

## Requirements

- DaVinci Resolve with Fusion
- A Chromium-based browser with Local Font Access API support.
- Permission to access your locally installed fonts.

## License

Copyright © 2026 Théo Francart

This project is licensed under the GNU General Public License v3.0 (GPL-3.0). You are free to use, modify, and redistribute this software under the terms of the license.

See LICENSE for details.

## Disclaimer

This is an independent project and is not affiliated with, endorsed by, or sponsored by Blackmagic Design.

DaVinci Resolve and Fusion are trademarks of their respective owners.