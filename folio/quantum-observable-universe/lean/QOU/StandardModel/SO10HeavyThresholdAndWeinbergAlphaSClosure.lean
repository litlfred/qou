/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# `SO(10) → G_LR → G_SM` Weinberg–Hall Heavy-Threshold Sensitivity Matrix, Selection Rule & Proton-Decay Ordering

Purely algebraic, division-free, radical-free Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms,
`0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 Classical`, `0 ℝ`, `0` measured
literals) formalization for simultaneous `(sin² θ_W(M_Z), α_s(M_Z))` closure at honest
`α_MSbar⁻¹(M_Z)` with Super-Kamiokande proton-stability compliance:

1. **§1. Exact Weinberg–Hall Route-B Heavy-Threshold Sensitivity Matrix:**
   - Proves over `[CommRing R]` that under `D`-parity (`5 du1 = 2 duBL + 3 du2`) at fixed
     `u_EM(M_Z)`, any heavy-threshold shift `(duBL, du2, du3)` satisfies:
       `8 (u2 - u20) = 2 (du2 - duBL)`   and   `8 (u3 - u30) = 2 (4 du3 - duBL - 3 du2)`.
   - Proves over `[IsStrictOrderedRing R]` the exact equivalence for simultaneous upward shift in
     `sin² θ_W(M_Z)` (`u20 < u2`) and downward shift in `α_s(M_Z)` (`u30 < u3`):
       `(u20 < u2 ∧ u30 < u3) ↔ (duBL < du2 ∧ duBL + 3 du2 < 4 du3)`,
     together with the `96π`-cleared Weinberg–Hall `λ_i` form (`λ_BL > λ_2 ∧ λ_BL + 3 λ_2 > 4 λ_3`).

2. **§2. Exact `SO(10)` Completeness & Selection Rule (`10`, `45`, `54`, `126`, `V_SO10`):**
   - Proves exact degeneracy cancellation (`∑ whA = 0 ∧ ∑ whB = 0`) for complete `10`, `45`, and `54`
     multiplets (all Dynkin indices `2×`-cleared to integers).
   - **Selection Rule (Obstruction for `10`, `45`, `54`, `V_SO10`):** proves over
     `[IsStrictOrderedRing R]` that every individual `G_LR` submultiplet of `10`, `45`, `54`, and
     heavy `SO(10)` gauge bosons `V_SO10` satisfies `whA * whB ≤ 0` — no single submultiplet
     splitting in `10`/`45`/`54`/`V_SO10` pushes both `sin² θ_W` up and `α_s` down simultaneously.
   - **Orthogonal Basis (`45` / `V_SO10`):** `(3,1,1,+4/3)` carries `(whA, whB) = (8, 0)` (pure
     `sin² θ_W`), while `(8,1,1,0)_R` carries `(0, -24)` (pure `α_s`).
   - **`126_H` Simultaneous Channels:** proves that three submultiplets of `126_H` satisfy
     `0 < whA * whB`: `Δ_L + Δ_R` `(28, 60)`, `(8,2,2,0)_C` `(-32, -96)`, and
     `(6,3,1,-2/3) + (6̄,1,3,+2/3)_C` `(-24, -72)` (`2×`-cleared).

3. **§3. Universal Zero-Parameter Finite `MSbar` Gauge-Boson Threshold Theorem (`SO(10)/G_LR + W_R^±`):**
   - Even at exact mass degeneracy (`M_V = μ`, zero mass-splitting parameters), combining the
     `SO(10)/G_LR` finite gauge Dynkin sums `(S_BL, S_2, S_3) = (4, 3, 5/2)` with the `W_R^±`
     finite `G_LR/G_SM` constant (`S_{2R} = 2`, equivalent to `ΔS_BL_eff = 3`) yields
       `12 π (u2 - u20) = 1`   and   `8 π (u3 - u30) = 1`,
     strictly pushing `sin² θ_W(M_Z)` UP and `α_s(M_Z)` DOWN simultaneously (`0 < u2 - u20` and
     `0 < u3 - u30`).

