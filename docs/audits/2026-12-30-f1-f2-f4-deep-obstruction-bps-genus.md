# Deep Obstruction Attack on `F1`, `F4`, and `F2` — Koszul Screening Sign (`s = -1`), Classical `λ_0 = 1/8` BPS Threshold, Higher-Genus `k(g) = 2(2g - 1)` Seesaw Ladder, & Generic-Rank `(r_V, r_W)` Pullback

**Date:** 2026-12-30  
**Lean Verification File:** [F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge.lean](file:///home/antigravity/worktrees/w10-f1-f2-f4-deep-obstruction/folio/quantum-observable-universe/lean/QOU/StandardModel/F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [f1_f2_f4_deep_obstruction_bps_genus_probe.py](file:///home/antigravity/worktrees/w10-f1-f2-f4-deep-obstruction/computations/standard_model/f1_f2_f4_deep_obstruction_bps_genus_probe.py)  
**Witness Artifact:** `computations/standard_model/f1-f2-f4-deep-obstruction-bps-genus.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary

Extending PR `#22052` directly past the three structural obstructions isolated for **`F1`**, **`F4`**, and **`F2`**, this pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0` audit proves:

1. **`F1` Koszul Screening Sign Selection (`s = -1`) & Generic-Genus Pullback (`N_v^{tree}(g, r_W; q)`):**
   - `f1_koszul_screening_selects_s_minus_one`: Proves `(1 - p)^2 < 1` on `0 < p < 1` (strict Koszul loop screening) and proves on the Higgs VEV self-consistency system `N_v = T + s H α (1 - c α)` (`s^2 = 1`, `α N_v = 1`) the exact triple equivalence **`N_v < T ↔ s = -1 ↔ 1 < T α`** (selecting screening `s = -1` uniquely over anti-screening `s = +1`).
   - `f1_generic_genus_even_rung_pullback`: Pulls back `r_W N_v^{tree}(g, r_W; q) = q ∏_{j=1}^g [2j]_q` via exact Chebyshev recursion for arbitrary genus `g = r_V + 1`, proving exact classical symplectic Weyl-group order `|W(C_g)| = 2^g g!` (`48, 384, 3840, 46080` for `g = 3, 4, 5, 6`), bar-invariance, strict `q > 1` growth, and inverse `r_W`-scaling (`r_W = 3` lowers `N_v^{tree}` by `2/3` vs SM `r_W = 2`).
   - *Honest boundary (`fake_retirements = 0`):* Selecting `s = -1` follows algebraically from screening (`N_v < T`); deriving the screening sign directly from the continuum electroweak path integral remains an explicit continuum bridge (`F1` stays Open).
2. **`F4` Classical `λ_0 = 1/8` BPS Self-Dual Threshold & Arbitrary-Rank `r_V` Pullback:**
   - `f4_bps_unit_coupling_threshold_and_electroweak_ratio`: Eliminates `v^2` between `m_H^2 = 2 λ v^2` and `4 M_W^2 = g_2^2 v^2` to prove `g_2^2 m_H^2 = 8 λ M_W^2`, exact triple classical equivalence `2 m_H = v ↔ 8 λ = 1 ↔ 72 λ = [3]_1^2`, exact unit-coupling BPS self-dual threshold (`g_2 = 1 ⇒ (m_H = M_W ↔ 8 λ = 1)`), and general Plancherel ratio `3 g_2 m_H = [3]_q M_W` (`m_H / M_W = [3]_q / (3 g_2)`).
   - `f4_generic_rank_higgs_pullback_bps_invariance_and_q_lift`: Pulls back `m_H(q; r_V) = [r_V]_q v / (2 r_V)` (`D = 8 r_V^2`: `72, 200, 392` for `r_V = 3, 5, 7`), proving **complete rank-independence of `λ_0 = 1/8` (`2 m_H = v`) at `q = 1`** and strict monotone rank lift `1/8 < λ(3) < λ(5) < λ(7)` for `q > 1`.
   - *Honest boundary (`fake_retirements = 0`):* Physical `g_2(M_Z) ≈ 0.653 ≠ 1`, so identifying the classical `q = 1` spectral normalization with the unit-coupling BPS point `λ_0 = 1/8` remains an explicit non-perturbative premise (`F4` stays Open).
3. **`F2` Higher-Genus Modular Curve Seesaw Ladder `k(g) = 2(2g - 1)` (`g = 1..6`):**
   - `f2_higher_genus_seesaw_ladder_and_bring_g4_uniqueness`: Proves `2(2g - 1) = 14 ↔ g = 4` (uniquely linking Bring's genus `g = 4` to `dim G_2 = 14`), exact `+4` rung increment per genus, `> 256×` scale separation per genus (`1/w^4 = 344.87×` at `q_0`), and proves **at most one genus `g ≥ 1`** can enter ANY scale corridor `[M_min, M_max]` with `M_max < 256 M_min`.
   - *Honest boundary (`fake_retirements = 0`):* Continuum RG running of the Dirac Yukawa ratio `m_D(M_R) / m_t` remains the explicit anchor selecting the target corridor (`F2` stays Fit/Conditional).

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **Direct Upstream QOU Bridges:**
   - PR `#22052` (`F1F2F4FixedPointSeesawAndPlancherelClosureBridge.lean`) — Disjoint `F1/F2/F4` fixed-point cubic uniqueness, `k = 14` rival exclusion, and `72 = 8 [3]_1^2` equivalence.
   - PR `#21752`, `#21783`, `#21794` — Coupled `(V, W, W^*)` Koszul screening `(1 - p)^2` and homological parity screening dichotomy.
   - PR `#21999`, `#22014` — Generic `(r_V, r_W)` Chebyshev `[r_V]_q` pullback and gauge unification architecture.
2. **BPS Self-Dual Higgs/Gauge Threshold & Symplectic Weyl Groups:**
   - E. B. Bogomol'nyi, *The stability of classical solutions*, Sov. J. Nucl. Phys. 24 (1976) 449–454; M. K. Prasad & C. M. Sommerfield, Phys. Rev. Lett. 35 (1975) 760–762 (critical `m_H = M_W` / `λ = g^2 / 8` BPS self-dual threshold).
   - J. E. Humphreys, *Reflection Groups and Coxeter Groups* (Cambridge Univ. Press, 1990) (`|W(C_g)| = 2^g g!`, degrees `2, 4, ..., 2g`).
3. **Bring's Curve (`g = 4`) & Type-I Seesaw / Leptogenesis Window:**
   - H. W. Braden & T. P. Northover, *Bring's Curve: its period matrix and the vector of Riemann constants*, SIGMA 8 (2012) 065.
   - S. Davidson & A. Ibarra, Phys. Lett. B 535 (2002) 25–32; D. Buttazzo et al., JHEP 12 (2013) 089.

---

## Dual-Engine `120 / 115 / 85`-dps Comparative Tables (at Canonical Proton-Anchored `q_0`)

Verified simultaneously in `120`-dps `python-flint` (`arb`) and `115`-dps `mpmath` (`maxRelDiff = 1.36021075616e-114`, `maxFlintRelRad = 7.84727060030e-118`, `10/10` exact SymPy zero-defect identities, `0` numerical quadrature calls, `0` raw JSON floats):

### Table A: `F4` Arbitrary Odd-Rank Higgs Pullback (`r_V ∈ {3, 5, 7}`)

| Rank `r_V` | Denominator `8 r_V^2` | Classical `(q = 1)` `λ_0` | Classical `m_H / v` | `[r_V]_{q_0} / (2 r_V)` | `λ(q_0; r_V)` |
| --- | --- | --- | --- | --- | --- |
| **`3` (SM)** | **`72`** | **`1/8`** (`0.125`) | **`1/2`** (`0.5`) | **`0.5072843681`** | **`0.1286687151`** |
| `5` (`SU(5)`) | `200` | `1/8` (`0.125`) | `1/2` (`0.5`) | `0.5220441275` | `0.1362650355` |
| `7` (`SU(7)_dark`) | `392` | `1/8` (`0.125`) | `1/2` (`0.5`) | `0.5446672883` | `0.1483312275` |

### Table B: `F2` Higher-Genus Modular Curve Seesaw Ladder (`k(g) = 2(2g - 1)`, `1/w^4 = 344.87×` per genus)

| Genus `g` | `k(g) = 2(2g - 1)` | `M_R(g) / M_Z = (q_0^2 - 1)^{-k(g)}` | `M_R(g)` (GeV, at `M_Z = 91.19`) | Status |
| --- | --- | --- | --- | --- |
| `1` | `2` | `1.85707 × 10^1` | `1.69 × 10^3` | Excluded (electroweak scale) |
| `2` | `6` | `6.40447 × 10^3` | `5.84 × 10^5` | Excluded (far below `M_DI`) |
| `3` | `10` | `2.20871 × 10^6` | `2.01 × 10^8` | Excluded (below `M_DI ~ 10^9 GeV`) |
| **`4` (Bring)** | **`14 = dim G_2`** | **`7.61717 × 10^8`** | **`6.95 × 10^{10}`** | **Unique genus in `10^{10.67} GeV` corridor!** |
| `5` | `18` | `2.62693 × 10^{11}` | `2.40 × 10^{13}` | `345×` too heavy (`m_ν` too small) |
| `6` | `22` | `9.05950 × 10^{13}` | `8.26 × 10^{15}` | `1.19 × 10^5×` above `g = 4` (GUT scale) |
