# App icons, in ducktyping.dev's pixel style: 32x32 art (the favicon's grid)
# scaled 32x to 1024. One shared backdrop, a marsh half an hour before
# sunrise (the SceneLegalLight palette), and a subject per icon:
#   AppIcon          the dawn itself: sun under the tree line, cattails
#   AppIcon-Mallard  the favicon's drake head, pixel for pixel
#   AppIcon-Teal     blue-winged teal drake: slate head, white crescent
#   AppIcon-Deer     whitetail buck, head-on
#   AppIcon-Squirrel fox squirrel on a log, acorn in hand
#   AppIcon-Turkey   strutting tom, fan up
#   AppIcon-Pheasant ring-necked rooster: green head, red face, white collar
#   AppIcon-Goose    Canada goose: long black neck, white chinstrap
#   AppIcon-Crane    sandhill crane standing in the shallows, red crown
# Writes the asset catalog icon sets plus small previews for the in-app picker.
#   uv run --with pillow tools/gen-icons.py
import json, os, math
from PIL import Image

ROOT = os.path.join(os.path.dirname(__file__), "..")
ASSETS = os.path.join(ROOT, "App", "Assets.xcassets")
N = 32

def hexc(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4)) + (255,)

# ── backdrop ────────────────────────────────────────────────────────────────
SKY = [  # (rows, colour): night overhead, colour at the horizon
    (4, "#081210"), (4, "#0b1815"), (3, "#10201c"), (3, "#14262a"),
    (3, "#1a2a2a"), (2, "#2c3333"), (2, "#4a3d33"), (2, "#7a5638"), (1, "#b06a38"),
]
HORIZON = sum(r for r, _ in SKY)  # 24
GROUND = "#0a1512"
WATER = ["#0b1a1e", "#0a171a", "#091416", "#081210"]

