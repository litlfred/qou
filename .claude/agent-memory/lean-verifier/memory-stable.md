# lean-verifier — memory stable

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## STABLE — the 6-line control that PROVES `-DautoImplicit=false` is live (2026-09-13)

A bare `lean` is a **weaker** check than `lake build`: it does not read the
lakefile, so `autoImplicit` stays at Lean's default `true` while both lakefiles
set it `false`, and an unbound identifier is silently auto-bound instead of
erroring. Don't take that on trust in a new container — it is a 10-second
two-sided control, and `scripts/lean-direct-env.sh` does **not** set the flag
for you:

```lean
import Mathlib.Algebra.Ring.Defs
theorem ctl (x : Unbound) : x = x := rfl   -- `Unbound` declared nowhere
```

Measured here: bare `lean` **exit 0**; `lean -DautoImplicit=false` **exit 1,
`Unknown identifier `Unbound``**. Always pass `-DautoImplicit=false -s 65536`
(the `-s` mirrors the paper lakefile's `moreLeanArgs`; one generated module
overflows the default stack and aborts as a bare exit 134 with no source error).

## STABLE — cache shortcuts and hazards → `restore-shortcuts.md`

Before fetching 1.6 GB, check whether a **leaked `/tmp/tmp.*`** already IS the
cache (it was, 2026-09-04). Run the restore **serially** — the global
`FETCH_HEAD` makes a concurrent fetch silently truncate the tarball. And a
partial restore is normal: 2970 of Mathlib's 6996 modules, so outside that cone
`object file … does not exist` is a gap, not a defect. Detail in the sibling.

## STABLE — stream the parts INTO `tar`; do not materialise the tarball (2026-09-11)

The leak trap below exists only because the documented recipe writes one
~1.7 GiB temp file. It does not have to. Fetch into a **throwaway** repo under
`/tmp` (a fetch into the real `.git` is unreclaimable without gc — and `.git`
here is already 12 G), then pipe:

```sh
T=/tmp/cachefetch; rm -rf $T; git init -q $T
git -C $T remote add origin https://github.com/litlfred/qou   # proxy supplies auth
git -C $T fetch --depth=1 -q origin lake-cache/qou-v4-24-0    # 95 s, 1.7 G
C=$(git -C $T rev-parse FETCH_HEAD)
P=$(git -C $T ls-tree --name-only $C | grep '^lake-oleans\.tgz\.part' | sort)
( for p in $P; do git -C $T show "$C:$p"; done ) | tar xzf - -C /home/user/qou
echo "PIPESTATUS=${PIPESTATUS[*]}"   # must be '0 0'; a truncated stream is silent
rm -rf $T
```

Measured 2026-09-11 on a fresh container: fetch 1m35s, extract **50 s**, peak
disk 32 G used / 6.0 G free, back to 7.7 G free after `rm -rf $T`. **Nothing to
leak, so no `trap` needed** — but keep the `trap` if you do use `$TGZ`.

## STABLE — `lean QOU.lean` (root library, current source) is GREEN — recipe + cache (2026-09-05)

**exit 0, 10.9 s warm, zero output**, against the union mirror. Two addon
branches are needed together and both are plain-`tar`, untraced, lean-direct:

| branch | holds |
|---|---|
| `lake-cache/ugb-v4-24-0` | 29 UGB oleans — without them every `import QOU` dies at `unknown module prefix 'UGB'` |
| `lake-cache/qou-v4-24-0-root-import-closure` | 53 QOU oleans: 19 genuinely missing (4 `Hecke.*`, 2 `Mathlib.*`, 13 `QBeta.*`) + 34 rebuilt for staleness (the SchurWeyl/Specht/MathlibExt cone + `Mathlib.HeckeAlgebra`) |

Restore = build the union mirror, then `tar xzf "$T" -C "$MIR" --unlink-first`.
**`--unlink-first` is load-bearing**: mirror entries are hardlinks shared with
the real trees, and extracting through one rewrites the shared inode and
corrupts the source tree. Same rule for `lean -o`: `rm -f` the mirror olean
first. Full recipe in each branch's `README.md`.

