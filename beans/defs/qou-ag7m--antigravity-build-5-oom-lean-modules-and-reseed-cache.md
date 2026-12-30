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
updated_at: 2026-12-30T03:05:00Z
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

## 2026-12-30 Lean v4.35.0 17-module compile & peak-RSS verification (origin/main @ 6e5cfaac663)
- Session: `https://claude.ai/code/session_553e3ab2d4054519984f5c6e8f19df5d` (Antigravity macOS 24 GB RAM host, `Lean v4.35.0`, `-j 1`, `LEAN_NUM_THREADS=1`, `nice -n 15`, `/usr/bin/time -l`, isolated `/tmp/lean-ovl-ag7m` overlay with `< 400 MiB` temporary `.olean` cone cap, cleaned on exit).
- Multi-part `Lean v4.35.0` overlay artifact support (`.olean`, `.olean.server`, `.olean.private`, `.ir`, `.ir.sig` + `mathlib-contrib-direct`) authored in Ready PR `#21692` (`fc6468e30cfb28e4a6bf5975435d0a192deace39`, `Closes #21691`).
- Verdict: **`16 / 16` non-root modules (`5/5` original OOM targets + `11/11` non-root downstream targets) compiled `PASS` (`exit 0`, `0 sorry`, `0` source errors)** on `Lean v4.35.0`. Target `#17` (`QOU.lean` root aggregator) was deferred per the `400 MiB` temporary `.olean` cap (`27,430` local imports + `813` Batch-6 `MathlibContrib` modules).

| # | Legacy `QOU.*` Name | Current `origin/main` Module (`File Path`) | `MathlibContrib` vs `QOU` | Exit | Wall Time | Peak RSS | Error / Notes |
|---:|---|---|---|---:|---:|---:|---|
| 1 | `QOU.BraidsAndKnots.YoungDiagramKernel` | `MathlibContrib.QuantumAlgebra.YoungDiagramKernel` + shim `HeckeTemperleyLieb.YoungDiagramKernel` (`HeckeTemperleyLieb/YoungDiagramKernel.lean`) | `MathlibContrib` + `QOU` shim | `0` | `89.58 s` (shim `10.62 s`) | `5,249.1 MiB` (`5.13 GiB`; shim `1,414.1 MiB`) | `PASS` (`0 sorry`) |
| 2 | `QOU.Interactions.GramMatrixH3Symbolic` | `QOU.Confinement.GramMatrixH3Symbolic` (`QOU/Confinement/GramMatrixH3Symbolic.lean`, `898 L`) | `QOU` | `0` | `45.08 s` | `4,171.8 MiB` (`4.07 GiB`) | `PASS` (`0 sorry`; dep `HeckeH3GramNondegeneracy`: `22.64 s`, `5,131.9 MiB`) |
| 3 | `QOU.Mathlib.SYTEnumerationN7` | `BraidKnotOctonion.SYTEnumerationN7` (`BraidKnotOctonion/SYTEnumerationN7.lean`, `42 L`) | `QOU` | `0` | `60.89 s` | `8,554.8 MiB` (`8.35 GiB`) | `PASS` (`0 sorry`; highest single-module RSS, exceeds `6 GB` web cgroup) |
| 4 | `QOU.Knot.GeneratedGluingHigh` | `MathlibContrib.LowDimTopology.GeneratedGluingHigh` + shim `BraidKnotOctonion.GeneratedGluingHigh` (`BraidKnotOctonion/GeneratedGluingHigh.lean`) | `MathlibContrib` + `QOU` shim | `0` | `95.74 s` (shim `6.83 s`) | `6,697.5 MiB` (`6.54 GiB`; shim `2,157.1 MiB`) | `PASS` (`0 sorry`; exceeds `6 GB` web cgroup) |
| 5 | `QOU.Machinery.HeckeH4Semisimple` | `HeckeTemperleyLieb.HeckeH4Semisimple` (`HeckeTemperleyLieb/HeckeH4Semisimple.lean`, `852 L`) | `QOU` | `0` | `37.43 s` (`1,353.3 s` 17-mod H4 cone) | `5,756.5 MiB` (`5.62 GiB`; cone peak `6,871.0 MiB` / `6.71 GiB`) | `PASS` (`0 sorry`; `394.8 MiB` H4 cone `.olean`s; peak on `HeckeH4WedderburnMulC`) |
| 6 | `QOU.Archimedean.spectrahedral_phase_collapse` | `QOU.MassTheory.spectrahedral_phase_collapse` (`QOU/MassTheory/spectrahedral_phase_collapse.lean`) | `QOU` | `0` | `6.58 s` | `2,859.9 MiB` (`2.79 GiB`) | `PASS` (`0 sorry`) |
| 7 | `QOU.BraidKnot.WedderburnUnconditional` | `BraidKnotOctonion.WedderburnUnconditional` (`BraidKnotOctonion/WedderburnUnconditional.lean`) | `QOU` | `0` | `4.97 s` | `2,943.4 MiB` (`2.87 GiB`) | `PASS` (`0 sorry`) |
| 8 | `QOU.BraidsAndKnots.HookArmLeg` | `BraidKnotOctonion.HookArmLeg` (`BraidKnotOctonion/HookArmLeg.lean`) | `QOU` | `0` | `2.65 s` | `2,884.5 MiB` (`2.82 GiB`) | `PASS` (`0 sorry`) |
| 9 | `QOU.BraidsAndKnots.PlancherelNormalisation` | `BraidKnotOctonion.PlancherelNormalisation` (`BraidKnotOctonion/PlancherelNormalisation.lean`) | `QOU` | `0` | `2.99 s` | `2,991.9 MiB` (`2.92 GiB`) | `PASS` (`0 sorry`) |
| 10 | `QOU.BraidsAndKnots.SecondMomentKernelVanishes` | `BraidKnotOctonion.SecondMomentKernelVanishes` (`BraidKnotOctonion/SecondMomentKernelVanishes.lean`) | `QOU` | `0` | `2.94 s` | `3,002.1 MiB` (`2.93 GiB`) | `PASS` (`0 sorry`) |
| 11 | `QOU.BraidsAndKnots.YoungDiagramKernelDimPos` | `BraidKnotOctonion.YoungDiagramKernelDimPos` (`BraidKnotOctonion/YoungDiagramKernelDimPos.lean`) | `QOU` | `0` | `2.92 s` | `2,864.2 MiB` (`2.80 GiB`) | `PASS` (`0 sorry`) |
| 12 | `QOU.BraidsAndKnots.YoungDiagramKernelPincer` | `BraidKnotOctonion.YoungDiagramKernelPincer` (`BraidKnotOctonion/YoungDiagramKernelPincer.lean`) | `QOU` | `0` | `3.70 s` | `2,967.0 MiB` (`2.90 GiB`) | `PASS` (`0 sorry`) |
| 13 | `QOU.BraidsAndKnots.YoungDiagramTailFirstInstance` | `BraidKnotOctonion.YoungDiagramTailFirstInstance` (`BraidKnotOctonion/YoungDiagramTailFirstInstance.lean`) | `QOU` | `0` | `2.53 s` | `2,894.9 MiB` (`2.83 GiB`) | `PASS` (`0 sorry`) |
| 14 | `QOU.BraidsAndKnots.YoungDiagramTransposeBridge` | `HeckeTemperleyLieb.YoungDiagramTransposeBridge` (`HeckeTemperleyLieb/YoungDiagramTransposeBridge.lean`) | `QOU` | `0` | `1.96 s` | `1,503.0 MiB` (`1.47 GiB`) | `PASS` (`0 sorry`) |
| 15 | `QOU.Interactions.GramQuotientDetD` | `QOU.Confinement.GramQuotientDetD` (`QOU/Confinement/GramQuotientDetD.lean`) | `QOU` | `0` | `5.87 s` | `3,167.1 MiB` (`3.09 GiB`) | `PASS` (`0 sorry`) |
| 16 | `QOU.Knot.GeneratedCertifiedHigh` | `BraidKnotOctonion.GeneratedCertifiedHigh` (`BraidKnotOctonion/GeneratedCertifiedHigh.lean`) | `QOU` | `0` | `7.95 s` | `2,508.9 MiB` (`2.45 GiB`) | `PASS` (`0 sorry`) |
| 17 | `QOU` | `QOU` (`QOU.lean`, `17,936 L` root aggregator) | `QOU` root | skipped | — | — | Stopped per `400 MiB` temporary `.olean` cap (`27,430` local imports [`24,108` non-shim, `~8–12 GB` `.olean`s] + `813` unbuilt Batch-6 `MathlibContrib` `.olean`s) |

