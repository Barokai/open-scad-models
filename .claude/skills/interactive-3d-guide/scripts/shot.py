#!/usr/bin/env python3
"""Screenshot views of an interactive 3D guide with headless Chrome, and optionally
put several of them side by side into one image for the README.

Every step and view of a guide has an id; opening the page at `#id` shows it without
animation, so each screenshot is one Chrome call.

Usage:
    python shot.py docs/x.html pads felt --out tmp/                   # tmp/pads.png, tmp/felt.png
    python shot.py docs/x.html pads felt --out tmp/ --sheet images/x-pads.png --cols 2

--sheet needs Pillow (pip install pillow). It crops each shot to the 3D stage
(--crop, in screenshot pixels) and scales it to --tile before pasting.
Chrome is found on PATH, in the CHROME variable, or in its default install path.
Three.js and the font load from a CDN, so the machine needs internet access.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def find_chrome():
    for c in (os.environ.get("CHROME"),
              r"C:\Program Files\Google\Chrome\Application\chrome.exe",
              r"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe",
              "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
              shutil.which("google-chrome"), shutil.which("chromium"), shutil.which("chrome")):
        if c and os.path.isfile(c):
            return c
    sys.exit("Chrome not found: set CHROME to its executable.")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("page")
    ap.add_argument("views", nargs="+", help="step or view ids")
    ap.add_argument("--out", default=".", help="folder for the screenshots")
    ap.add_argument("--size", default="1280x1000", help="window size, WxH")
    ap.add_argument("--wait", type=int, default=6000, help="virtual time budget in ms")
    ap.add_argument("--sheet", help="also write the shots side by side to this PNG")
    ap.add_argument("--cols", type=int, default=2)
    ap.add_argument("--crop", default="58,170,1222,812", help="x0,y0,x1,y1 of the stage in a 1280x1000 shot")
    ap.add_argument("--tile", default="800x441", help="size of each tile in the sheet")
    a = ap.parse_args()

    chrome, out = find_chrome(), Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    url = Path(a.page).resolve().as_uri()
    w, h = a.size.split("x")
    profile = tempfile.mkdtemp(prefix="guide-chrome-")
    shots = []
    try:
        for v in a.views:
            png = (out / f"{v}.png").resolve()
            subprocess.run([chrome, "--headless=new", "--disable-gpu-sandbox", "--use-angle=swiftshader",
                            "--enable-unsafe-swiftshader", "--hide-scrollbars", "--no-first-run",
                            f"--user-data-dir={profile}", f"--window-size={w},{h}",
                            f"--virtual-time-budget={a.wait}", f"--screenshot={png}", f"{url}#{v}"],
                           capture_output=True, timeout=120)
            if not png.is_file():
                sys.exit(f"No screenshot for #{v}.")
            print(png)
            shots.append(png)
    finally:
        shutil.rmtree(profile, ignore_errors=True)

    if a.sheet:
        from PIL import Image
        box = tuple(int(x) for x in a.crop.split(","))
        tw, th = (int(x) for x in a.tile.split("x"))
        tiles = [Image.open(p).convert("RGB").crop(box).resize((tw, th), Image.LANCZOS) for p in shots]
        rows = -(-len(tiles) // a.cols)
        sheet = Image.new("RGB", (min(a.cols, len(tiles)) * tw, rows * th))
        for i, t in enumerate(tiles):
            sheet.paste(t, (i % a.cols * tw, i // a.cols * th))
        sheet.save(a.sheet, optimize=True)
        print(a.sheet)


if __name__ == "__main__":
    main()
