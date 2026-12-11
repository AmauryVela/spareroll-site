#!/usr/bin/env python3
"""Fail if any page has a broken relative link/asset, a missing title/lang/alt, or an external URL."""
import pathlib, sys
from html.parser import HTMLParser
root = pathlib.Path(__file__).resolve().parent.parent
bad = []
class P(HTMLParser):
    def __init__(s, f): super().__init__(); s.f = f; s.lang = s.title = False
    def handle_starttag(s, t, a):
        a = dict(a)
        if t == "html": s.lang = bool(a.get("lang"))
        if t == "title": s.title = True
        if t == "img" and "alt" not in a: bad.append(f"{s.f}: img without alt")
        for k in ("href", "src"):
            v = a.get(k)
            if not v or v.startswith(("mailto:", "#")): continue
            if "://" in v: bad.append(f"{s.f}: external {v}"); continue
            if not (s.f.parent / v.split("#")[0]).resolve().exists(): bad.append(f"{s.f}: broken {v}")
pages = sorted(root.glob("**/*.html"))
for f in pages:
    p = P(f); p.feed(f.read_text())
    if not (p.lang and p.title): bad.append(f"{f}: missing lang or title")
print(f"{len(pages)} pages checked")
print("\n".join(bad) or "OK"); sys.exit(1 if bad else 0)
