#!/usr/bin/env bash
# check-beans.sh — structural validator for the `beans/defs/` flat-file tracker.
#
# The beans work-plan is the agent's source of truth for "what next"
# (AGENTS.md §Agent work-plan policy). A bean file that a front-matter parser
# cannot read carries no id, no status and no title, so it is invisible to
# `beans list` and therefore to the §4 idle-backlog policy that walks it —
# while still looking, to `git`, like a tracked and healthy bean.
#
# Measured 2026-08-23 over 3833 files: 12 were unreadable this way, between
# them holding ~700 lines of real work including a `status: todo` research item
# and a CLOSED proof-route record. Every one arrived the same way: `cat >>` to a
# GUESSED filename. `beans create` slugs a title by dropping punctuation
# (`placeholders/TODOs` -> `placeholderstodos`, `n=2` -> `n2`, `s5-so3` ->
# `s5so3`), so an agent reconstructing the path by hyphenating misses by one
# character and silently creates a new, front-matter-less file beside the real
# bean. Nothing errors; the append just goes somewhere nobody reads.
#
# Four failure shapes, all seen in that set:
#   1. no front-matter at all          (orphaned `cat >>` to a guessed slug)
#   2. front-matter present but not at the top   (body PREPENDED above it)
#   3. opening `---` missing, fields and closing `---` present
#   4. two files claiming the same `# <id>`
#
# Two more added 2026-09-07. Both PARSE — which is why the four above missed
# them, and why the field loop below was not enough on its own: it tested that
# `title:` and `status:` were PRESENT, never that their values were usable.
#   5. `title:` present and EMPTY        (blocking; 5 of 5053, all repaired)
#   6. `status:` outside beans' own vocabulary   (ADVISORY; 46 of 5053)
#
# Shape 6 is advisory on purpose. The obvious repair -- rewrite `done` to
# `completed` -- is wrong: `done` does not reliably mean finished, and at least
# one such bean is a live gap. Read the block at shape 6 before touching them.
#
# Usage:  scripts/check-beans.sh [--quiet]
# Exit:   0 clean (advisories do not fail), 1 problems found.

set -uo pipefail
ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "not a git repo"; exit 0; }
cd "$ROOT"
[ -d beans/defs ] || { echo "check-beans: no beans/defs/ directory"; exit 0; }

quiet=0; [ "${1:-}" = "--quiet" ] && quiet=1

exec python3 - "$quiet" <<'PYEOF'
import pathlib
import re
import sys

quiet = sys.argv[1] == "1"
defs_dir = pathlib.Path("beans/defs")

ID_RE = re.compile(r"^# ([A-Za-z0-9-]+)$", re.M)
TITLE_LINE_RE = re.compile(r"^title:[ \t]*(.*)$", re.M)
STATUS_LINE_RE = re.compile(r"^status:[ \t]*(.*)$", re.M)
DELIM_RE = re.compile(r"^---$", re.M)
VALID_STATUSES = {"in-progress", "todo", "draft", "completed", "scrapped", ""}

bad = 0
total = 0
advisory = 0
idfile: dict[str, str] = {}

for path in sorted(defs_dir.glob("*.md")):
    # Skip subgraph-readmes.ts generated index (`beans/defs/README.md`).
    if not path.is_file() or path.name == "README.md":
        continue
    f = f"beans/defs/{path.name}"
    total += 1
    txt = path.read_text(errors="replace")
    lines = txt.splitlines()

    if not lines or lines[0] != "---":
        # Distinguish shape 2/3 from shape 1 — the fix differs.
        if ID_RE.search(txt) and TITLE_LINE_RE.search(txt):
            if DELIM_RE.search(txt):
                print(f"⚠ {f}")
                print("    front-matter fields present but the file does not START with '---'.")
                print("    → shape 2/3: either the body was prepended above the front-matter,")
                print("      or the opening delimiter is missing. Move the block to the top.")
        else:
            print(f"⚠ {f}")
            print("    NO front-matter — no id, no status, no title. Invisible to the tracker.")
            print("    → shape 1: almost certainly a 'cat >>' to a guessed slug. Find the real")
            print("      bean (ls beans/defs/ | grep '^<id>'), append this body to it, remove this file.")
        bad += 1
        continue

    # Front-matter starts at the top; extract lines 2..first '---' (matches `sed -n '2,/^---$/p'`).
    fm_lines: list[str] = []
    for ln in lines[1:]:
        fm_lines.append(ln)
        if ln == "---":
            break
    fm = "\n".join(fm_lines)

    id_m = ID_RE.search(fm)
    bid = id_m.group(1) if id_m else ""

    title_m = TITLE_LINE_RE.search(fm)
    if not title_m:
        print(f"⚠ {f}")
        print("    front-matter missing 'title:'")
        bad += 1

    status_m = STATUS_LINE_RE.search(fm)
    if not status_m:
        print(f"⚠ {f}")
        print("    front-matter missing 'status:'")
        bad += 1

    # Shape 5: front-matter READABLE, `title:` present, and EMPTY.
    title_val = title_m.group(1).strip() if title_m else ""
    if title_val in ("", "''", '""'):
        print(f"⚠ {f}")
        print("    front-matter parses but 'title:' is EMPTY — invisible in `beans list`.")
        print("    → shape 5: check the body for an '# <H1>' holding the real title and")
        print("      lift it into 'title:'. If there is none, de-slugify the filename and")
        print("      say in the commit that the title is slug-derived, not recovered.")
        bad += 1

    # Shape 6, ADVISORY: `status:` outside the vocabulary beans itself accepts.
    status_val = status_m.group(1).strip().replace("'", "").replace('"', "") if status_m else ""
    if status_val not in VALID_STATUSES:
        if not quiet:
            print(f"· {f}")
            print(f"    ADVISORY: status '{status_val}' is outside beans' vocabulary")
            print("      (in-progress, todo, draft, completed, scrapped), so this bean is")
            print("      missed by every `beans list --status` query. Read the body before")
            print("      changing it — 'done' does NOT reliably mean finished.")
        advisory += 1

    if not bid:
        print(f"⚠ {f}")
        print("    front-matter has no '# <id>' line")
        bad += 1
    elif bid in idfile:
        print(f"⚠ {f}")
        print(f"    duplicate id '{bid}' — also claimed by {idfile[bid]}")
        print("    → the two files are NOT necessarily the same bean re-slugged. Read both")
        print("      before deleting either; re-issue one under a fresh id if they differ.")
        bad += 1
    else:
        idfile[bid] = f

if bad == 0:
    if not quiet:
        print(f"check-beans: {total} bean file(s), all structurally sound.")
        if advisory > 0:
            print(f"check-beans: {advisory} advisory (non-blocking) — see '·' lines above.")
    sys.exit(0)

print()
print(f"check-beans: {bad} problem(s) across {total} bean file(s).")
sys.exit(1)
PYEOF
