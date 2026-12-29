---
# qou-ag7m
$schema: bean/1.0.0
title: 'Antigravity: build the 5 Lean modules that run out of memory here, then reseed the lake cache'
status: todo
type: task
priority: normal
owner: Antigravity
parent: qou-ahxm
created_at: 2026-11-21T05:45:00Z
updated_at: 2026-12-29T08:20:00Z
---

Owner instruction (2026-11-21 04:42 Copenhagen): put things that fail because of a
time/resource limitation in a bean for Antigravity.

## What failed, and why
A full `lake build QOU UGB Fred2005` at main `2d317625f88` (2026-11-20) rebuilt the
whole workspace (Mathlib from scratch; the old cache's traces no longer matched).
Five QOU modules were killed by the container's memory cgroup (exit 137, ~6 GB
limit), **each one even when built ALONE** with `lake build <Module>`. Measured peak
RSS ~5.9 GB before the kill. No source error in any of them.

| module | wall before kill (alone) |
|---|---|
| `QOU.BraidsAndKnots.YoungDiagramKernel` | 105 s |
| `QOU.Interactions.GramMatrixH3Symbolic` | 113 s |
| `QOU.Mathlib.SYTEnumerationN7` | 123 s |
| `QOU.Knot.GeneratedGluingHigh` | 204 s |
| `QOU.Machinery.HeckeH4Semisimple` | 744 s |

Their downstream cone (12 modules) was therefore skipped, including the library
root `QOU`: `QOU.Archimedean.spectrahedral_phase_collapse`,
`QOU.BraidKnot.WedderburnUnconditional`, `QOU.BraidsAndKnots.HookArmLeg`,
`QOU.BraidsAndKnots.PlancherelNormalisation`,
`QOU.BraidsAndKnots.SecondMomentKernelVanishes`,
`QOU.BraidsAndKnots.YoungDiagramKernelDimPos`,
`QOU.BraidsAndKnots.YoungDiagramKernelPincer`,
`QOU.BraidsAndKnots.YoungDiagramTailFirstInstance`,
`QOU.BraidsAndKnots.YoungDiagramTransposeBridge`,
`QOU.Interactions.GramQuotientDetD`, `QOU.Knot.GeneratedCertifiedHigh`, `QOU`.
These 17 have STALE oleans in the reseeded cache (old traces), so Lake rebuilds them
on restore. **So whether these 17 compile on current main is UNVERIFIED** — not shown
red, not shown green.

## Task (needs a machine with >= 12-16 GB RAM)
1. Restore `cat/folio-assistant-sci/lake-cache/qou-v4-24-0` (reseeded 2026-11-21,
   100 % trace coverage, Mathlib 3631 oleans), then
   `lake build QOU UGB Fred2005` — only the 17 above should build.
2. Report each module green/red. A red that is a real source error is a corpus
   defect: file a bean per module.
3. Reseed: `SEED_PAPER=1 CACHE_BRANCH=cat/folio-assistant-sci/lake-cache/qou-v4-24-0
   scripts/lean-olean-cache-seed.sh --push` (run `scripts/lean-content-mathlib-gap.sh
   --build` first).

Logs from the run that found this: `/tmp/lake-full.log`, `/tmp/lake-full2.log`,
`/tmp/lb-QOU.*.log` in the coordinator container (ephemeral).

## 2026-11-25 update: steps 1-2 done by lean-direct; step 3 not done (bean qou-om0t)

The five modules were renamed by 559a7210b (the 83 -> 12 chapter consolidation),
so look them up under their new names:

| old name | current name | lean-direct result (this session) |
|---|---|---|
| QOU.BraidsAndKnots.YoungDiagramKernel | HeckeTemperleyLieb.YoungDiagramKernel | ok, 190.8 s (-j2) |
| QOU.Interactions.GramMatrixH3Symbolic | QOU.Confinement.GramMatrixH3Symbolic | ok, 183.1 s (-j2) |
| QOU.Mathlib.SYTEnumerationN7 | BraidKnotOctonion.SYTEnumerationN7 | ok, 114.6 s (-j2) |
| QOU.Knot.GeneratedGluingHigh | BraidKnotOctonion.GeneratedGluingHigh | ok, 208.1 s (-j2) |
| QOU.Machinery.HeckeH4Semisimple | HeckeTemperleyLieb.HeckeH4Semisimple | OOM at -j2 (cgroup kill, lean 8.3 GB RSS); ok at -j1, 846.6 s |