4. **§4. Quartic Proton-Lifetime Monotonicity (`τ_p ∝ u_U² M_U⁴`).**

5. **§5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness.**

No measured value enters any statement or proof.
-/

namespace QOU.StandardModel.SO10HeavyThresholdAndWeinbergAlphaSClosure

/-! ## §1. Exact Weinberg–Hall Route-B Heavy-Threshold Sensitivity Matrix -/

section WeinbergHallSensitivity

variable {R : Type*} [CommRing R]

/-- **Exact Weinberg–Hall Route-B heavy-threshold shift identities (`[CommRing R]`):**
At fixed `uEM` and fixed RG running intervals `(d1, d2, d3)`, adding a `D`-parity heavy-threshold
shift `(duBL, du2, du3)` (`5 du1 = 2 duBL + 3 du2`) satisfies:
1. `8 (u2 - u20) = 2 (du2 - duBL)`,
2. `8 (u3 - u30) = 2 (4 du3 - duBL - 3 du2)`. -/
theorem weinberg_hall_route_b_threshold_shifts
    (uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 : R)
    (hD : 5 * du1 = 2 * duBL + 3 * du2)
    (hEM0 : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2)
    (hEM1 : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2))
    (h20 : u20 = uU0 + d2) (h21 : u2 = uU + d2 + du2)
    (h30 : u30 = uU0 + d3) (h31 : u3 = uU + d3 + du3) :
    8 * (u2 - u20) = 2 * (du2 - duBL) ∧
    8 * (u3 - u30) = 2 * (4 * du3 - duBL - 3 * du2) := by
  refine ⟨?_, ?_⟩
  · linear_combination 8 * (h21 - h20) + (hEM0 - hEM1) - hD
  · linear_combination 8 * (h31 - h30) + (hEM0 - hEM1) - hD

/-- `96π`-cleared Weinberg–Hall threshold identities in terms of `λ_i` (`12 π du_i = -λ_i`):
`96 π (u2 - u20) = 2 (λ_BL - λ_2)` and `96 π (u3 - u30) = 2 (λ_BL + 3 λ_2 - 4 λ_3)`. -/
theorem weinberg_hall_in_lambda_variables
    (piVal uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 lamBL lam2 lam3 : R)
    (hD : 5 * du1 = 2 * duBL + 3 * du2)
    (hEM0 : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2)
    (hEM1 : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2))
    (h20 : u20 = uU0 + d2) (h21 : u2 = uU + d2 + du2)
    (h30 : u30 = uU0 + d3) (h31 : u3 = uU + d3 + du3)
    (hL_BL : 12 * piVal * duBL = -lamBL)
    (hL_2 : 12 * piVal * du2 = -lam2)
    (hL_3 : 12 * piVal * du3 = -lam3) :
    96 * piVal * (u2 - u20) = 2 * (lamBL - lam2) ∧
    96 * piVal * (u3 - u30) = 2 * (lamBL + 3 * lam2 - 4 * lam3) := by
  obtain ⟨h2, h3⟩ := weinberg_hall_route_b_threshold_shifts
    uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 hD hEM0 hEM1 h20 h21 h30 h31
  refine ⟨?_, ?_⟩
  · linear_combination 12 * piVal * h2 + 2 * (hL_2 - hL_BL)
  · linear_combination 12 * piVal * h3 + 2 * (4 * hL_3 - hL_BL - 3 * hL_2)

