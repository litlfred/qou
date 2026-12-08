---
# qou-5vkl
title: Stability
status: in-progress
type: milestone
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:09:56Z
updated_at: 2026-12-08T21:51:01Z
---

qou-side platform work, witness integrity, bean hygiene, and the migration onto current folio-assistant.



## 2026-11-29T10:05Z — takeover (cloud session, thread "Drain the stability epic")
The qou-s028 relay manager stalled (last snapshot 02:26Z). This session picks up the Stability milestone: triage of the 240 open non-epic beans (close those whose work landed on main, with evidence; fix mechanical infra items; collect owner decisions on one card). Stalled drain/strangle PRs are handled by the thread "Take over stalled qou PRs"; merges stay with the CI-green thread. Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4

## 2026-12-08 — Owner Architectural Ruling: 6-Stage Functor-Boundary Organization (`T0..T5`)

Per owner directive (*"do all as recommended on split... move paper and bean up as part of stability milestone to organize lean according boundaries like these and archimedean"*), `qou-5vkl` (`Stability`, elevated to `priority: high`) governs the **6-stage Functor-Boundary Organization (`T0..T5`)** across **BOTH** the Lean library (`folio/quantum-observable-universe/lean/QOU/`) and upfront paper exposition (**Ch. 0, Ch. 2, App. G**):

- **`T0` Ring-Free Braided Aether `(C, A)`** (`0` `[CommRing R]`, `0` `+`, `0` `ModuleCat`, `0` `Matrix`, `0` `ℝ`)
- **`T1` Observable Quotient / Bruguières Modularization `C_τ`** (`C ↠ C_τ`, `0` `[CommRing R]`)
- **`T2` Pre-Fibre `R`-Linear Chiral Braided / Bressler Algebroid–Gerbe Category `D_R`** (`End(1) ≃ R`, `Ω¹ = ker μ`, categorical Dirac/Woronowicz/Bismut biproducts, Hecke/TL/Jucys–Murphy/Markov traces — `0` `ModuleCat`, `0` `LinearMap`, `0` `Matrix`, `0` `[Field]`)
- **`T3` Basis-Free Hopf-Monad / Comodule Fibre `R-Mod`** (`F : D_R → R-Mod`, Tannakian coend comparison, worked `Задачи` polynomial/jet modules — `0` `Matrix`)
- **`T4` Coordinate Matrix Realization `Mat_n(R)`** (`det = 1 ↔ SL_2(R)`, Bichon gauge `G^T E G = E_std`, finite-ring CA)
- **`T5` Archimedean Realisation `QOU/Transcendental/`** (`ι_Arch : R → ℝ/ℂ`, guarded by `transcendental-boundary` & `transcendental-per-theorem`).

Tracked child work items under `qou-5vkl`:
- `qou-pt00` (epic): Pre-Transcription & Functor-Boundary Lean/Paper Strangulation (`T0..T4` Bruguières–Bressler + `T5` Archimedean Boundary Organization)
- `qou-pt01` (Tranche 0+1): Upfront `T0..T5` paper architecture (Ch. 0 / Ch. 2 / App. G), 12th strict ratchet `pre-transcription` in `lean-qa.py` / `strangler-ratchet-diff.py`, `FunctorialQOUModelsAndNaturality.lean` `T0..T4` split, pre-fibre Dirac lift, & `3,529`-module triage
- `qou-pt02` (Tranche 2): Full `QOU/` namespace and domain-module reorganization along `T0..T4` and `T5 Transcendental` functor boundaries.
