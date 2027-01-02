#!/usr/bin/env python3
"""Keep the site's whole search index small enough to publish.

GitHub refuses any file over 100 MiB, and `assets/js/search-data.json` (the
theme's whole-site index, kept as the fallback the scoped indexes replace)
passed that on 2026-12-15: 106.6 MB, of which about 56 MB was the es, fr, ru,
ar and zh copies of the paper. Every push of gh-pages failed with GH001.

The owner's 2026-12-13 ruling already stops deploying the non-English search
indexes (`assets/js/search/doc-<locale>-*` in scripts/site-deploy-exclude.txt).
This applies the same ruling to the whole index: the locales are read from
those exclude lines, so the two never disagree. Deploy only: the pages stay,
and the sources are untouched.

It also shortens the translation-status pages' entries to SUMMARY_CHARS each.
Those pages list every source string beside its translation, five times over, so
their text is the paper's own text again: 64 of the index's 87 MB on 2027-01-01.
The platform's splitter reads this file, adds the pages built after the theme
(about 14 MB) and cuts the scoped indexes from it; above 95 MiB its
search-offload then leaves every index in the site instead of on
cat/qou/search-index. That happened from 2026-12-31, and on 2027-01-02 the file
passed 100 MiB: GitHub refused the main site's push, the live site stood still,
and every preview, which stores what differs from the live site, grew past its
200 MB cap. Each page stays findable by its title and its first lines.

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


# Pages whose entries are shortened, by their path in the site, and to how many characters.
SUMMARY_ONLY = re.compile(r"^/?[a-z]{2,3}/cat-harness/translation-status/")
SUMMARY_CHARS = 300
# The splitter adds entries after this step and must stay under 95 MiB, so warn well before it.
WARN_BYTES = 70 * 1024 * 1024


def shorten(entry: dict) -> int:
    """Cut a SUMMARY_ONLY page's text; returns the characters removed."""
    text = entry.get("content") or ""
    if len(text) <= SUMMARY_CHARS or not SUMMARY_ONLY.match(entry.get("relUrl") or ""):
        return 0
    entry["content"] = text[:SUMMARY_CHARS].rstrip() + " …"
    return len(text) - len(entry["content"])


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

    with open(path, encoding="utf-8") as fh:
        data = json.load(fh)
    entries = list(data.values()) if isinstance(data, dict) else list(data)

    def keep(entry: dict) -> bool:
        rel = (entry.get("relUrl") or "").lstrip("/")
        return rel.split("/", 1)[0] not in locales

    kept = [e for e in entries if keep(e)]
    cut = [n for n in map(shorten, kept) if n]
    before = os.path.getsize(path)
    out = {str(i): e for i, e in enumerate(kept)} if isinstance(data, dict) else kept
    with open(path, "w", encoding="utf-8") as fh:
        json.dump(out, fh, ensure_ascii=False, separators=(",", ":"))
    after = os.path.getsize(path)
    print(
        f"site-search-data-trim: dropped {len(entries) - len(kept)} of {len(entries)} entries "
        f"({', '.join(locales) or 'no locale excluded'}), shortened {len(cut)} translation-status "
        f"entries by {sum(cut) / 1e6:.1f}M characters; {before / 1e6:.1f} MB -> {after / 1e6:.1f} MB"
    )
    if after > 100 * 1024 * 1024:
        print("site-search-data-trim: still over GitHub's 100 MiB file limit", file=sys.stderr)
        return 1
    if after > WARN_BYTES:
        print(f"::warning::site-search-data-trim: search-data.json is {after / 1e6:.1f} MB before the splitter adds "
              "its pages; past 95 MiB the search indexes stay in the site, and past 100 MiB it cannot be published")
    return 0


if __name__ == "__main__":
    sys.exit(main())
