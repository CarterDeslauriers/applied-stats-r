"""Embed each page's model data from viz_data.json into its template.

A template contains a marker like  /*__DATA:nn__*/  which becomes  const DATA = {...the "nn" data...};
Run from the Math460_Final_Project folder:  python viz/build_viz.py"""
import glob
import json
import os
import re

data = json.load(open("viz/viz_data.json"))
for tpl in sorted(glob.glob("viz/*.template.html")):
    html = open(tpl, encoding="utf-8").read()
    m = re.search(r"/\*__DATA:(\w+)__\*/", html)
    if m:
        payload = json.dumps(data[m.group(1)], separators=(",", ":"))
        html = html.replace(m.group(0), "const DATA = " + payload + ";")
    out = tpl.replace(".template.html", ".html")
    open(out, "w", encoding="utf-8").write(html)
    print("built", out, f"({os.path.getsize(out) // 1024} KB)")