/-- **Simultaneous `(sin² θ_W UP, α_s DOWN)` sign equivalence over `[IsStrictOrderedRing R]`:**
`u20 < u2 ∧ u30 < u3 ↔ duBL < du2 ∧ duBL + 3 du2 < 4 du3`. -/
theorem weinberg_hall_simultaneous_closure_iff {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S]
    (uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 : S)
    (hD : 5 * du1 = 2 * duBL + 3 * du2)
    (hEM0 : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2)
    (hEM1 : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2))
    (h20 : u20 = uU0 + d2) (h21 : u2 = uU + d2 + du2)
    (h30 : u30 = uU0 + d3) (h31 : u3 = uU + d3 + du3) :
    (u20 < u2 ∧ u30 < u3) ↔ (duBL < du2 ∧ duBL + 3 * du2 < 4 * du3) := by
  obtain ⟨h2, h3⟩ := weinberg_hall_route_b_threshold_shifts
    uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 hD hEM0 hEM1 h20 h21 h30 h31
  constructor <;> intro ⟨ha, hb⟩ <;> exact ⟨by linarith, by linarith⟩

end WeinbergHallSensitivity

/-! ## §2. Exact `SO(10)` Completeness & Selection Rule (`10`, `45`, `54`, `126`, `V_SO10`) -/

section SO10SelectionRule

variable {R : Type*} [CommRing R]

/-- `2×`-cleared Weinberg–Hall `sin² θ_W` sensitivity coefficient `A₂ = w (2 S_BL - 2 S_2)`. -/
def whA2 (w sBL2 s2_2 : R) : R := w * (sBL2 - s2_2)

/-- `2×`-cleared Weinberg–Hall `α_s⁻¹` sensitivity coefficient `B₂ = w (2 S_BL + 6 S_2 - 8 S_3)`. -/
def whB2 (w sBL2 s2_2 s3_2 : R) : R := w * (sBL2 + 3 * s2_2 - 4 * s3_2)

/-- **Exact `SO(10)` completeness cancellation (`10`, `45`, `54`):**
When all `G_LR` submultiplets of `10_H`, `45_H`, or `54_H` are degenerate, both total Weinberg–Hall
sensitivity sums vanish identically (`∑ A₂ = 0 ∧ ∑ B₂ = 0`). -/
theorem so10_completeness_zero_shift_10_45_54 :
    -- 10_H (complex): (3,1,1,-2/3) + (3b,1,1,+2/3) [2S=(2,0,2), w=2] + (1,2,2,0)_C [2S=(0,2,0), w=2]
    (whA2 (2 : R) 2 0 + whA2 2 0 2 = 0 ∧
     whB2 (2 : R) 2 0 2 + whB2 2 0 2 0 = 0) ∧
    -- 45_H (real): (8,1,1)_R [w=1, 2S=(0,0,6)], (1,3,1)+(1,1,3)_R [w=1, 2S=(0,4,0)],
    --              (3,1,1,+4/3)_C [w=2, 2S=(4,0,1)], (3,2,2,-2/3)_C [w=2, 2S=(4,6,4)]
    (whA2 (1 : R) 0 0 + whA2 1 0 4 + whA2 2 4 0 + whA2 2 4 6 = 0 ∧
     whB2 (1 : R) 0 0 6 + whB2 1 0 4 0 + whB2 2 4 0 1 + whB2 2 4 6 4 = 0) ∧
    -- 54_H (real): (6,1,1,+4/3)_C [w=2, 2S=(8,0,5)], (8,1,1)_R [w=1, 2S=(0,0,6)],
    --              (1,3,3)_R [w=1, 2S=(0,12,0)], (3,2,2,-2/3)_C [w=2, 2S=(4,6,4)]
    (whA2 (2 : R) 8 0 + whA2 1 0 0 + whA2 1 0 12 + whA2 2 4 6 = 0 ∧
     whB2 (2 : R) 8 0 5 + whB2 1 0 0 6 + whB2 1 0 12 0 + whB2 2 4 6 4 = 0) := by
  unfold whA2 whB2
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩

