"""Smoke-test every built page in headless Chrome (WebGL through SwiftShader), in both modes:
the full page and the compact slide mode (?embed=1).

For each page: load it, then read the DOM. common.js writes data-frames="N" and data-webgl="ok" on <html>
after drawing, and data-error="..." on any uncaught error, so a page passes when frames were drawn,
WebGL is working and no error was recorded. In slide mode the page must also carry class="embed".
Run from the Math460_Final_Project folder:  python viz/test_viz.py [page ...]"""
import os
import re
import subprocess
import sys

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
pages = sys.argv[1:] or ["neural_network", "knn", "decision_tree", "random_forest", "adaboost",
                         "gradient_boosting", "logistic_lasso", "index"]


def run(page, query):
    url = "file:///" + os.path.abspath(os.path.join("viz", page + ".html")).replace("\\", "/") + query
    r = subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--use-angle=swiftshader",
                        "--enable-unsafe-swiftshader", "--enable-logging=stderr", "--v=0",
                        "--window-size=1600,900", "--timeout=8000", "--dump-dom", url],
                       capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=120)
    return r.stdout, r.stderr


ok_all = True
for p in pages:
    for query in ([""] if p == "index" else ["", "?embed=1"]):
        dom, err_log = run(p, query)
        frames = re.search(r'data-frames="(\d+)"', dom)
        err = re.search(r'data-error="([^"]*)"', dom)
        webgl = re.search(r'data-webgl="(\w+)"', dom)
        embed_ok = (not query) or re.search(r'<html[^>]*class="[^"]*embed', dom)
        console = [l for l in err_log.splitlines() if ("CONSOLE" in l or "Uncaught" in l)
                   and "GPU stall due to ReadPixels" not in l]   # SwiftShader performance notes are harmless
        if p == "index":
            status = "OK" if "model-card" in dom and not err else "FAIL"
        else:
            status = "OK" if frames and webgl and webgl.group(1) == "ok" and not err and embed_ok else "FAIL"
        ok_all &= status == "OK"
        label = p + (" (slide mode)" if query else "")
        print(f"{label:<32} {status}  frames={frames.group(1) if frames else 0}"
              + (f"  ERROR: {err.group(1)}" if err else "") + ("" if embed_ok else "  (embed class missing)"))
        for l in console[:6]:
            print("    console:", l[-220:])
print("ALL OK" if ok_all else "SOME PAGES FAILED")
