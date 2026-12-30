---
# qou-dq3c
$schema: bean/1.0.0
title: 'Epic: Pullback results to vacuum ring & quadratic aether extension; clarify QU vs QOU axioms vs transcription functor and clean up hypotheses'
status: in-progress
type: epic
priority: high
tags:
    - strangler
    - vacuum-ring
    - pre-transcription
created_at: 2026-12-17T12:01:25Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-stm0
---

Owner directive (litlfred, 2026-12-17, verbatim):
> "i want to set up an new epic under the strangulation milestone: pullback resutlts to vacuum ring/quadratic extension. crladurfy ahere do we need QU or QOU axoims vs transcription functor. clean up hypotheseis."

Sits under strangulation milestone `qou-ifwe` (sibling to `qou-dk7p` analytic/transcendental stratification, `qou-b86f` divided powers, and `qou-pt00` pre-transcription functor-boundary stratification).

## Baseline on `origin/main` (`d5d11e43880`, 2026-12-17)
`pre-transcription-audit.py`: `4,113` `T0..T4` modules (`T0`: `773`, `T1`: `14`, `T2`: `1,976`, `T3`: `293`, `T4`: `1,057`) + `3,712` `T5` (`Transcendental`), `0` `QOU/PreTranscription/` zone violations.

## Canonical 5-Stratum Hypothesis Hierarchy
1. **Stratum V0 (`T0` Ring-Free Braided Monoidal / Vacuum Monoid `End_C(1)`):** Eckmann-Hilton commutativity of `End_C(1)`, braid-word well-foundedness, coalgebra shifts, frame coaction `δ_X` and `act_X` naturality (`0` `[CommRing]`, `0` `QU`/`QOU` differential/rigidity, `0` `τ`).
2. **Stratum V1 (`T2-Vacuum`, Pre-Chiral Vacuum Ring `k := End_C(1)` with Closed-Loop Scalar `δ ∈ k`):** Every bar-invariant (`Gal(k_q/k)`-fixed) identity — Chebyshev quantum integers `[n]_q = u_n(δ)`, symmetric Laurent sums `q^n + q^{-n} = s_n(δ)`, `h^2 = δ^2 - 4`, Temperley-Lieb `TL_n(δ)`, cleared Jones-Wenzl recurrences, mixed-crossing cubic `(V - 1)(V^2 + (δ^2 - 3)V + 1) = 0`, palindromic Borromean core `t(δ)`, Higgs Plancherel square `(δ^2 - 1)^2 / 36`, bulk quantum-pressure gap `|Q_bulk| = δ - 2` (`0` chiral root `q`, `0` `QU`/`QOU`, `0` `τ`).
3. **Stratum V2 (`T2-Aether`, Quadratic Aether Extension `k_q := k[x]/(x^2 - δ x + 1)`, Rank-2 Free `AetherQuadExt k δ`):** Every chiral / bar-odd pre-fibre identity requiring a root `q` of `x^2 - δ x + 1 = 0` — Hecke `H_n(k_q)` (`σ^2 = h σ + 1`), multiplicative formal group coordinate `ħ_q = 1 - q^{-1}` (`ħ_{q q'} = ħ_q + ħ_{q'} - ħ_q ħ_{q'}`), cleared two-row Markov parameter `δ z_2 = q^2`, Galois deck CPT intertwiner `ι : q <-> δ - q = q^{-1}`, bare dipole coset `q u_9(δ) u_10(δ)`, neutron-proton traced-volume sign factor `h ((δ^2 - 1)^2 + 1)` (`0` `QU`/`QOU` bundles, `0` `τ`).
4. **Stratum A1 vs A2 (`QU` Def. 2.3.2 vs `QOU` Def. 3.1.1 Pre-Fibre Axioms in `D_R`):**
   - **`QU` (Def. 2.3.2):** Temporal braiding (Axiom 1), frame coaction `δ_X` & `act_X` (Axiom 2), symmetric Frobenius Peter-Weyl truncations `A_{<= J}` without global Pareigis collapse (Axiom 3), plus on `D_R`: unit simplicity `R ≃ End_{D_R}(1_R)` and universal first-order differential calculus `Ω^1(τ_D A) = ker τ_D(μ)` (Kähler-Woronowicz forms, biproduct Dirac square `D_odd^2`). No rigidity, no link closure, no non-degenerate Haar radical, no `Λ^2 V ≃ 1`.
   - **`QOU` (Def. 3.1.1):** Rigidity/duals `W^∨` (link closure & antiparticles, Axiom 1), non-degenerate Haar radical `ker τ(ev_A)^♭ = 0` (Frobenius self-duality & Rieffel quotient, Axiom 2), Observability `Hom(1, Ad(A_R)) = 0` (Axiom 3), Measurability `c_1 = c_2 = 0` (Axiom 4), and `Λ^2 V ≃ 1_R` + two-strand chirality `β_{V,V}^2 != id` (Axiom 5, needed only to extract `(k, δ) -> k_q` on `V^{⊗ n}`, after which polynomial Hecke/TL algebra drops back to V1/V2).
5. **Stratum T3/T4 (Post-Transcription Fibre `τ = F ∘ τ_D : C -> R-Mod`):** Restricted strictly to results depending on `ℕ`-valued module rank `n = rank_R τ(V_0)` (`N46` Bichon `B(E)` separation), post-`τ` module trace `tr_R` (`N14` Koide `2/3`, `N33` `1/dim W_s`), module symmetric flip `swap_{M,M}` & intrinsic modular clock `U_* = E^{-T}E`, maximal torus `R`-points `Hom_{R-Alg}(τ(A), R)`, and `Λ^{even} R^5` state-space dimension (`N34`, `N37`).

Note: Any restatement of an existing monograph block's mathematical claim follows the ASK-FIRST owner card rule (`owner-rulings.md`); pure Lean hypothesis weakening/generalization with backward-compatible specialization lemmas and audit/ratchet tooling proceeds directly.


## Measured Corpus Census (`origin/main` `c2cf25ba30d`, `vacuum-aether-axiom-audit.py`) & SM-27 Synthesis Pillar (`2026-12-17T12:29:16Z`)
- **6-Stratum Census (`4,115` `T0..T4` Lean modules / `4,470` monograph `.md` blocks):**
  `V0`: `749` Lean / `1,572` `.md`; `V1`: `1,416` Lean / `123` `.md`; `V2`: `569` Lean / `1,081` `.md`; `A1` (`QU`): `14` Lean / `57` `.md`; `A2` (`QOU`): `27` Lean / `739` `.md`; `T3_T4` (post-`τ`): `1,340` Lean (`T3=291`, `T4=1,049`) / `898` `.md`.
- **Over-Hypothesis Debt Totals:** `field_on_ring_algebra = 705` (`593` Lean, `112` `.md`); `chiral_q_on_bar_even = 18` Lean; `overbundled_qou_axiom = 157` (`7` Lean, `150` `.md`); `gratuitous_post_tau_fibre = 1,148` Lean (`74 / 87` in `QOU/StandardModel/`, `22 / 24` in `QOU/EightfoldWay/`).
- **Strategic Synthesis Pillar (`qou-sm5m`, owner directive 2026-12-17):** Strangulation is explicitly directed at exposing the **Five Universal Master Theorems** from which all 27 SM Lagrangian terms and 26 parameters descend.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-ifwe` to nearest legal milestone ancestor `qou-stm0` (`epic` requires a `milestone` parent).