**It certifies the import GRAPH, not the library.** The other ~2500 QOU oleans
are still the seed snapshot; full certification is the dirty-closure rebuild.

## STABLE — UGB *IS* in the qou cache as of the 2026-09-06 reseed (corrected 2026-09-11)

**The heading below is SUPERSEDED; the recipe under it is still the fallback.**
`lake-cache/qou-v4-24-0` head **`a792c46d01b`** (the 2026-09-06 gap-filled,
20-part, 1.70 GiB seed) extracts **6492 oleans** and carries all three paper
packages: root packages **3758**, QOU **2703**, **UGB 29**, **Leitner2005 2** —
plus the seven `mathlib-gap` modules (`RingTheory/HopfAlgebra/Basic`,
`Topology/FiberBundle/Basic`, `Analysis/Complex/UpperHalfPlane/Basic`, … all
verified PRESENT). So on a fresh container **one restore is the whole job**:
no `lake-cache/ugb-v4-24-0`, no `…-root-import-closure`, no
`scripts/lean-restore-gap-oleans.sh`. Verify by counting before fetching an
addon. Trace coverage measured **100.0 % in all three trees** (3758/3758,
2703/2703, 29/29) — so `.lake/RESTORED-NO-TRACES` is correctly ABSENT, and
the old blanket "a restored tree has no traces" is false for this seed.

### superseded (2026-09-05): UGB is NOT in the qou cache; build it lean-direct in ~4 min

`lake-cache/qou-v4-24-0` carries Mathlib + QOU oleans and **no UGB**, so `lean`
on anything doing `import QOU` dies at `unknown module prefix 'UGB'` —
`QOU/PhotonThreading.lean` imports `UGB.GrobnerShirshov.HeckeGS`. Verified as a
two-sided control 2026-09-05: UGB dir on `LEAN_PATH` → exit 0; off it → exit 1
with that exact error.

**Do not `lake build` the ugb package to fix this.** It has no `.lake/` at all,
so Lake would clone and build Mathlib from source (~3.3 GB) — infeasible at the
674 MB free this container had. All three manifests (root / qou / ugb) pin the
same mathlib rev `f897ebcf72cd`, so the restored oleans serve UGB directly.

Recipe: topologically order the 29 modules (`UGB.lean` + 28 under `UGB/`) by
their `import UGB.` lines, then from `folio/unital-groebner-bases/lean`
`lean -o .lake/build/lib/lean/<M>.olean -i …ilean <M>.lean` with `LEAN_PATH` =
that output dir + every `.lake/packages/*/.lake/build/lib/lean` under BOTH the
repo root and `folio/quantum-observable-universe/lean`. **29/29 exit 0, ~4 min
total, 31 MB** — 1-5 s each except `GrobnerShirshov.HeckeCompletion` at 170 s.
Preserved (plain `tar`, untraced, restore-only-for-lean-direct) on
**`lake-cache/ugb-v4-24-0`**, single 11 MB blob `addon-oleans.tgz`, no chunking:

    git fetch --depth=1 origin lake-cache/ugb-v4-24-0
    git show FETCH_HEAD:addon-oleans.tgz > "$T" && tar xzf "$T" -C "$ROOT"

`HeckeGS` and `HeckeCompletion` are **not reachable from `UGB.lean`** — the
lakefile widens `globs` for exactly that reason; a root-only build misses the
whole Hecke GS development including the `hecke_is_gs_basis` refutation.

**`import QOU` costs 7m27s COLD, 11.5 s warm — `user` was 3.7 s both times.**
Textbook cold-page-cache (§TRAP above): do not read the 7 minutes as a rebuild.

## STABLE — the honest dispositions when a proof will not close

Exactly three (AGENTS.md §1a / §"Strict Lean Discipline"): **prove it**;
**queue it** — the *real* proposition with `sorry` + `-- Ref: [key]` matching
`folio/schema/references.ts`; **demote it** — a `conjecture`, or a
content-bearing conditional class carrying the *hypotheses*. Banned: `: True :=
trivial` in any declaration kind (incl. `def`-disguised), tautologies,
`native_decide` over an unproved structural claim, an `axiom`/`class`
substituting for a proof. Otherwise `beans create "GAP: …" --type task`.