The 12-module downstream cone, under current names, is all green: QOU.MassTheory.spectrahedral_phase_collapse,
QOU.BraidsAndKnots.WedderburnUnconditional and BraidKnotOctonion.WedderburnUnconditional,
BraidKnotOctonion.HookArmLeg, .PlancherelNormalisation, .SecondMomentKernelVanishes,
.YoungDiagramKernelDimPos, .YoungDiagramKernelPincer, .YoungDiagramTailFirstInstance,
.GeneratedCertifiedHigh; HeckeTemperleyLieb.YoungDiagramTransposeBridge;
QOU.Confinement.GramQuotientDetD. The root QOU is ok (120.1 s, at 74a6167bd).

- Verification route: `lean -DautoImplicit=false -s 65536` via
  scripts/lean-direct-cone.sh, at qou 74a6167bd. This is NOT lake build.
- Machine: this container's cgroup is 15 GB, not the ~6 GB the original run
  had. So these modules are within reach of an ordinary container when run one
  job at a time. They are not Antigravity-only.
- Answer to step 2: all 17 are GREEN on current source. No corpus defect.
- Step 3 is NOT done. The base seed cat/folio-assistant-sci/lake-cache/qou-v4-24-0
  (Lake-traced) was not reseeded. Instead, the untraced lean-direct addon
  cat/folio-assistant-sci/lake-cache/qou-v4-24-0-lean-direct-refresh was
  reseeded at bedc1a000a1. It carries these oleans, with .srcsha stamps, for
  lean-direct consumers. A Lake consumer still rebuilds them from the base.
  The base reseed still needs a lake build. That build risks evicting the
  restored tree (bean 02kc), so this session left it.

## 2026-12-03 — reparented qou-c20n -> qou-ahxm (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
Session epic `qou-c20n` (coordinator 2026-11-20) is being closed. Steps 1-2 are done (2026-11-25: all 17 modules green by lean-direct). Step 3 (reseeding the Lake-traced base cache) is still open: base head `7c61a1ba876` is dated 2026-11-21, before the 559a7210b rename. It belongs with the Lean-as-content migration (L3 `qou-1f1w`).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: witness/producer hygiene. Verdict: open; needs producer re-runs or witness work. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 run at main c8987eabca (thread "Fill in Lean W1-W4, C and D2")
- `lake build HeckeTemperleyLieb.HeckeH4Semisimple`: green, all 15 H4 modules with Lake traces
  (WedderburnMulA/B/C ~5.7 GB each, Semisimple ~25 min). The old five-module list is stale:
  those QOU.* names no longer exist; the heavy cone is now HeckeTemperleyLieb.HeckeH4*.
- Library build (MathlibExt … QOU UGB Leitner2005 FothLeitner2003): reached 5319/5426 jobs, no
  source errors, then hit the 2 h session limit. NEW memory hogs: four files in
  BraidKnotOctonion/BondChiralitySixStrand (CaseGRight, CaseGpLeft, CaseGpRight, CaseGLeft), each
  > 50 min and 3–5 GB; CaseGRight and CaseGpLeft were OOM-killed (exit 137) when four ran in parallel.
  Not shown red. Next: build each alone, then the remaining ~100 jobs, then reseed.
- Container note: a detached background build does not survive between turns here (the
  container restarted twice); keep the build inside one turn.
- Reseed NOT done.

## 2026-12-19 (later) and 2026-12-26, same thread
- At main c8987eabca, every module that ran out of memory (15 so far) builds green when built
  alone, one at a time. Memory hogs: BringDiscreteSunset, LengthSpectralSequenceH4Table/H4Survival,
  FourOneEpsJet, BondCubicY2111/Y221/Y311Poly, YoungTL6, BringDualLaplacianSpectrum, MTower.H4Blocks
  (~17 min), ElectroweakCarrierBarParts, Nuclear.V23GapOrder (~46 min alone), ComptonHelicityTrace
  (10.8 GB alone), CableH4Cert31. Four builds in parallel do not fit in 15 GB for these.
- Disk trap: the shared quota filled mid-build ("resource exhausted"), which left zero-byte and
  truncated oleans. Lean then segfaulted (exit 139) on their dependents. Fix: move every module whose
  olean was written in the full-disk window to a scratch folder (/tmp/ag7m-quarantine, nothing
  deleted), so Lake rebuilds them. Watch `df` during long builds.
- The library build reached 11124/11563 with no source errors before the session stopped.
- Reseed NOT done, and the c8987eabca tree is now stale: by 2026-12-26 main had moved about 17k
  commits, with about 17k changed .lean files under folio/quantum-observable-universe/lean. A seed
  needs a fresh build of the current main.

## 2026-12-29 owner card: "Stop; hand reseed to cache lane"
- This thread stops. The reseed is handed to the Lean cache lane: build current main (one heavy module at a time, or on a larger machine) and seed cat/folio-assistant-sci/lake-cache/qou-v4-24-0. Use the memory-heavy list above.
