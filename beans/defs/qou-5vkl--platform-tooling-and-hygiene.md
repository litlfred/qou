---
# qou-5vkl
$schema: bean/1.0.0
title: Stability, platform & swarm
status: in-progress
type: milestone
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:09:56Z
updated_at: 2026-12-22T09:31:16Z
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

Owner-approved Wave-5 Post-Wave-4 Gap-Closure Rollout (2026-12-09, `/tmp/qou6.md`, linked under `qou-spz0` / `qou-5vkl` / `qou-10v9`):
- [x] `qou-w5n1` (completed in `#13307` @ `0d04c4c2d030`): Davies–Nix Yukawa-folded `1/r` Maxwell Coulomb + FCC droplet surface-symmetry stiffening + Nilsson–Strutinsky prolate `ΔB_def(β₂)` (`QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean`);
- [x] `qou-w5n2` (completed in `#13304` @ `520360756dc6`): Proved topological simplicial + 4-row Jucys–Murphy `[k⁴]` `2k(k-4)` zero-crossing (`A = 16`) regime splice for `A = 2..16` (`QOU/Nuclear/SimplicialRegimeBoundary.lean`);
- [x] `qou-w5n3` (completed in `#13300` @ `7c2432fb9bf1`): Zero-fit Otsuka monopole tensor (`1f_{7/2}` iron-peak) spin-saturation law + `T = 0` `N ≈ Z` deuteron condensate (`QOU/Nuclear/OtsukaMonopoleTensor.lean`);
- [x] `qou-w5m4` (completed in `#13302` @ `438997c4c352`): Dispersive inelastic `T₁(0, Q²)` magnetic-polarizability subtraction & Breit–Darwin recoil closing `Δm_np < 2.5 keV` (`< 0.20%`) and `Q_{β⁻}(n) < 0.30%`;
- [x] `qou-w5e5` (completed in `#13291` @ `bb585ff3c4a0`): Two-stage projective GQW electroweak threshold RG (`N_H = 2` Type-B Higgs & bar-chiral `M_R(q₀)`) + bottle-vs-beam `τ_n(q₀)` discriminator (`QOU/StandardModel/TwoStageWeinbergThresholdRG.lean`);
- [x] `qou-w5l6` (completed in `#13299` @ `e4c27f22c5fc`): Unconditional Stage-`T2` `[CommRing R]` `N_c = 3` `ℤ/3ℤ` color-singlet equipartition discharge of `TypeBMuonCountertermClass` (`+211.21 ppb -> -1.025 ppb` `[Derived]`, `QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean`);
- [x] `qou-w5c7` (completed in `#13297` @ `70fbf81b87e2`): Row-2 lack-of-`1p`-core Coulson–Bent `2s–2p` VSEPR rehybridization (`NH₃, H₂O ±0.05°`) & BCS Kramers `u_m² v_m²` `α`-preformation (`< 0.08 dex`, `QOU/Chemistry/CoulsonBentRow2Hybridization.lean`).

Owner-approved Wave-6 Standard Model Full 27-Monomial `L_SM` Closure Rollout (2026-12-09, `/tmp/qou7.md`, sequenced right after Wave-5, linked under `qou-spz0` / `qou-5vkl` / `qou-10v9`):
- [x] `qou-w6s1` (completed in `#13293` @ `1f3ecd7ee32f`): Sector I Op `#4` — Strong CP (`θ̄_tree = 0` eliminating `θ = π`) coexisting with `J_CP ≠ 0` via complex nearest-neighbor (`z₁₃ = 0`) skew-Cayley `SU(3)` over `GaussPair R` (`QOU/StandardModel/StrongCPNearestNeighborSU3.lean`);
- [x] `qou-w6s2` (completed in `#13298` @ `62ebfad06371`): Sector III Ops `#3, #11–#13` — `α_s(M_Z)` via upward IR→UV 2-loop confinement flow from `m_p/[3]_{q₀}` across `N_f = 3 → 4 → 5` (`QOU/StandardModel/StrongCouplingBetaCascade.lean`);
- [x] `qou-w6s3` (completed in `#13301` @ `ff4bc8d963aa`): Sector IV Ops `#22–#23` — Higgs mass `m_H` & quartic `λ` via `U_{q₀}(su₂)` spin-1 Plancherel ratio `[3]_{q₀}/6 = 1/2 + h_A²/6` (`124.903 GeV`) & 2-loop Coleman–Weinberg criticality at `M_R(q₀)` (`QOU/StandardModel/HiggsPlancherelAndSpectralTrace.lean`);
- [x] `qou-w6s4` (completed in `#13306` @ `471e3815215a`): Sector V Ops `#25–#26A` — Heavy quark masses `(m_t, m_b, m_c)` via `Λ^{even} K⁵` gauge–Yukawa Pendleton–Ross IR focusing (`y_t = g_U`), `5̄` `y_b = y_τ` lock, & trace-free `B - L` Georgi–Jarlskog Clebsch `3(+1) + 1(-3) = 0` (`QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`);
- [x] `qou-w6s5` (completed in `#13303` @ `ad3e4736f652`): Sector V Ops `#25–#26B` — Heavy CKM `(|V_cb|, |V_ub|)`, `δ_CKM`, & Jarlskog `J_CP ≠ 0` from common-scale complex nearest-neighbor skew-Cayley `U_u† U_d ∈ SU(3)` with `θ̄_QCD = 0` (`QOU/StandardModel/ComplexSkewCayleyJarlskog.lean`);
- [x] `qou-w6s6` (completed in `#13305` @ `092a8a177b3f`): Sector V Op `#27` — Sub-eV neutrino splittings `(Δm²₃₁, Δm²₂₁)` & `U_PMNS` (`θ₁₂, θ₂₃, θ₁₃, δ_CP`) locking Majorana `M_R` strictly to `qou-w5e5`'s Weinberg `B - L` scale `M_R(q₀)` + `A₄ ⊂ Aut(Σ₄)` TBM frame dressed by `U_e†` (`QOU/StandardModel/BringA4SeesawPMNS.lean`).

- 2026-12-09T13:49Z (merge-steward): Landed Batch 1 leaf uplift (`22` modules `Stage T4 -> Stage T2`, `pre-transcription-baseline.json` `1,559 -> 1,532` [`-27`], `base-ring-baseline.json` `1,264 -> 1,238` [`-26`]) and landed on `origin/main` via PR #13311 (`95b3d446bb59b1b5e82941ca73a23250f0376ca4` -> `d3815e3b75a2f3f5dec1d6329349155dfcee4aa8`).


2026-12-19 (owner, 09:58Z: "Full t2 rewrite"): the three files are rewritten at stage T2 on branch
claude/project-thread-byavpu (commits 291f6f3dd and the follow-up). New Core/HeckeWordAction.lean builds
the right and left actions of a presented algebra from words, with no endomorphism algebra.
HeckeNormalFormBasis: explicit combinations instead of Submodule; faithfulness without Orzech, since each
Jones word evaluates to one basis vector T_{pi(c)} with pi injective (ev_fam, permC_injective).
HeckeWedderburnData/Symbolic: seminormal action from words. No T3 tokens remain; standard axioms only.
No Strangler-admit line is needed. Item 2 (existence of E_T) is still open.

- 2026-12-19: PR https://github.com/litlfred/qou/pull/15865 opened (owner tap); with merge steward.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Retitled from "Stability"; absorbs swarm management. Content epics moved to their topic milestones; this milestone is for tooling, migration and process.