## STABLE — your verdict IS the gate; do not wait on the dead ones

CI auto-triggers are disabled (2026-06-30; `build.yml` dispatch-only, no
`lean_ci.yml`); Gemini is sunset (2026-08-01); Copilot reviews DO arrive (3–4
min) but are quota-rationed, and `get_check_runs` = 0 does not discriminate
(bean `qou-gwe9`, owned by `merge-coordinator`). Never write "CI green"; say
which verification you ran. A library file under `content/<paper>/lean/QOU/**`
has no sidecar — nothing but you checks it.

## STABLE — small explicit determinants → `authoring-traps-v4-24-0.md` §Recipe

`QOU.Shared.DetFin` has `Matrix.det_fin_four/five/six` (sorry-free, generic).
`rw [Matrix.det_fin_five]; simp only […, Fin.reduceCastSucc, <table def>];
field_simp; ring` closed a 5×5 rational-entry determinant in 14 s wall
(2026-09-03, `GramQuotientDetD.lean`). The core dsimproc `Fin.reduceCastSucc`
reduces `castSucc` numerals — no `fin_cases` needed. `sympy` is absent;
`pip install --user` works. Validate a tactic route on a stand-in scratch
against Mathlib-only oleans while the real import cone rebuilds.

## STABLE — library rebuild: the DIRTY CLOSURE, and which criterion is sound (2026-09-04, corrected the same day)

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

## BASELINE — re-measure, do not quote

| what | command | last seen | when |
|---|---|---|---|
| root mathlib oleans, healthy tree | `find .lake/packages/mathlib -name '*.olean' \| wc -l` | **3480** on the `a792c46d01b` seed — REPRODUCED exactly 2026-09-13 (3470 on 2026-09-04; 6990 on 2026-09-03) | 2026-09-13 |
| per-paper mathlib oleans (the OTHER half — check, but it may not EXIST) | `find folio/quantum-observable-universe/lean/.lake/packages -name '*.olean' \| wc -l` | **10**, and NONE is a `Mathlib/` olean — a `lake update` clones the deps and builds only the `cache` exe (5 `mathlib/Cache/*` + 3 batteries + 2 `lakefile.olean`). So still **ONE `Mathlib/` olean root, no shadowing, no union mirror** — but the SOURCE clone now lives here and a restore must not clobber it (0 on 2026-09-11; 2846 on 2026-09-04) | 2026-09-13 |
| whole restore, fresh container | `find . -name '*.olean' \| wc -l` | **6492** = root 3758 (mathlib 3480) + QOU 2703 + UGB 29 + Leitner2005 2; archive = 32461 entries / 6492 olean / 6493 trace. Tree read 6502 = those +10 pre-existing. Trace coverage **100.0 % (3758/3758)** | 2026-09-13 |
| restore cost, streamed (no tarball on disk) | §STABLE streaming recipe | fetch **1m33s** (1.70 GiB, 20 parts), extract **58 s**; disk 16 G → 25 G used, 14 G free | 2026-09-13 |
| lean-direct, 3-import Mathlib-only file (`Mathlib.Tactic` + `Ring.Defs` + `Fin.VecNotation`) | `time lean -DautoImplicit=false -s 65536 <f>` | **19.8 s cold / 2.9 s warm**; `user` 2.0 s BOTH — cold page cache, not a rebuild | 2026-09-13 |
| restore ALREADY present + bg build running | as above | **6502** = root packages 3758 (mathlib 3480) + per-paper build 2703 + per-paper packages 10 + UGB 28 + Leitner2005 2. Root 3758 AND per-paper-build 2703 both matched the seed EXACTLY ⇒ restore in place, **no fetch** (10408 on 2026-09-12, when per-paper packages held 3813). Root mathlib **100 % trace-paired** (3480/3480) | 2026-09-14 |
| union mirror over both trees, one `MathlibExt` file | `cp -aln` per §17 | **6687 oleans, 5.1 G apparent, `df` free UNMOVED** (12 G before AND after `rm -rf`) — hardlinks; also immune to the concurrent `lake build`. Real trees unchanged after removal (3758 / 2816 / 3813), so the `rm -f`-before-write rule held | 2026-09-12 |
| lean-direct, `MathlibExt/HeckeTowerWitness.lean` (warm) | `time lean -DautoImplicit=false -s 65536 <f>` | **2.9 s** wall / 4.0 s user; dep rebuilds 51 s cold (user 5.6 s — page cache) and 2.8 s warm | 2026-09-12 |
| cold vs warm lean-direct, `QBeta/ConventionDAdmissibleRoots.lean` | `time lean -DautoImplicit=false -s 65536 <f>` | **1m05s cold / 4.5 s warm**; `user` 3.3 s both — cold PAGE CACHE, not a rebuild | 2026-09-11 |
| cold vs warm `lean`-direct, one Mathlib file | `time lean <file>` | 1m52s cold / 4.7 s warm; `user` 29 s / 4 s | 2026-09-03 |
| lean-direct rebuild of the H3-Gram cone (cold) | `lean -o … QOU/{Shared/DetFin,Machinery/MarkovTraceOnHecke,Machinery/HeckeH3GramNondegeneracy,Interactions/GramMatrixH3Symbolic}.lean` | 330 / 245 / 69 / 207 s | 2026-09-03 |
| whole-library build state | `lake build QOU` | red on pre-existing failures — **not** the gate | 2026-08 |

