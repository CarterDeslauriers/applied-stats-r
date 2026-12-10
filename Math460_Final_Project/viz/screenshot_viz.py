"""Save a headless-Chrome screenshot of a built page (for checking the look without a browser).
Run from the Math460_Final_Project folder:  python viz/screenshot_viz.py <page> <output.png>"""
import os
import subprocess
import sys

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
page, png = sys.argv[1], os.path.abspath(sys.argv[2])
url = "file:///" + os.path.abspath(os.path.join("viz", page + ".html")).replace("\\", "/")
subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--use-angle=swiftshader", "--enable-unsafe-swiftshader",
                "--window-size=1600,900", "--timeout=9000", "--hide-scrollbars", f"--screenshot={png}", url],
               capture_output=True, timeout=120)
print("saved" if os.path.exists(png) else "no screenshot", png)
