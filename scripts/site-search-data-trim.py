#!/usr/bin/env python3
"""Drop the excluded locales' entries from the site's whole search index.

GitHub refuses any file over 100 MiB, and `assets/js/search-data.json` (the
theme's whole-site index, kept as the fallback the scoped indexes replace)
passed that on 2026-12-15: 106.6 MB, of which about 56 MB was the es, fr, ru,
ar and zh copies of the paper. Every push of gh-pages failed with GH001.

The owner's 2026-12-13 ruling already stops deploying the non-English search
indexes (`assets/js/search/doc-<locale>-*` in scripts/site-deploy-exclude.txt).
This applies the same ruling to the whole index: the locales are read from
those exclude lines, so the two never disagree. Deploy only: the pages stay,
and the sources and the scoped indexes are untouched.

Usage: python3 scripts/site-search-data-trim.py --site _site [--exclude scripts/site-deploy-exclude.txt]
"""
import argparse
import json
import os
import re
import sys


def excluded_locales(exclude_path: str) -> list[str]:
    pat = re.compile(r"^assets/js/search/doc-([a-z]{2,3})-\*$")
    out = []
    with open(exclude_path, encoding="utf-8") as fh:
        for line in fh:
            m = pat.match(line.strip())
            if m:
                out.append(m.group(1))
    return out


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--site", required=True)
    ap.add_argument("--exclude", default="scripts/site-deploy-exclude.txt")
    args = ap.parse_args()

    path = os.path.join(args.site, "assets", "js", "search-data.json")
    if not os.path.exists(path):
        print(f"site-search-data-trim: no {path}; nothing to do")
        return 0
    locales = excluded_locales(args.exclude)
    if not locales:
        print("site-search-data-trim: no excluded locales declared; nothing to do")
        return 0

    with open(path, encoding="utf-8") as fh:
        data = json.load(fh)
    entries = list(data.values()) if isinstance(data, dict) else list(data)

    def keep(entry: dict) -> bool:
        rel = (entry.get("relUrl") or "").lstrip("/")
        return rel.split("/", 1)[0] not in locales

    kept = [e for e in entries if keep(e)]
    before = os.path.getsize(path)
    out = {str(i): e for i, e in enumerate(kept)} if isinstance(data, dict) else kept
    with open(path, "w", encoding="utf-8") as fh:
        json.dump(out, fh, ensure_ascii=False, separators=(",", ":"))
    after = os.path.getsize(path)
    print(
        f"site-search-data-trim: dropped {len(entries) - len(kept)} of {len(entries)} entries "
        f"({', '.join(locales)}); {before / 1e6:.1f} MB -> {after / 1e6:.1f} MB"
    )
    if after > 100 * 1024 * 1024:
        print("site-search-data-trim: still over GitHub's 100 MiB file limit", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
