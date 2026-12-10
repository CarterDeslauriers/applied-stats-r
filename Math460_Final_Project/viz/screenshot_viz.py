"""Save a headless-Chrome screenshot of a page (for checking the look, and for the static PDF slides).

Run from the Math460_Final_Project folder:
    python viz/screenshot_viz.py <page or path.html> <output.png> [query] [width] [height]
e.g. python viz/screenshot_viz.py knn shots/knn.png "?embed=1" 900 620"""
import os
import subprocess
import sys

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
page, png = sys.argv[1], os.path.abspath(sys.argv[2])
query = sys.argv[3] if len(sys.argv) > 3 else ""
width = sys.argv[4] if len(sys.argv) > 4 else "1600"
height = sys.argv[5] if len(sys.argv) > 5 else "900"
path = page if page.endswith(".html") else os.path.join("viz", page + ".html")
url = "file:///" + os.path.abspath(path).replace("\\", "/") + query
subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--use-angle=swiftshader", "--enable-unsafe-swiftshader",
                f"--window-size={width},{height}", "--timeout=9000", "--hide-scrollbars", f"--screenshot={png}", url],
               capture_output=True, timeout=150)
print("saved" if os.path.exists(png) else "no screenshot", png)