/-- **Orthogonal diagonal basis in `45_H` and `V_SO10`:**
The `(3,1,1,+4/3)` leptoquark moves ONLY `sin² θ_W` (`whB2 = 0`), while the `(8,1,1,0)_R` color
octet moves ONLY `α_s` (`whA2 = 0`). -/
theorem so10_45_orthogonal_basis_channels :
    (whA2 (2 : R) 4 0 = 8 ∧ whB2 (2 : R) 4 0 1 = 0) ∧
    (whA2 (1 : R) 0 0 = 0 ∧ whB2 (1 : R) 0 0 6 = -24) ∧
    (whA2 (-21 : R) 4 0 = -84 ∧ whB2 (-21 : R) 4 0 1 = 0) := by
  unfold whA2 whB2
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩⟩

/-- **Selection Rule (Single-Multiplet Obstruction for `10`, `45`, `54`, and `V_SO10`):**
Over any `[IsStrictOrderedRing S]`, EVERY individual `G_LR` submultiplet of `10`, `45`, `54`, and
heavy `SO(10)` gauge bosons `V_SO10` satisfies `whA2 * whB2 ≤ 0`. Thus NO single submultiplet
splitting inside `10`, `45`, `54`, or `V_SO10` can simultaneously push `sin² θ_W` up and `α_s`
down. -/
theorem so10_10_45_54_single_multiplet_obstruction {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] :
    -- 10_H
    whA2 (2 : S) 2 0 * whB2 2 2 0 2 ≤ 0 ∧
    whA2 (2 : S) 0 2 * whB2 2 0 2 0 ≤ 0 ∧
    -- 45_H
    whA2 (1 : S) 0 0 * whB2 1 0 0 6 ≤ 0 ∧
    whA2 (1 : S) 0 4 * whB2 1 0 4 0 ≤ 0 ∧
    whA2 (2 : S) 4 0 * whB2 2 4 0 1 ≤ 0 ∧
    whA2 (2 : S) 4 6 * whB2 2 4 6 4 ≤ 0 ∧
    -- 54_H
    whA2 (2 : S) 8 0 * whB2 2 8 0 5 ≤ 0 ∧
    whA2 (1 : S) 0 12 * whB2 1 0 12 0 ≤ 0 ∧
    -- V_SO10
    whA2 (-21 : S) 4 6 * whB2 (-21) 4 6 4 ≤ 0 ∧
    whA2 (-21 : S) 4 0 * whB2 (-21) 4 0 1 ≤ 0 := by
  unfold whA2 whB2
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
          by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **`126_H` Simultaneous Closure Channels:**
Over any `[IsStrictOrderedRing S]`, three `G_LR` submultiplets of `126_H` satisfy `0 < whA2 * whB2`:
1. `Δ_L(1,3,1,2) + Δ_R(1,1,3,2)_C`: `(28, 60)` (`M_Δ > M_{W_R}` moves BOTH `sin² θ_W` up & `α_s` down);
2. `(8,2,2,0)_C`: `(-32, -96)` (`M < M_U` moves BOTH);
3. `(6,3,1,-2/3) + (6̄,1,3,+2/3)_C`: `(-24, -72)` (`M < M_U` moves BOTH). -/
theorem so10_126_simultaneous_closure_channels {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] :
    (whA2 (2 : S) 18 4 = 28 ∧ whB2 (2 : S) 18 4 0 = 60 ∧ 0 < whA2 (2 : S) 18 4 * whB2 2 18 4 0) ∧
    (whA2 (2 : S) 0 16 = -32 ∧ whB2 (2 : S) 0 16 24 = -96 ∧ 0 < whA2 (2 : S) 0 16 * whB2 2 0 16 24) ∧
    (whA2 (2 : S) 12 24 = -24 ∧ whB2 (2 : S) 12 24 30 = -72 ∧ 0 < whA2 (2 : S) 12 24 * whB2 2 12 24 30) := by
  unfold whA2 whB2
  refine ⟨⟨by ring, by ring, by norm_num⟩, ⟨by ring, by ring, by norm_num⟩,
          ⟨by ring, by ring, by norm_num⟩⟩

end SO10SelectionRule