def backdrop(sun=True, trees=True):
    img = [[None] * N for _ in range(N)]
    y = 0
    for rows, c in SKY:
        for _ in range(rows):
            for x in range(N): img[y][x] = hexc(c)
            y += 1
    for yy in range(HORIZON, N):
        for x in range(N): img[yy][x] = hexc(WATER[min(len(WATER) - 1, (yy - HORIZON) // 2)])
    # stars
    for (x, yy) in [(4, 2), (13, 4), (27, 1), (21, 6), (8, 8), (30, 9)]:
        img[yy][x] = hexc("#8fb0a2")
    if sun:  # glow just under the tree line, a sliver on the water
        for yy in range(HORIZON - 4, HORIZON):
            for x in range(N):
                d = math.hypot((x - 22) / 1.6, (yy - HORIZON) * 1.0)
                if d < 6:
                    a = (6 - d) / 6 * 0.55
                    r, g, b, _ = img[yy][x]
                    img[yy][x] = (int(r + (255 - r) * a), int(g + (180 - g) * a), int(b + (84 - b) * a), 255)
        for x in range(18, 27): img[HORIZON + 1][x] = hexc("#ffb454")
        for x in range(20, 25): img[HORIZON + 3][x] = hexc("#e0823d")
        for x in range(21, 24): img[HORIZON + 5][x] = hexc("#7a5638")
    if trees:  # ragged tree line on the horizon
        line = [0, 1, 1, 2, 3, 2, 1, 1, 2, 2, 1, 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0, 0, 0, 1, 2, 3, 3, 2, 1, 1, 2]
        for x in range(N):
            for k in range(line[x] + 1):
                img[HORIZON - k][x] = hexc(GROUND)
    return img

def put(img, x, y, c):
    if 0 <= x < N and 0 <= y < N and c is not None: img[y][x] = hexc(c) if isinstance(c, str) else c

def rect(img, x, y, w, h, c):
    for yy in range(y, y + h):
        for xx in range(x, x + w): put(img, xx, yy, c)

def grid(img, rows, pal, ox=0, oy=0, mirror=False):
    """ASCII art; '.' is transparent. mirror: rows are the left half, reflected."""
    for y, row in enumerate(rows):
        full = row + row[::-1] if mirror else row
        for x, ch in enumerate(full):
            if ch != "." and ch != " ": put(img, ox + x, oy + y, pal[ch])

def cattail(img, x, top, lean=0):
    for y in range(top, HORIZON + 3): put(img, x + (lean if y < top + 3 else 0), y, "#06100c")
    rect(img, x - 1 + lean, top + 1, 3, 5, "#2a1c12")
    put(img, x + lean, top, "#06100c")

# ── subjects ────────────────────────────────────────────────────────────────

def dawn():
    img = backdrop()
    for x, top, lean in [(3, 13, 0), (6, 10, 0), (9, 15, 0), (27, 12, 0), (30, 16, 0)]:
        cattail(img, x, top, lean)
    # a decoy pair on the water
    for dx in (12, 15):
        rect(img, dx, HORIZON + 3, 3, 1, "#0f1d18")
        put(img, dx + 2, HORIZON + 2, "#0f1d18")
    return img

def mallard(head="#1fbf7e", sheen="#2bd98e", shadow="#178a59", bill=True, teal=False):
    img = backdrop(sun=True)
    # the favicon drake, rect for rect (head up/right, chest to the bottom)
    oy = 3
    for (x, y, w, h) in [(12, 6, 8, 2), (10, 8, 12, 2), (8, 10, 16, 2), (8, 12, 16, 2), (8, 14, 14, 2), (10, 16, 10, 2)]:
        rect(img, x, y + oy, w, h, head)
    for (x, y, w, h) in [(12, 6, 6, 2), (10, 8, 7, 2), (8, 10, 6, 2)]:
        rect(img, x, y + oy, w, h, sheen)
    for (x, y, w, h) in [(8, 15, 14, 1), (10, 16, 10, 2)]:
        rect(img, x, y + oy, w, h, shadow)
    rect(img, 17, 10 + oy, 3, 3, "#06110d"); put(img, 17, 10 + oy, "#bfe6d3")
    if teal:
        # the white crescent in front of the eye, top of head darker
        for (x, y) in [(21, 9), (22, 10), (22, 11), (22, 12), (22, 13), (22, 14), (21, 15)]:
            put(img, x, y + oy, "#f0f5f1")
        rect(img, 12, 6 + oy, 8, 1, "#2c3448")
        # dark bill
        rect(img, 24, 12 + oy, 6, 2, "#3b464f"); rect(img, 24, 14 + oy, 5, 2, "#2c353c")
        rect(img, 24, 12 + oy, 6, 1, "#6b7a86"); put(img, 29, 13 + oy, "#2c353c")
        # speckled tan breast
        for (x, y, w, h) in [(10, 18, 10, 2), (11, 20, 9, 2), (12, 22, 8, 2), (12, 24, 7, 2), (13, 26, 5, 2)]:
            rect(img, x, y + oy, w, h, "#b98a5a")
        for (x, y) in [(11, 19), (14, 18), (17, 19), (13, 21), (16, 21), (19, 20), (14, 23), (17, 23), (15, 25), (13, 25), (16, 27)]:
            put(img, x, y + oy, "#5a3a22")
    else:
        rect(img, 24, 12 + oy, 7, 2, "#ffb454"); rect(img, 24, 14 + oy, 6, 2, "#ffb454")
        rect(img, 24, 12 + oy, 7, 1, "#ffd08a"); rect(img, 24, 15 + oy, 6, 1, "#e0823d"); put(img, 27, 12 + oy, "#c9852f")
        rect(img, 10, 18 + oy, 10, 2, "#dfe8e2"); rect(img, 10, 18 + oy, 10, 1, "#f0f5f1")
        rect(img, 11, 20 + oy, 8, 2, "#8a5a34"); rect(img, 12, 22 + oy, 7, 2, "#7a4e2c")
        rect(img, 13, 24 + oy, 5, 2, "#6e4426"); rect(img, 11, 20 + oy, 2, 4, "#9a6a3e")
        rect(img, 13, 26 + oy, 5, 3, "#6e4426")
    return img

def teal():
    return mallard(head="#56637e", sheen="#6f7aa0", shadow="#3f4a63", teal=True)

def deer():
    img = backdrop()
    pal = {"A": "#d9c7a0", "a": "#a8946c", "b": "#8a5a34", "B": "#6e4426", "l": "#b98a5a",
           "w": "#e8e0d0", "k": "#06110d", "e": "#c79a7a", "s": "#bfe6d3"}
    left = [  # left half (16 wide), mirrored
        "................",
        "..A.............",
        "..A....A........",
        ".AA....A...A....",
        ".A.....A...A....",
        ".A....AA..AA....",
        ".AA..AA..AA.....",
        "..AaAA..AA......",
        "..aAAAAAA.......",
        "....aAAA........",
        "......AA........",
        ".bbb...aAB......",
        "beeebb..bBBbbbbb",
        ".beeebbbbbbbbbbb",
        "..bbbbbbbbbbblll",
        "......Bbbbbbblll",
        "......wBkkBbblll",
        ".......Bksbbbbll",
        "........Bbbbbbll",
        "........Bbbbbbll",
        ".........Bbbbbll",
        ".........Bbbbbll",
        "..........Bbbbll",
        "..........Bbbbll",
        "...........Bbbkk",
        "...........Bbkkk",
        "............Bwww",
        ".........Bbbbbbb",
        "........Bbbbbwww",
        ".......Bbbbbbwww",
        "......Bbbbbbbbbb",
        ".....Bbbbbbbbbbb",
    ]
    grid(img, left, pal, mirror=True)
    return img

def turkey():
    img = backdrop()
    cx, cy = 15.5, 19.0
    # the fan: concentric bands, feather seams every ~15°, tan tips
    for y in range(N):
        for x in range(N):
            dx, dy = x - cx, (y - cy) * 1.08
            r = math.hypot(dx, dy)
            if dy > 3 or r > 15.2: continue
            ang = math.degrees(math.atan2(dy, dx))
            seam = (round(ang) % 14) == 0 and r > 6
            if r > 13.6: c = "#e2c48e"          # tips
            elif r > 12.6: c = "#1a120c"        # dark band
            elif r > 10.0: c = "#7a5232"
            elif r > 9.0: c = "#1a120c"
            else: c = "#5e3e24"
            if seam and r <= 13.6: c = "#2a1c12"
            put(img, x, y, c)
    # body: a puffed bronze breast with barring, wings drooped at the sides
    for y in range(14, N):
        for x in range(N):
            dx, dy = (x - cx) / 7.4, (y - 24.0) / 8.6
            if dx * dx + dy * dy <= 1:
                c = "#2e2216" if (y % 3) else "#4e3820"
                if abs(dx) > 0.72: c = "#1c140e"            # wing edge
                put(img, x, y, c)
    for y in range(18, 30): put(img, 15 + (y % 2), y, "#0a0706")  # beard
    # head: white crown, blue face, red wattle and snood
    rect(img, 14, 8, 4, 2, "#e8eef4")
    rect(img, 13, 10, 6, 3, "#7fb4e8")
    put(img, 14, 11, "#06110d"); put(img, 17, 11, "#06110d")
    rect(img, 15, 12, 2, 1, "#c9b48a")                  # beak
    rect(img, 14, 13, 4, 2, "#d0423a"); rect(img, 15, 15, 2, 2, "#b0302a")  # wattle
    put(img, 16, 12, "#d0423a"); put(img, 16, 13, "#d0423a")               # snood
    rect(img, 14, 17, 4, 1, "#2a2018")  # neck into body
    return img

def squirrel():
    """Fox squirrel sitting up on a log, acorn in hand, tail curled over its back."""
    img = backdrop()
    def ell(cx, cy, rx, ry, c, test=None):
        for y in range(N):
            for x in range(N):
                if ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 <= 1 and (test is None or test(x, y)):
                    put(img, x, y, c)
    # the log
    rect(img, 0, 27, N, 5, "#3e2c1a"); rect(img, 0, 27, N, 1, "#6e4a2c")
    for x in (5, 13, 22, 28): put(img, x, 29, "#2a1c12"); put(img, x + 1, 30, "#2a1c12")
    # tail: circles along a curve, pale fringe, darker spine
    path = [(19, 25), (22, 21), (24.5, 16), (25.5, 11), (24.5, 6.5), (21.5, 3.5), (18.5, 4.5)]
    def seg_d(px, py):
        best = 9e9
        for (ax, ay), (bx, by) in zip(path, path[1:]):
            dx, dy = bx - ax, by - ay
            t = max(0, min(1, ((px - ax) * dx + (py - ay) * dy) / (dx * dx + dy * dy)))
            best = min(best, math.hypot(px - ax - t * dx, py - ay - t * dy))
        return best
    for y in range(N):
        for x in range(N):
            d = seg_d(x, y)
            r = 4.6 if y > 8 else 3.6
            if d <= r:
                put(img, x, y, "#e8b070" if d > r - 1.1 else ("#8a4a26" if d < 0.9 else "#c06a34"))
    # body, haunch, belly
    ell(13, 19.5, 5.2, 7.2, "#c06a34")
    ell(15.5, 23.5, 3.6, 3.2, "#9a5428")
    ell(10.6, 20, 2.8, 5.2, "#e9a862")
    rect(img, 10, 26, 7, 1, "#7a4022")                       # feet on the log
    # head
    ell(10.5, 11, 4.4, 3.8, "#c06a34")
    ell(6.6, 12.2, 2.3, 1.7, "#d07a3e")                      # snout
    ell(8.5, 13.6, 2.6, 1.2, "#e9a862")                      # cheek/chin
    put(img, 4, 12, "#2a1c12")                               # nose
    rect(img, 8, 10, 2, 2, "#06110d"); put(img, 8, 10, "#bfe6d3")  # eye
    for (x, y, c) in [(11, 5, "#c06a34"), (12, 5, "#c06a34"), (11, 6, "#c06a34"), (12, 6, "#7a4022"),
                      (13, 6, "#c06a34"), (11, 7, "#c06a34"), (12, 7, "#c06a34"), (13, 7, "#c06a34")]:
        put(img, x, y, c)                                    # ear
    # paws and the acorn
    rect(img, 4, 16, 3, 1, "#5a3a22"); put(img, 5, 15, "#5a3a22")  # cap + stem
    rect(img, 4, 17, 3, 2, "#a8743e"); put(img, 5, 19, "#a8743e")  # nut
    rect(img, 7, 16, 2, 2, "#e9a862"); rect(img, 7, 18, 2, 1, "#c06a34")
    return img


def ell(img, cx, cy, rx, ry, c, test=None):
    for y in range(N):
        for x in range(N):
            if ((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2 <= 1 and (test is None or test(x, y)):
                put(img, x, y, c)

def stroke(img, pts, w, c):
    """A thick polyline: every pixel within w/2 of the path."""
    for y in range(N):
        for x in range(N):
            for (ax, ay), (bx, by) in zip(pts, pts[1:]):
                dx, dy = bx - ax, by - ay
                t = max(0, min(1, ((x - ax) * dx + (y - ay) * dy) / (dx * dx + dy * dy or 1)))
                if math.hypot(x - ax - t * dx, y - ay - t * dy) <= w / 2:
                    put(img, x, y, c); break

def pheasant():
    """Ring-necked rooster, a bust at the mallard's scale: green head with ear
    tufts, the red face, white collar, copper breast."""
    img = backdrop()
    # copper breast to the bottom edge, dark scale marks in rows
    for y in range(19, N):
        half = 7 + (y - 19) // 3
        for x in range(16 - half, 16 + half):
            put(img, x, y, "#c06a2c" if (x + y) % 5 else "#5a2a14")
    for y in range(19, N):
        put(img, 16 - 7 - (y - 19) // 3, y, "#8a4420")
    # white collar
    rect(img, 10, 17, 13, 2, "#f0f5f1"); rect(img, 11, 19, 11, 1, "#dfe8e2")
    # head: iridescent green, purple low, two ear tufts
    for (x, y, w, h) in [(11, 5, 9, 2), (9, 7, 13, 2), (8, 9, 15, 2), (8, 11, 15, 2), (8, 13, 14, 2), (10, 15, 11, 2)]:
        rect(img, x, y, w, h, "#1f8a5a")
    for (x, y, w, h) in [(11, 5, 6, 2), (9, 7, 7, 2), (8, 9, 5, 2)]:
        rect(img, x, y, w, h, "#2bd98e")
    rect(img, 8, 13, 6, 4, "#3a2c6a"); rect(img, 9, 15, 5, 2, "#2c2258")
    rect(img, 11, 2, 2, 3, "#1f6a5a"); rect(img, 16, 3, 2, 2, "#1f6a5a")      # ear tufts
    # red face wattle round the eye
    rect(img, 16, 8, 6, 6, "#d0423a"); rect(img, 17, 14, 4, 1, "#b0302a")
    rect(img, 18, 10, 2, 2, "#06110d"); put(img, 18, 10, "#bfe6d3")
    # pale bill
    rect(img, 22, 10, 5, 2, "#e8d9a8"); rect(img, 22, 12, 4, 1, "#c9b48a"); put(img, 26, 11, "#c9b48a")
    return img

def goose():
    """Canada goose, a bust: black head and neck, white chinstrap from the
    cheek to the throat, tan breast below."""
    img = backdrop()
    # tan breast and brown sides to the bottom edge
    for y in range(20, N):
        half = 8 + (y - 20) // 2
        for x in range(15 - half, 15 + half + 1):
            put(img, x, y, "#c9b08a" if abs(x - 15) < half - 3 else "#7a5c3c")
    for x in range(7, 24, 3): put(img, x, 27, "#a8906a")
    # the long black neck
    rect(img, 11, 12, 7, 10, "#141210")
    rect(img, 12, 21, 6, 1, "#2a2420")
    # head
    for (x, y, w, h) in [(11, 3, 9, 2), (9, 5, 13, 2), (9, 7, 14, 2), (9, 9, 13, 2), (10, 11, 10, 2)]:
        rect(img, x, y, w, h, "#141210")
    # the white chinstrap: cheek under the eye, down round the throat
    rect(img, 12, 8, 7, 3, "#f0f5f1"); rect(img, 13, 11, 6, 2, "#f0f5f1"); rect(img, 15, 13, 3, 1, "#dfe8e2")
    rect(img, 17, 5, 2, 2, "#06110d"); put(img, 17, 5, "#bfe6d3")     # eye, above the strap
    # dark bill
    rect(img, 22, 6, 6, 2, "#2a2420"); rect(img, 22, 8, 5, 1, "#1a1612"); put(img, 27, 6, "#141210")
    return img

def crane():
    """Sandhill crane standing in the shallows: grey, red crown, long bill, bustle."""
    img = backdrop()
    # legs into the water, and their reflection
    for x in (14, 17):
        rect(img, x, 22, 1, 8, "#2a2a2a")
        for y in range(30, N): put(img, x, y, "#1c2626")
    for x in range(10, 22, 2): put(img, x, 30, "#16302c")
    # body: grey, rust-stained back, drooping bustle of feathers off the tail
    ell(img, 15, 18, 8, 5, "#8a9096")
    ell(img, 13.5, 17, 5, 2.8, "#a08a70")                     # rusty staining
    ell(img, 16.5, 19.5, 5, 2.6, "#9aa0a6")
    stroke(img, [(9, 18), (5, 21), (3, 24)], 3.0, "#6e7479")   # bustle
    stroke(img, [(10, 19), (7, 23)], 2.2, "#5e6469")
    # the long neck, curving up to the right
    stroke(img, [(20, 16), (22, 11), (22, 7)], 3.2, "#9aa0a6")
    # head: grey, white cheek, red crown
    ell(img, 22.5, 5.8, 2.6, 2.1, "#a8aeb4")
    put(img, 21, 7, "#e8eef0"); put(img, 22, 7, "#e8eef0")
    rect(img, 22, 4, 3, 2, "#d0423a")                          # red crown
    put(img, 23, 5, "#06110d")                                 # eye
    stroke(img, [(24.5, 6), (30, 7.5)], 1.4, "#3a3a3a")        # long dark bill
    return img

ICONS = [("AppIcon", dawn), ("AppIcon-Mallard", mallard), ("AppIcon-Teal", teal),
         ("AppIcon-Deer", deer), ("AppIcon-Squirrel", squirrel), ("AppIcon-Turkey", turkey),
         ("AppIcon-Pheasant", pheasant), ("AppIcon-Goose", goose), ("AppIcon-Crane", crane)]

def write_icon(name, art):
    small = Image.new("RGBA", (N, N))
    for y in range(N):
        for x in range(N): small.putpixel((x, y), art[y][x])
    big = small.resize((1024, 1024), Image.NEAREST).convert("RGB")
    d = os.path.join(ASSETS, f"{name}.appiconset"); os.makedirs(d, exist_ok=True)
    big.save(os.path.join(d, "icon-1024.png"))
    json.dump({"images": [{"filename": "icon-1024.png", "idiom": "universal", "platform": "ios", "size": "1024x1024"}],
               "info": {"author": "xcode", "version": 1}}, open(os.path.join(d, "Contents.json"), "w"), indent=1)
    # preview for the in-app chooser (alternate icons aren't loadable as images)
    p = os.path.join(ASSETS, f"Preview-{name}.imageset"); os.makedirs(p, exist_ok=True)
    small.resize((192, 192), Image.NEAREST).convert("RGB").save(os.path.join(p, "preview.png"))
    json.dump({"images": [{"filename": "preview.png", "idiom": "universal"}], "info": {"author": "xcode", "version": 1},
               "properties": {"template-rendering-intent": "original"}}, open(os.path.join(p, "Contents.json"), "w"), indent=1)
    return big

sheet = Image.new("RGB", (len(ICONS) * 260 + 20, 280), (40, 40, 40))
for i, (name, fn) in enumerate(ICONS):
    big = write_icon(name, fn())
    sheet.paste(big.resize((240, 240), Image.NEAREST), (20 + i * 260, 20))
os.makedirs(os.path.join(ROOT, "tools", "shots"), exist_ok=True)
sheet.save(os.path.join(ROOT, "tools", "shots", "icons.png"))
print("wrote", len(ICONS), "icons + tools/shots/icons.png")