- **`HeckeTemperleyLieb.HeckeH4*` 17-module cone breakdown (`-j 1`):** `HeckeH4BlockMap211` (`428.55 s`, `6,185.6 MiB`), `HeckeH4BlockMap31` (`397.11 s`, `5,476.8 MiB`), `HeckeH4WedderburnCoord` (`235.82 s`, `3,446.0 MiB`), `HeckeH4WedderburnMulC` (`60.10 s`, **`6,871.0 MiB`**), `HeckeH4WedderburnMulB` (`46.96 s`, `5,567.5 MiB`), `HeckeH4AlgebraLaws` (`46.01 s`, `5,556.5 MiB`), `HeckeH4WedderburnMulA` (`43.96 s`, `5,490.3 MiB`), `HeckeH4Semisimple` (`37.43 s`, `5,756.5 MiB`), `HeckeH4BlockMap22` (`32.99 s`, `3,494.9 MiB`), `HeckeH4Characters` (`13.59 s`, `3,186.1 MiB`), `HeckeH4StabilizationRung` (`4.97 s`, `1,652.9 MiB`), `MatrixSemisimple` (`3.39 s`, `2,838.6 MiB`), `HeckeH4WedderburnInv` (`3.21 s`, `2,877.2 MiB`), `MatrixSemisimpleGeneral` (`2.90 s`, `2,862.8 MiB`), `HeckeH4Wedderburn` (`2.83 s`, `2,860.9 MiB`), `HeckeH4BlockRep` (`2.61 s`, `2,836.4 MiB`).
- **Cache-lane note (`MathlibContrib` Batch-5 vs Batch-6 `.olean` delta):** `lake-manifest.json` (`8d623620a9d`, *"Lean split batch 6: 1,000 modules now live in MathlibContrib"*) pins `litlfred/mathlib4` (`MathlibContrib`) at `bee7336fc2d1cdc09b329999206db79f5d2eac62` (checked out in `.lake/packages/mathlib-contrib-src`), whereas `.lake/packages/mathlib-contrib-direct` was prebuilt at Batch-5 `b3d19a12c9f55e013fcfdb2c2fa46d59fdf55d4c` (`3,378` `.olean`s, missing `813` Batch-6 `.olean`s). All `5` Batch-6 modules in `qou-ag7m`'s dependency cone (`ShapeParameter`, `SYTEnumeration`, `SYTHookFormulaRows`, `SYTHookFormulaBetaProd`, `IdentityIPlancherelConditional`) compiled `exit 0` from `mathlib-contrib-src` on `Lean v4.35.0`. Reseeding `mathlib-contrib-direct` to `bee7336fc2d1` belongs to the cache lane per the `2026-12-29` owner card above.