/-! ## §3. Universal Zero-Parameter Finite `MSbar` Gauge-Boson Threshold Theorem -/

section UniversalFiniteGaugeThreshold

/-- **Universal zero-parameter finite `MSbar` gauge-boson threshold (`SO(10)/G_LR + W_R^±`):**
At exact mass degeneracy (`M_V = μ`, zero mass-splitting parameters), the `SO(10)/G_LR` finite
vector Dynkin sum `(S_BL, S_2, S_3) = (4, 3, 5/2)` plus the `W_R^±` finite constant (`S_{2R} = 2`,
effective `ΔS_BL = 3`) satisfies `24 π duBL = -14`, `24 π du2 = -6`, `24 π du3 = -5`, forcing:
`96 π (u2 - u20) = 8` (`12 π δu_2 = 1`) and `96 π (u3 - u30) = 12` (`8 π δu_3 = 1`). -/
theorem universal_finite_msbar_gauge_threshold_identity {R : Type*} [CommRing R]
    (piVal uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 : R)
    (hD : 5 * du1 = 2 * duBL + 3 * du2)
    (hEM0 : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2)
    (hEM1 : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2))
    (h20 : u20 = uU0 + d2) (h21 : u2 = uU + d2 + du2)
    (h30 : u30 = uU0 + d3) (h31 : u3 = uU + d3 + du3)
    (hF_BL : 24 * piVal * duBL = -14)
    (hF_2 : 24 * piVal * du2 = -6)
    (hF_3 : 24 * piVal * du3 = -5) :
    96 * piVal * (u2 - u20) = 8 ∧ 96 * piVal * (u3 - u30) = 12 := by
  obtain ⟨h2, h3⟩ := weinberg_hall_route_b_threshold_shifts
    uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 hD hEM0 hEM1 h20 h21 h30 h31
  refine ⟨?_, ?_⟩
  · linear_combination 12 * piVal * h2 + hF_2 - hF_BL
  · linear_combination 12 * piVal * h3 + 4 * hF_3 - hF_BL - 3 * hF_2

/-- Over any `[IsStrictOrderedRing S]` with `0 < piVal`, the universal zero-parameter finite
`MSbar` gauge-boson threshold strictly raises `sin² θ_W(M_Z)` (`u20 < u2`, `12 π (u2 - u20) = 1`)
AND strictly lowers `α_s(M_Z)` (`u30 < u3`, `8 π (u3 - u30) = 1`) simultaneously. -/
theorem universal_finite_msbar_gauge_threshold_pos {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S]
    (piVal uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 : S)
    (hpi : 0 < piVal)
    (hD : 5 * du1 = 2 * duBL + 3 * du2)
    (hEM0 : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2)
    (hEM1 : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2))
    (h20 : u20 = uU0 + d2) (h21 : u2 = uU + d2 + du2)
    (h30 : u30 = uU0 + d3) (h31 : u3 = uU + d3 + du3)
    (hF_BL : 24 * piVal * duBL = -14)
    (hF_2 : 24 * piVal * du2 = -6)
    (hF_3 : 24 * piVal * du3 = -5) :
    u20 < u2 ∧ u30 < u3 ∧ 12 * piVal * (u2 - u20) = 1 ∧ 8 * piVal * (u3 - u30) = 1 := by
  obtain ⟨h2, h3⟩ := universal_finite_msbar_gauge_threshold_identity
    piVal uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3
    hD hEM0 hEM1 h20 h21 h30 h31 hF_BL hF_2 hF_3
  have h12 : 12 * piVal * (u2 - u20) = 1 := by linarith
  have h8 : 8 * piVal * (u3 - u30) = 1 := by linarith
  have h2pos : 0 < u2 - u20 := pos_of_mul_pos_right (by linarith : 0 < 12 * piVal * (u2 - u20))
    (by linarith : 0 ≤ 12 * piVal)
  have h3pos : 0 < u3 - u30 := pos_of_mul_pos_right (by linarith : 0 < 8 * piVal * (u3 - u30))
    (by linarith : 0 ≤ 8 * piVal)
  exact ⟨by linarith, by linarith, h12, h8⟩

