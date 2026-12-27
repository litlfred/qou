---
$schema: folio-memory/v1
id: library-rebuild-the-dirty-closure-and-which-criterion-is-sound
label: stable
summary: "library rebuild: the DIRTY CLOSURE, and which criterion is sound"
createdAt: 2026-09-04
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Single-file `lean`-direct certifies against on-disk oleans, so the only way to
know `main` is green is to rebuild what the cache cannot vouch for. Recipe
(bean `qou-n9j7`, PRs #6649/#6674), from `folio/quantum-observable-universe/lean`:

1. Full topological order of `QOU/**/*.lean` → `/tmp/full_topo_all.txt`
   (regenerate it; `main` adds modules daily).
2. **Dirty = source changed since the cache's SEED COMMIT, or olean missing,
   or an import dirty.** Seed commit = last `main` commit before the OLDEST
   olean mtime in the restored tree. **Re-measure it per container** — it is
   `bbb4127145` (2026-08-23 17:00Z) here on 2026-09-14, against the
   2026-08-16 `19e299946a` this line carried since 2026-09-04. Measured then:
   **1,494 of 2,600**.

   **The oldest-olean heuristic is a LOWER BOUND on the seed, and on a
   RESEEDED cache it can be far too old (2026-09-14).** `tar` preserves the
   archive's mtimes, which are *build* times, and a reseed from an
   incremental `lake build` rewrites only what was dirty — so one tarball
   holds oleans built across weeks. Measured in one restored tree: oldest
   **QOU** olean 2026-08-23, oldest **mathlib** olean 2026-09-06, a 14-day
   spread in a cache the branch describes as one 2026-09-06 seed. Too-old a
   seed **over**-reports staleness, which is the safe direction (you rebuild
   more than needed) — unlike the mtime criterion below, which under-reports.
   Do not read a closure count as the true dirty set in either direction.
3. `tools/full_rebuild.sh` over that list (put `Archimedean/PauliWitness/*`
   LAST — 25 modules at 10+ min each, nothing imports them — so the rest
   reports in ~90 min); Monitor on `^FAIL|^progress|^DONE`.

**TRAP — the per-module mtime criterion (`tools/dirty_closure.py`) is
UNSOUND and under-verified a merged claim.** It treats a module as clean when
its source's last commit is older than its olean's mtime. But a restored
tarball gives many oleans the EXTRACTION time, so an olean built from an old
source looks fresh. Measured: `QOU.KnotTheory` had `BraidWord.writhe` in its
source (line 86) and NOT in its cached olean; a sibling importing it was
reported "real red: the environment does not contain BraidWord.writhe" and
beaned as such (`qou-isps`) — it was green the moment the dependency was
rebuilt. The "157/158 library green" of #6674 was measured under that
criterion and is therefore a LOWER BOUND on staleness, not a verification;
the seed-closure rerun is the honest one. The mtime script stays only as a
fast pre-filter, never as the gate.

Other traps, each one cost a relaunch: an olean's mtime may be your OWN
earlier rebuild — derive nothing from one file's stamp; `pkill -f <script
name>` kills the shell that mentions the name (exit 144) — kill by PID; do
not run a second heavy `lean` beside the rebuild on this one-core box; the
sibling checker needs the UGB build dir on `LEAN_PATH` or two files fail
falsely; a file `main` deleted since your list was written reports as a FAIL.
Warm rate ~3-4 s/module. Content-block siblings (907+) are not modules; run
`tools/sibling_check.sh` after the library. Classify every red as
**mechanical port** vs **real** — and before beaning a real one, rebuild its
import cone under the SOUND criterion, then grep `.beans/` for it.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
