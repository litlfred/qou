# Generic QOU Pullback Wave 2 — Bare Electroweak Mixing `sin²θ_W^(0)(r_V)`, One-Loop Unification Triangle, Baryon Hyper-Stability, & Witten Global `SU(2)` Parity Lock

**Date:** 2026-12-30  
**Lean Verification File:** [GenericQOUGaugeUnificationWeinbergAndStabilityBridge.lean](file:///home/antigravity/worktrees/w10-generic-qou-weinberg-stability/folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUGaugeUnificationWeinbergAndStabilityBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [generic_qou_weinberg_unification_stability_probe.py](file:///home/antigravity/worktrees/w10-generic-qou-weinberg-stability/computations/standard_model/generic_qou_weinberg_unification_stability_probe.py)  
**Witness Artifact:** `computations/standard_model/generic-qou-weinberg-unification-stability.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary

Extending Wave 1 (`#21999`, Generic Coupled `(V, W, W^*)` Koszul Pullback & BSM Rank Architecture), this Wave-2 audit proves all four core Standard-Model gauge-unification, baryon-stability, and global-anomaly theorems once in pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` generality for arbitrary QOU rank triples `(r_V, r_W, r_D)`, and specializes simultaneously to SM `(3, 2, 7)` and BSM alternatives (`r_V ∈ {2, 3, 4, 5, 7}`):

1. **§1 Generic Bare Electroweak Mixing Angle `sin²θ_W^(0)(r_V)` from Trace Normalization:**
   - Explicitly assembles `Tr_gen(Y^2)` from anomaly-free chiral charges `(Y_Q = 1/(2 r_V), Y_u = (r_V + 1)/(2 r_V), Y_d = -(r_V - 1)/(2 r_V), Y_L = -1/2, Y_e = -1)` to prove `4 r_V^2 Tr(Y^2) = 2 r_V (r_V + 1)(r_V + 2)` and `4 r_V^2 Tr(T_3^2) = 2 r_V^2 (r_V + 1)`.
   - The common factor `2 r_V (r_V + 1)` cancels identically, yielding `k_Y(r_V) = (r_V + 2) / r_V` and `sin²θ_W^(0)(r_V) = r_V / (2 (r_V + 1))` — strictly increasing along `1/3 < 3/8 < 2/5 < 5/12 < 7/16 < 1/2` and locking `k_Y = 5/3, sin²θ_W^(0) = 3/8` uniquely at SM `r_V = 3`.
2. **§2 Generic One-Loop Gauge Beta-Function Unification Triangle & Generation Cancellation:**
   - Proves exact cleared `SU(r_V) × SU(r_W) × U(1)_Y` one-loop beta polynomials `6 b_V = 22 r_V - 4 r_W n_g`, `6 b_W = 22 r_W - 2 (r_V + 1) n_g - n_H`, and `6 (r_V + 2) b_1 = -(2 (r_V + 1)(r_V + 2) n_g + r_V n_H)` (recovering `b_3 = 7, b_2 = 19/6, b_1 = -41/10`).
   - Proves the exact cleared 3-coupling unification triangle `(b_1 - b_W)(α_W⁻¹ - α_V⁻¹) = (b_W - b_V)(α_1⁻¹ - α_W⁻¹)` and proves that at `r_W = 2`:
     - `b_W - b_1` is generation-independent for **every** color rank `r_V` (`6 (r_V + 2)(b_W - b_1) = 44 (r_V + 2) - 2 n_H`),
     - `b_V - b_W` (and therefore `B_unif`) is generation-independent **if and only if `r_V = 3`**, recovering `B_SM = 115 / 218` for all `n_g` (strictly below `B_MSSM = 5/7`).
3. **§3 Generic Baryon-Number Operator Dimension & Dark-QCD Exponential Hyper-Stability:**
   - Proves `2 dim(q^{r_V} ℓ) = 3 (r_V + 1)` (`d_op = 6` at SM `r_V = 3`, `9` at `SU(5)`, `12` at `SU(7)_dark`) and 4D decay-width suppression exponent `p_Γ(r_V) = 2 (d_op - 4) = 3 r_V - 5` (`4` at SM, `10` at `SU(5)`, `16` at `SU(7)_dark`).
   - Proves the exact rank-scaling law `Λ^{p_Γ(r_2)} = Λ^{3 (r_2 - r_1)} Λ^{p_Γ(r_1)}` — yielding a `Λ^{12}` hyper-stability suppression of `SU(7)_dark` baryon decay relative to SM proton decay (`≥ 10^{180}` at `Λ = 10^{15}`), explaining dark-matter longevity (`#21905`) from pure rank algebra.
4. **§4 Witten Global `SU(2)` Anomaly Parity Lock (`π_4(SU(2)) = ℤ_2`):**
   - Proves `Even (r_V + 1) ↔ Odd r_V` for a single minimal generation — locking Witten-free single generations to odd color ranks (`3, 5, 7, ...`), the exact same parity required for fermionic color-singlet baryons — while proving even ranks (`r_V = 2, 4`) are Witten-anomalous per single generation and force either even `n_g` (ruling out `n_g = 3` without exotics) or odd `n_exo ≥ 1`.

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **QOU Generic Pullback & Dark-Baryon Longevity Companions:**
   - PR `#21999` (`GenericQOUPullbackCoupledKoszulAndBSMRankBridge.lean`) — Wave-1 generic `(r_V, r_W)` coupled Koszul subtraction `2 r_V r_W`, Chebyshev `[r_V]_q` confinement window shrinkage, and anomaly-cancelled quark charges `Q_u = (r_V + 1)/(2 r_V), Q_d = -(r_V - 1)/(2 r_V)`.
   - PR `#21905` — Asymmetric dark-matter `SU(7)_dark` baryon longevity & cosmology benchmark.
   - `NonAbelianKoszulAsymptoticFreedomAndDarkBaryonBridge.lean` — 1-loop asymptotic freedom `6 b_0 = 22 r_V - 8 N_gen`.
2. **Electroweak Trace Normalization & One-Loop Gauge Unification:**
   - H. Georgi & S. L. Glashow, *Unity of All Elementary-Particle Forces*, Phys. Rev. Lett. 32 (1974) 438–441 (`k_Y = 5/3`, `sin²θ_W^(0) = 3/8`).
   - H. Georgi, H. R. Quinn, S. Weinberg, *Hierarchy of Interactions in Unified Gauge Theories*, Phys. Rev. Lett. 33 (1974) 451–454 (1-loop 3-coupling unification triangle).
   - U. Amaldi, W. de Boer, H. Fürstenau, *Comparison of grand unified theories with electroweak and strong coupling constants measured at LEP*, Phys. Lett. B 260 (1991) 447–455 (`B_SM = 115 / 218` vs `B_MSSM = 5 / 7`).
3. **Baryon-Number Operator Dimension & Proton / Dark-Baryon Stability:**
   - S. Weinberg, *Baryon- and Lepton-Nonconserving Processes*, Phys. Rev. Lett. 43 (1979) 1566–1570; F. Wilczek & A. Zee, Phys. Rev. Lett. 43 (1979) 1571–1573 (`d = 6` `qqqℓ` operators & `M_UV^{-4}` decay rate).
   - O. Antipin, M. Redi, A. Strumia, E. Vigiani, *Accidental Composite Dark Matter*, JHEP 07 (2015) 039 (higher-rank accidental baryon stability).
4. **Witten Global `SU(2)` Anomaly:**
   - E. Witten, *An `SU(2)` anomaly*, Phys. Lett. B 117 (1982) 324–328 (`π_4(SU(2)) = ℤ_2`, even Weyl doublet parity).

---

## Dual-Engine `120 / 115 / 85`-dps BSM Rank Ladder (`r_V ∈ {2, 3, 4, 5, 7}`)

Verified simultaneously in `120`-dps `python-flint` (`arb`) and `115`-dps `mpmath` (`maxRelDiff = 3.47681443857e-115`, `maxFlintRelRad < 1e-118`, `10/10` exact SymPy zero-defect identities, `0` numerical quadrature calls, `0` raw JSON floats):

| Benchmark | `r_V` | `(n_g, n_H)` | `k_Y(r_V)` | `sin²θ_W^(0)(r_V)` | `6 b_V` | `6 b_W` | `B_unif` | `d_op(r_V)` | `p_Γ = 3 r_V - 5` | Witten 1-Gen |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Minimal `SU(2)` | `2` | `(3, 1)` | `2` | `1/3` (`0.33333`) | `20` | `25` | `-20/174` | `9/2` | `1` | Anomalous (`3`) |
| **SM `SU(3)_c`** | **`3`** | **`(3, 1)`** | **`5/3`** | **`3/8` (`0.37500`)** | **`42`** | **`19`** | **`115/218` (`0.52752`)** | **`6`** | **`4` (`M_UV^{-4}`)** | **Free (`4`)** |
| Pati–Salam `SU(4)` | `4` | `(3, 1)` | `3/2` | `2/5` (`0.40000`) | `64` | `13` | `306/262` | `15/2` | `7` | Anomalous (`5`) |
| Georgi–Glashow `SU(5)` | `5` | `(3, 1)` | `7/5` | `5/12` (`0.41667`) | `86` | `7` | `553/306` | `9` | `10` (`M_UV^{-10}`) | **Free (`6`)** |
| `SU(7)_dark` (charged) | `7` | `(3, 1)` | `9/7` | `7/16` (`0.43750`) | `130` | `-5` | `1215/394` | `12` | **`16` (`M_UV^{-16}`)** | **Free (`8`)** |
| `SU(7)_dark` (pure YM) | `7` | `(0, 0)` | `9/7` | `7/16` (`0.43750`) | `154` | `44` | `990/396` | `12` | **`16` (`M_UV^{-16}`)** | **Free (`8`)** |