end UniversalFiniteGaugeThreshold

/-! ## §4. Quartic Proton-Lifetime Monotonicity (`τ_p ∝ u_U² M_U⁴`) -/

section ProtonLifetimeOrdering

/-- **Quartic proton-lifetime ordering over `[IsStrictOrderedRing S]`:**
If `τ * refU² * refMU⁴ = refTau * uU² * MU⁴` with `0 < refTau`, `0 < uU ≤ refU`, and
`0 < MU < refMU`, then `τ < refTau` (explaining why lowering `M_U` by `2×` cuts `τ_p` by `16×`). -/
theorem proton_lifetime_strictly_shorter_below_scale {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (tau refTau uU refU MU refMU : S)
    (hrefTau : 0 < refTau)
    (hu_pos : 0 < uU) (hu_le : uU ≤ refU)
    (hM_pos : 0 < MU) (hM_lt : MU < refMU)
    (hscale : tau * refU ^ 2 * refMU ^ 4 = refTau * uU ^ 2 * MU ^ 4) :
    tau < refTau := by
  have hrefU_pos : 0 < refU := lt_of_lt_of_le hu_pos hu_le
  have hrefM_pos : 0 < refMU := lt_trans hM_pos hM_lt
  have hu2 : uU ^ 2 ≤ refU ^ 2 := by
    have : 0 ≤ (refU - uU) * (refU + uU) := mul_nonneg (sub_nonneg.mpr hu_le) (by linarith)
    linarith [show refU ^ 2 - uU ^ 2 = (refU - uU) * (refU + uU) by ring]
  have hM2 : MU ^ 2 < refMU ^ 2 := by
    have : 0 < (refMU - MU) * (refMU + MU) := mul_pos (sub_pos.mpr hM_lt) (by linarith)
    linarith [show refMU ^ 2 - MU ^ 2 = (refMU - MU) * (refMU + MU) by ring]
  have hM4 : MU ^ 4 < refMU ^ 4 := by
    have hM2_pos : 0 < MU ^ 2 := pow_pos hM_pos 2
    have : 0 < (refMU ^ 2 - MU ^ 2) * (refMU ^ 2 + MU ^ 2) :=
      mul_pos (sub_pos.mpr hM2) (by linarith)
    linarith [show refMU ^ 4 - MU ^ 4 = (refMU ^ 2 - MU ^ 2) * (refMU ^ 2 + MU ^ 2) by ring]
  have hM4_pos : 0 < MU ^ 4 := pow_pos hM_pos 4
  have hprod1 : uU ^ 2 * MU ^ 4 ≤ refU ^ 2 * MU ^ 4 := mul_le_mul_of_nonneg_right hu2 (le_of_lt hM4_pos)
  have hrefU2_pos : 0 < refU ^ 2 := pow_pos hrefU_pos 2
  have hprod2 : refU ^ 2 * MU ^ 4 < refU ^ 2 * refMU ^ 4 := mul_lt_mul_of_pos_left hM4 hrefU2_pos
  have hprod : uU ^ 2 * MU ^ 4 < refU ^ 2 * refMU ^ 4 := lt_of_le_of_lt hprod1 hprod2
  have hnum : refTau * (uU ^ 2 * MU ^ 4) < refTau * (refU ^ 2 * refMU ^ 4) :=
    mul_lt_mul_of_pos_left hprod hrefTau
  have hden_pos : 0 < refU ^ 2 * refMU ^ 4 := mul_pos hrefU2_pos (pow_pos hrefM_pos 4)
  have hrew : tau * (refU ^ 2 * refMU ^ 4) < refTau * (refU ^ 2 * refMU ^ 4) := by
    have hs : tau * (refU ^ 2 * refMU ^ 4) = refTau * (uU ^ 2 * MU ^ 4) := by
      linear_combination hscale
    linarith
  have hdiff : 0 < (refTau - tau) * (refU ^ 2 * refMU ^ 4) := by linarith
  have hpos : 0 < refTau - tau := pos_of_mul_pos_left hdiff (le_of_lt hden_pos)
  linarith

end ProtonLifetimeOrdering

/-! ## §5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness -/

section ConditionalClass

/-- **Conditional physical-bridge class (`0` global instances):**
Packages the `D`-parity Weinberg–Hall Route-B heavy-threshold shift together with the quartic
proton-lifetime scaling relation. Strictly `0` global instances are declared. -/
class SO10HeavyThresholdBridgeClass (R : Type*) [CommRing R]
    (uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 tau refTau refU MU refMU : R) : Prop where
  d_parity_shift : 5 * du1 = 2 * duBL + 3 * du2
  em_bare : 3 * uEM = 8 * uU0 + 5 * d1 + 3 * d2
  em_thresh : 3 * uEM = 8 * uU + 5 * (d1 + du1) + 3 * (d2 + du2)
  u2_bare : u20 = uU0 + d2
  u2_thresh : u2 = uU + d2 + du2
  u3_bare : u30 = uU0 + d3
  u3_thresh : u3 = uU + d3 + du3
  tau_quartic : tau * refU ^ 2 * refMU ^ 4 = refTau * uU ^ 2 * MU ^ 4

/-- Consequences of any `SO10HeavyThresholdBridgeClass` instance. -/
theorem so10HeavyThresholdBridge_consequences {R : Type*} [CommRing R]
    (uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 tau refTau refU MU refMU : R)
    [h : SO10HeavyThresholdBridgeClass R
      uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 tau refTau refU MU refMU] :
    8 * (u2 - u20) = 2 * (du2 - duBL) ∧
    8 * (u3 - u30) = 2 * (4 * du3 - duBL - 3 * du2) ∧
    tau * refU ^ 2 * refMU ^ 4 = refTau * uU ^ 2 * MU ^ 4 := by
  obtain ⟨h2, h3⟩ := weinberg_hall_route_b_threshold_shifts
    uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3
    h.d_parity_shift h.em_bare h.em_thresh h.u2_bare h.u2_thresh h.u3_bare h.u3_thresh
  exact ⟨h2, h3, h.tau_quartic⟩

/-- **Constructive non-vacuity witness over `ℤ` for `SO10HeavyThresholdBridgeClass`.**
Takes `(duBL, du2, du3) = (-20, 0, 2)` (`5 du1 = -40 ⇒ du1 = -8`), `(d1, d2, d3) = (10, -10, -30)`,
`uU0 = 44`, `uU = 49`, `uEM = 124`, `(u20, u2) = (34, 39)`, `(u30, u3) = (14, 21)` (both `sin² θ_W`
up and `α_s` down!), with `refU = 49`, `uU = 49`, `refMU = 1`, `MU = 2`, `refTau = 1`, `tau = 16`. -/
theorem so10HeavyThresholdBridge_consistent :
    ∃ (uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 tau refTau refU MU refMU : ℤ),
      u20 < u2 ∧ u30 < u3 ∧ refTau < tau ∧
      SO10HeavyThresholdBridgeClass ℤ
        uEM d1 d2 d3 du1 duBL du2 du3 uU0 uU u20 u2 u30 u3 tau refTau refU MU refMU := by
  refine ⟨124, 10, -10, -30, -8, -20, 0, 2, 44, 49, 34, 39, 14, 21, 16, 1, 49, 2, 1,
          ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · exact
      { d_parity_shift := rfl
        em_bare := rfl
        em_thresh := rfl
        u2_bare := rfl
        u2_thresh := rfl
        u3_bare := rfl
        u3_thresh := rfl
        tau_quartic := rfl }

end ConditionalClass

end QOU.StandardModel.SO10HeavyThresholdAndWeinbergAlphaSClosure
