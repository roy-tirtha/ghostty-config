"""Compare published PNG pairs with Pillow, including clocks and variable output."""
from pathlib import Path
from PIL import Image, ImageChops

ASSETS = Path(__file__).resolve().parents[1] / "assets"


def difference(a, b):
    diff = ImageChops.difference(a, b)
    r, g, b = diff.split()
    mask = ImageChops.lighter(ImageChops.lighter(r, g), b)
    return sum(mask.histogram()[1:]), mask.getbbox()


for path in sorted((ASSETS / "reference").glob("*.png")):
    a, b = [Image.open(folder / path.name).convert("RGB")
            for folder in (path.parent, ASSETS / "screenshots")]
    assert a.size == b.size == (2212, 1486)
    count, box = difference(a, b)
    print(f"{path.stem:10} {count:7,} changed pixels    bounds {box}")
    if path.stem == "git":
        # Prompt, working tree, log and diff. Exclude the right-hand clocks.
        region = (0, 0, 1850, 1486)
        assert difference(a.crop(region), b.crop(region))[0] == 0
    if path.stem == "welcome":
        # Left column containing the original owl lettering and block glyphs.
        region = (0, 0, 400, 680)
        assert difference(a.crop(region), b.crop(region))[0] == 0