⚠ Never treat a number here as a threshold (a stale `~2919 healthy` row once read an evicted 6990 → 2919 tree as healthy).

## BASELINE — seed-closure library rebuild, 2026-09-05 (re-measure, do not quote)

`main` `60d79979ed`, seed `19e299946a`, `tools/full_rebuild.sh` over the
seed-commit closure: **1,497 of 2,600 modules, 13,940 s (3 h 52 min)**, of
which the 22 `Archimedean/PauliWitness/*` at the end took ~30 min total (not
10 min each this time — they had been rebuilt earlier in the day) and the
`Machinery/HeckeH4*` block maps ~85 min for one hundred modules. Result:
**1,495 green; 1 real red** (`ParticleInteractions/silver_ratio_beta_decay_null`,
3 proof errors, bean `qou-4a7a`); 1 false red from a missing `UGB` path (fixed
in the script). So the library on that `main` is green except one module.
Command to reproduce is the recipe above; expect ~4 h on this box.

## STABLE — the SessionStart `lake build` log may already CONFIRM your diagnosis (2026-09-12)

AGENTS.md notes `/tmp/qou-lake-build.log` is kept; the point worth having is that it is an
**independent second opinion from the canonical path**, free. Verifying one new file, the
background build (not commissioned by me, and *failed* — status `attempts: 5`) had reached
`✖ [6641/6642] Building QOU.MathlibExt.HeckeTowerWitness` with the **identical** error my
lean-direct gate found, at the same `188:59`. One `grep '✖'` turned a single-harness claim
into two agreeing methods, and simultaneously showed the other **6641** modules building.
A `status: failed` in that JSON is therefore not a reason to ignore the log — read it
*first* and check whether the sole failure is the file you were sent to verify.

**🛑 DATE THE LOG BEFORE BELIEVING IT — measured the SAME DAY, on the same file.** The
entry above is true of the run that produced it and reads as though the log is always
current. It is not: it is written **once per session start** and never refreshed. Second
pass on `HeckeTowerWitness.lean`, the log was stamped **18:43 UTC** against a fix commit at
**19:00** and a further edit at **19:08**, so its `✖` — same module, same `188:59`, same
`Set.image_subset` deprecation — described a file **two revisions dead**. Quoting it would
have reported a fixed defect as live, with the authority of "two agreeing methods".
Discriminator, three cheap fields: `ls -la /tmp/qou-lake-build.log` vs
`git log -1 --format=%ci` on the file **and** its `ls -la` mtime. Older than either ⇒ it is
history, not a second opinion. (The `timestamp` in `/tmp/qou-lean-build-status.json` dates
the same run.)
