"""Smoke-test every built page in headless Chrome (WebGL through SwiftShader).

For each page: load it, let it animate for a few seconds of virtual time, then read the
DOM. common.js writes data-frames="N" on <html> while rendering and data-error="..." on any
uncaught error, so a page passes when frames were rendered and no error was recorded.
Run from the Math460_Final_Project folder:  python viz/test_viz.py [page ...]"""
import os
import re
import subprocess
import sys

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
pages = sys.argv[1:] or ["neural_network", "knn", "decision_tree", "random_forest", "adaboost",
                         "gradient_boosting", "logistic_lasso", "index"]
ok_all = True
for p in pages:
    path = os.path.abspath(os.path.join("viz", p + ".html"))
    url = "file:///" + path.replace("\\", "/")
    r = subprocess.run([CHROME, "--headless=new", "--disable-gpu", "--use-angle=swiftshader",
                        "--enable-unsafe-swiftshader", "--enable-logging=stderr", "--v=0",
                        "--window-size=1600,900", "--timeout=8000", "--dump-dom", url],
                       capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=120)
    dom = r.stdout
    frames = re.search(r'data-frames="(\d+)"', dom)
    err = re.search(r'data-error="([^"]*)"', dom)
    webgl = re.search(r'data-webgl="(\w+)"', dom)
    console = [l for l in r.stderr.splitlines() if ("CONSOLE" in l or "Uncaught" in l)
               and "GPU stall due to ReadPixels" not in l]   # SwiftShader performance notes are harmless
    webgl_fail = (webgl is None and p != "index") or (webgl and webgl.group(1) != "ok")
    if p == "index":
        status = "OK" if "model-card" in dom and not err else "FAIL"
    else:
        status = "OK" if frames and not err else "FAIL"
    ok_all &= status == "OK"
    print(f"{p:<18} {status}  frames={frames.group(1) if frames else 0}"
          + (f"  ERROR: {err.group(1)}" if err else "") + ("  (WebGL problem reported)" if webgl_fail else ""))
    for l in console[:6]:
        print("    console:", l[-220:])
print("ALL OK" if ok_all else "SOME PAGES FAILED")
