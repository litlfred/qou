# Generic-Genus `g` Pullback of `F36` Fine-Structure Torus-Knot Coupling (`1/α_tree(g; q)`), `F3` Markov Neutrino Ratio, & Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock

**Date:** 2026-12-30  
**Lean Verification File:** [GenericGenusF36FineStructureAndSimultaneousBringLockBridge.lean](file:///home/antigravity/worktrees/w10-generic-genus-f36-bring/folio/quantum-observable-universe/lean/QOU/StandardModel/GenericGenusF36FineStructureAndSimultaneousBringLockBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [generic_genus_f36_bring_lock_probe.py](file:///home/antigravity/worktrees/w10-generic-genus-f36-bring/computations/standard_model/generic_genus_f36_bring_lock_probe.py)  
**Witness Artifact:** `computations/standard_model/generic-genus-f36-bring-lock.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary

Complementing PR `#22014` (`r_V = 3` uniqueness lock for `B_unif`) and PR `#22066` (`g = 4` Bring lock for `F2`), this audit pulls back `F36`'s electromagnetic torus-knot coupling `1/α_tree(g; q) = q [2g + 1]_q [2g + 2]_q` to arbitrary curve genus `g ≥ 1` in pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0` (division-free, ring-only, zero global instances, `fake_retirements = 0`) and proves the **Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock**:

1. **§1 Genus-`g` Torus-Knot Electromagnetic Coupling `1/α_tree(g; q) = q [2g + 1]_q [2g + 2]_q`:**
   - `f36_alpha_inv_classical_limit_and_genus_monotonicity`: Proves the exact classical limit `(2g + 1)(2g + 2)` (`12, 30, 56, 90, 132, 182` for `g = 1..6`, specifically `90 = 9 × 10` at Bring `g = 4`) and strict genus monotonicity for all `q > 1`.
   - `f36_genus_corridor_uniqueness_g4`: Using exact division-free integer-scaled Chebyshev recurrences `chebUScaled n M (M * x) = M^{n - 1} * chebU n x` (with `M_lo = 110, X_lo = 221` and `M_hi = 77, X_hi = 155`), proves over **EVERY** ordered commutative ring with `q * qi = 1` and `110 ≤ 100 * q ≤ 112` (enclosing canonical `q_0 = 1.10995...`):
     - `αInvTree 3 q qi < 100` (`75.72` at `q_0`),
     - `100 < αInvTree 4 q qi < 180` (`136.82` at `q_0`),
     - `180 < αInvTree 5 q qi` (`231.14` at `q_0`),
     - **`100 ≤ αInvTree g q qi ≤ 180 ↔ g = 4`** UNIQUELY!
2. **§2 `F3` Markov Neutrino Ratio & Simultaneous `g = 4` Bring-Surface Fourfold Uniqueness Lock:**
   - `f3_markov_neutrino_ratio_cleared_identities`: Proves `[2]_q^2 R_ν = 16 h^2 = 16 ([3]_q - 3)` and `(q^2 + 1)^2 R_ν = 16 (q^2 - 1)^2` (at `q_0`, `R_ν = 0.172935...`, matching `m_2 / m_3 = √(Δm_{21}^2 / Δm_{31}^2)` whose square is `0.029907`).
   - `simultaneous_bring_g4_fourfold_uniqueness_lock`: Proves simultaneously over any ordered commutative ring (`110 ≤ 100 * q ≤ 112`) that ALL FOUR independent QOU genus locks select **`g = 4`** uniquely:
     1. `N12`: electroweak torus-link triplet `1 + 2 + 3 = 2 g - 2 ↔ g = 4`,
     2. `F1`: Higgs VEV symplectic Weyl-group order `|W(C_g)| = 2^g g! = 384 ↔ g = 4`,
     3. `F2`: seesaw index `2 (2 g - 1) = 14 = dim G_2 ↔ g = 4`,
     4. `F36`: electromagnetic torus-knot pair `100 ≤ 1/α_tree(g; q) ≤ 180 ↔ g = 4`.
3. **§3 Honest `F36` Continuum Boundary (`fake_retirements = 0`):**
   - `f36_carrier_normalization_obstruction_int_witness`: Proves that rescaling `1/α_tree` by `κ = 2` shifts the corridor into `g = 3` (`2 * 56 = 112 ∈ [100, 180]`), explicitly quarantining the physical identification of the electromagnetic carrier pair with `(T(2, 2g + 1), T(2, 2g + 2))` (`F36` stays Open).

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **Upstream QOU Generic Pullback & Bring-Surface Bridges:**
   - PR `#22014` (`GenericQOUGaugeUnificationWeinbergAndStabilityBridge.lean`) — `r_V = 3` generation-cancellation lock for `B_unif`.
   - PR `#22066` (`F1F2F4DeepObstructionKoszulScreeningBPSAndGenusBridge.lean`) — `F1` symplectic Weyl order `|W(C_g)| = 2^g g!` and `F2` `2(2g - 1) = 14 ↔ g = 4` seesaw ladder.
   - `F36TwoCopyWoronowiczHaarSelection.lean` & `AlphaF36HaarObstructionAndScreeningSignBridge.lean` — two-copy Woronowicz Haar state selection and `F36` screening sign.
2. **Bring's Curve (`g = 4`), Torus Knots, & Atomic-Chemistry `1/α` Window:**
   - H. W. Braden & T. P. Northover, *Bring's Curve: its period matrix and the vector of Riemann constants*, SIGMA 8 (2012) 065.
   - C. Frohman & R. Gelca, *Skein modules and the noncommutative torus*, Trans. Amer. Math. Soc. 352 (2000) 4877–4888.
   - J. D. Barrow & F. J. Tipler, *The Anthropic Cosmological Principle* (Oxford Univ. Press, 1986) (atomic-chemistry & stellar-nucleosynthesis fine-structure window around `1/α ≈ 137`).
   - E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. 93 (2021) 025010 (`1/α = 137.035999177`).

---

## Dual-Engine `120 / 115 / 85`-dps Genus Ladder (`g = 1..6`, at Canonical Proton-Anchored `q_0`)

Verified simultaneously in `120`-dps `python-flint` (`arb`) and `115`-dps `mpmath` (`maxRelDiff = 4.74855922322e-115`, `maxFlintRelRad = 4.14098611429e-117`, `10/10` exact SymPy zero-defect identities, `0` numerical quadrature calls, `0` raw JSON floats):

| Genus `g` | Torus-Knot Pair | Classical `(2g+1)(2g+2)` | `1/α_tree(g; q_0)` | In `[100, 180]`? | `N12` (`2g - 2`) | `F1` (`\|W(C_g)\|`) | `F2` (`2(2g-1)`) | Fourfold Lock |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `1` | `([3]_q, [4]_q)` | `12` | `13.88435121` | No | `0` | `2` | `2` | No |
| `2` | `([5]_q, [6]_q)` | `30` | `37.01626608` | No | `2` | `8` | `6` | No |
| `3` | `([7]_q, [8]_q)` | `56` | `75.71601757` | No | `4` | `48` | `10` | No |
| **`4` (Bring)** | **`([9]_q, [10]_q)`** | **`90`** | **`136.82320885`** | **Yes (Unique!)** | **`6`** | **`384`** | **`14 = dim G_2`** | **YES (4 / 4!)** |
| `5` | `([11]_q, [12]_q)` | `132` | `231.13762345` | No | `8` | `3840` | `18` | No |
| `6` | `([13]_q, [14]_q)` | `182` | `375.32792574` | No | `10` | `46080` | `22` | No |
