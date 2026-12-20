#!/usr/bin/env python3
"""Rebuild the generated handover region of a handover bean from
/mnt/project-files/handoff/section-*.md and *-section*.md files.

Usage: pull_sections.py <path-to-bean-file> [updated_at] [--stale-hours N]

Only text between <!-- section-files:begin --> and <!-- section-files:end -->
is replaced; text outside is untouched. With --stale-hours N, section files
not modified in the last N hours are listed in a separate "stale" table
(name + last-modified) instead of being inlined. Nothing is ever deleted.
Canonical copy: scripts/handoff-pull-sections.py (mirrored at /mnt/project-files/handoff/pull_sections.py).
Used for qou-cohd (2026-12-04, no --stale-hours) and qou-ho13 (2026-12-13).
"""
import re, sys, glob, os, time, datetime
H = "/mnt/project-files/handoff/"
args = sys.argv[1:]
stale_h = None
if "--stale-hours" in args:
    i = args.index("--stale-hours"); stale_h = float(args[i + 1]); del args[i:i + 2]
bean = args[0]
stamp = args[1] if len(args) > 1 else None
s = open(bean).read()
files = sorted(set(glob.glob(H + "section-*.md") + glob.glob(H + "*-section*.md")))
now = time.time()
parts, stale = [], []
for f in files:
    mt = os.path.getmtime(f)
    iso = datetime.datetime.fromtimestamp(mt, datetime.timezone.utc).strftime("%Y-%m-%d %H:%MZ")
    if stale_h is not None and now - mt > stale_h * 3600:
        stale.append((os.path.basename(f), iso)); continue
    t = open(f).read().strip()
    t = re.sub(r"^#+ ", "#### ", t, flags=re.M)
    parts.append("<!-- file:%s (modified %s) -->\n%s\n" % (os.path.basename(f), iso, t))
body = "\n".join(parts) if parts else "(no live section files yet)\n"
if stale:
    body += "\n#### Stale section files (not updated in %g h; kept on disk, not inlined)\n\n| file | last modified (UTC) |\n|---|---|\n" % stale_h
    body += "".join("| `%s` | %s |\n" % x for x in stale)
b = "<!-- section-files:begin -->"; e = "<!-- section-files:end -->"
new = b + "\n" + body + e
if b not in s:
    sys.exit("marker missing")
s = re.sub(re.escape(b) + ".*?" + re.escape(e), lambda m: new, s, flags=re.S)
if stamp:
    s = re.sub(r"updated_at: .*", "updated_at: %s" % stamp, s, count=1)
open(bean, "w").write(s)
print("pulled", len(parts), "live;", len(stale), "stale")
