"""Build presentation.pdf from the reveal.js deck.

1. Takes a still image of every embedded animation in slide mode (viz/*.html?embed=1), at a moment that
   shows what the model does (the ?warm=N parameter fast-forwards N frames before the picture is taken).
2. Writes print.html: a copy of index.html in which every live <iframe> is replaced by its still image.
3. Prints print.html?print-pdf with headless Chrome: reveal.js lays out one slide per page.

Run from the Math460_Final_Project folder:  python presentation/build_pdf.py
"""
import os
import re
import subprocess

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
HERE = os.path.abspath("presentation")
WARM = {   # frames to fast-forward (about 16 ms each) before taking each still
    "decision_tree": 300,      # wines falling through the tree, some already in the leaves
    "random_forest": 190,      # the trees have voted and the votes are flying to the ballot
    "knn": 200,                # the search sphere has caught the neighbors
    "neural_network": 150,     # pulses travelling from the inputs to the hidden layer
    "gradient_boosting": 1000, # a late round: the landscape has taken shape
    "logistic_lasso": 1500,    # a stronger penalty: some coefficients already removed
}


def chrome(*args, timeout=180):
    return subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--use-angle=swiftshader",
                           "--enable-unsafe-swiftshader", "--hide-scrollbars", *args],
                          capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=timeout)


def url(path, query=""):
    return "file:///" + os.path.abspath(path).replace("\\", "/") + query


html = open(os.path.join(HERE, "index.html"), encoding="utf-8").read()
frames = re.findall(r'<iframe data-src="\.\./viz/(\w+)\.html\?embed=1" title="([^"]*)"></iframe>', html)
os.makedirs(os.path.join(HERE, "stills"), exist_ok=True)

# 1. stills at the on-slide size (548 x 330) and double pixel density, so the layout (and the small caption)
#    look exactly as they do live, but stay sharp in the PDF
for page, _ in frames:
    png = os.path.join(HERE, "stills", page + ".png")
    chrome("--window-size=548,330", "--force-device-scale-factor=2", "--timeout=12000", f"--screenshot={png}",
           url(os.path.join("viz", page + ".html"), f"?embed=1&warm={WARM.get(page, 160)}"))
    print("still", page, "ok" if os.path.exists(png) else "MISSING")

# 2. print.html with the stills in place of the iframes
for page, title in frames:
    html = html.replace(f'<iframe data-src="../viz/{page}.html?embed=1" title="{title}"></iframe>',
                        f'<img class="still" src="stills/{page}.png" alt="{title} (still from the animation)">')
assert "<iframe" not in html, "an iframe was not replaced"
# one slide per page, exactly slide-sized: a fixed page size and no extra print margin around each slide
html = html.replace("width: 1280, height: 720, margin: 0.03,", "width: 1280, height: 720, margin: 0,")
html = html.replace("</head>", "<style>@page { size: 1280px 720px; margin: 0; }\n"
                    "  .reveal .pdf-page:last-child { page-break-after: auto !important; break-after: auto !important; }"
                    "</style>\n</head>")   # no page break after the last slide, so no blank final page
# reveal.js builds its print layout inside requestAnimationFrame callbacks, which headless Chrome does not
# fire; in this print-only copy, run those callbacks on an ordinary timer instead
html = html.replace("<head>", "<head>\n<script>window.requestAnimationFrame = cb => setTimeout(() => cb(performance.now()), 16);</script>", 1)
open(os.path.join(HERE, "print.html"), "w", encoding="utf-8").write(html)

# 3. the PDF
pdf = os.path.join(HERE, "presentation.pdf")
if os.path.exists(pdf):
    os.remove(pdf)
# reveal.js lays the slides out for printing after the page loads, so give it virtual time to settle
chrome("--no-pdf-header-footer", "--run-all-compositor-stages-before-draw", "--virtual-time-budget=15000",
       f"--print-to-pdf={pdf}", url(os.path.join(HERE, "print.html"), "?print-pdf"))
raw = open(pdf, "rb").read() if os.path.exists(pdf) else b""
count = max((int(c) for c in re.findall(rb"/Count\s+(\d+)", raw)), default=0)   # the root of the page tree
boxes = set(re.findall(rb"/MediaBox\s*\[\s*0 0 ([\d.]+) ([\d.]+)\s*\]", raw))
slides = html.count("<section")
print(f"PDF: {count} pages for {slides} slides, {len(raw) // 1024} KB, page sizes (points): {sorted(boxes)}"
      if raw else "PDF was not written")
