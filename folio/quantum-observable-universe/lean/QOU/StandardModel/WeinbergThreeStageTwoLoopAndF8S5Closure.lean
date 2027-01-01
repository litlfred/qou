/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.LeftRightOneCoupling
import QOU.StandardModel.TwoStageWeinbergThreeStageRG

set_option autoImplicit false

/-!
# Three-Stage Left–Right Two-Loop Re-Matching & `F8 ↔ F40` Strand-Weight Reduction

Purely algebraic, division-free, radical-free, Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms,
`0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 Classical`, `0 ℝ`, `0` measured
literals) formalization closing two coupled Weinberg-mixing questions:

1. **§1. Three-Coupling Weighted-Strand Sum Rule, `#21578`+`#21579` Obstruction, and `F8 ↔ F40`
   Reduction (`[CommRing R]` & `[IsStrictOrderedRing R]`):**
   - On `Fin 5 → R` (`5 = W ⊕ V` with colour block `{0,1,2}` and weak block `{3,4}`), the
     diagonal weighted-strand bilinear form `diagStrand wW wV := four wW 0 wV 0` satisfies all
     gauge symmetries of the left–right stage (`LeftRightOneCoupling.Gauge`: `S₃ × S₂` block
     permutations and left–right reflection `rho`), preserves both separate and joint 5D
     volume-form neutrality (`∑ i, Col2 i = 0`, `∑ i, TL2 i = 0`, `∑ i, Hyp6 i = 0`,
     `∑ i, Q6 i = 0`), and enforces exact gauge orthogonality (`Col2 ⊥ Hyp6`, `TL2 ⊥ Hyp6`,
     `TR2 ⊥ X3`), `D`-parity (`B TL2 TL2 = B TR2 TR2 = 2 wV`), and Pati–Salam colour–`B-L`
     unification (`2 B X3 X3 = 3 B Col2 Col2 = 6 wW`).
   - For **every** `(wW, wV)` — even when `wW ≠ wV`, including the categorical quantum-trace
     weights `(wW, wV) = ([3]_q / 3, [2]_q / 2)` — the three SM gauge kinetic norms satisfy the
     exact linear UV sum rule
       `B Hyp6 Hyp6 = 6 * B Col2 Col2 + 9 * B TL2 TL2`  (`5 u₁ = 2 u₃ + 3 u₂`),
     while the Weinberg defect is
       `8 * (9 * B TL2 TL2) - 3 * B Q6 Q6 = 36 * (wV - wW)`.
   - **Obstruction (`#21578` + `#21579`):** Because `wW, wV ∈ R` are completely arbitrary, the
     three SM axioms (`S0`–`S2`, `#21578`) together with separate and joint quantum volume forms
     (`Λ³ W ≅ 1`, `Λ² V ≅ 1`, `Λ⁵(W ⊕ V) ≅ 1`, `#21579`) and `SU(3) × SU(2)_L × SU(2)_R`
     gauge symmetry leave `wW / wV` and `sin² θ_W(M_U)` unconstrained.
   - **Reduction (`F8 ↔ F40`):** Conversely, for any `Gauge B` with `IsRegular (2 : R)`, adding
     a single `S₅` Bring–Weyl (`F40`) permutation `g` moving a colour index `c < 3` to a weak
     index `¬ g c < 3` forces `wW = wV`, `g₃ = g_{2L} = g_{2R} = g_{BL}`, `3 B Hyp6 Hyp6 =
     5 (9 B TL2 TL2)`, and `3 B Q6 Q6 = 8 (9 B TL2 TL2)` (`sin² θ_W = 3/8`). On the diagonal
     strand family `diagStrand wW wV`, full `S₅` invariance is **equivalent** to `wW = wV`.

2. **§2. Weighted-UV Three-Stage Left–Right Running & `M_{H₂}` Monotonicity (`[CommRing R]` &
   `[IsStrictOrderedRing R]`):**
   - Generalizes `TwoStageWeinbergThreeStageRG` to arbitrary UV strand weights `(wW, wV)`
     (`5 u₁(M_U) = (2 wW + 3 wV) u₀`, `u₂(M_U) = wV u₀`, `u₃(M_U) = wW u₀`), proving the exact
     `5×`-cleared three-stage GQW identity and coupling-triangle law:
       `sm1Triangle U1 U2 U3 = 1320 (wW - wV) u₀ - 5 ((13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV
         + 1320 (NH_mid - 1) t_mid + 1320 (NH_IR - 1) t_IR)`.
   - Proves the exact `M_{H₂}` sensitivity law: raising `M_{H₂}` by `Δt > 0` (at fixed
     `t_mid + t_IR`, `NH_mid = 2`, `NH_IR = 1`) shifts the cleared GQW combination by `-30 Δt < 0`
     (lowering `sin² θ_W(M_Z)`) and the minimal-SM triangle by `+1320 Δt > 0` (lowering `α_s(M_Z)`).

3. **§3. Exact `D`-Parity Machacek–Vaughn Two-Loop LR Beta Reduction & `#20190` Half-Counting
   Audit (`[CommRing R]` & `[IsStrictOrderedRing R]`):**
   - Proves the `24×`-cleared Machacek–Vaughn two-loop `SU(3)_c × SU(2)_L × SU(2)_R × U(1)_{B-L}`
     beta polynomials under `D`-parity (`u_{2L} = u_{2R}`), certifying the exact positive
     discrepancies against the legacy half-counted `U(1)_{B-L}` entries in `#20190`.

4. **§4. Exact Self-Consistent vs Unre-Matched Two-Loop Route-B Re-Matching Bias Theorem
   (`[CommRing R]` & `[IsStrictOrderedRing R]`):**
   - Proves the exact identity
       `(2 wW + 6 wV) * (u2_un * uEM - u2_sc * uEM_un) =
         ΔuEM * (3 * wV * uEM_un - (2 wW + 6 wV) * u2_un)`,
     showing rigorously that whenever `ΔuEM > 0` and `sin² θ_W(M_Z) < sin² θ_W^{UV}(wW, wV)`,
     omitting two-loop Route-B re-matching of `α_EM⁻¹(M_Z)` strictly biases `sin² θ_W(M_Z)` upward.

5. **§5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness.**

No measured value enters any statement or proof.
-/

namespace QOU.StandardModel.WeinbergThreeStageTwoLoopAndF8S5Closure

open Equiv Finset
open QOU.StandardModel.OneMoreSymmetry
open QOU.StandardModel.LeftRightOneCoupling
open QOU.StandardModel.TwoStageWeinbergThresholdRG
open QOU.StandardModel.TwoStageWeinbergThreeStageRG

/-! ## §1. Three-Coupling Weighted-Strand Sum Rule, `#21578`+`#21579` Obstruction & `F8 ↔ F40` -/

section StrandWeightF8F40

variable {R : Type*} [CommRing R]

/-- Cleared electric charge `6 Q = 6 (T_{3L} + Y) = 3 (2 T_{3L}) + 6 Y` on `Fin 5 → R`. -/
def Q6 : Fin 5 → R := ![-2, -2, -2, 6, 0]

/-- `6 Q = 3 (2 T_{3L}) + 6 Y` on the five fundamental strands. -/
theorem q6_eq_three_tl2_add_hyp6 :
    (Q6 : Fin 5 → R) = (3 : R) • TL2 + Hyp6 := by
  funext k
  fin_cases k <;> simp [Q6, TL2, Hyp6] <;> ring

/-- Separate (`Λ³ W ≅ 1`, `Λ² V ≅ 1`) and joint (`Λ⁵(W ⊕ V) ≅ 1`) volume-form neutrality:
all four SM Cartan generators `Col2, TL2, Hyp6, Q6` are traceless on `Fin 5`. -/
theorem volume_form_neutrality_vectors :
    (∑ i : Fin 5, (Col2 : Fin 5 → R) i = 0) ∧
    (∑ i : Fin 5, (TL2 : Fin 5 → R) i = 0) ∧
    (∑ i : Fin 5, (Hyp6 : Fin 5 → R) i = 0) ∧
    (∑ i : Fin 5, (Q6 : Fin 5 → R) i = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [Fin.sum_univ_five, Col2, TL2, Hyp6, Q6] <;> ring

/-- Diagonal weighted-strand kinetic bilinear form with colour weight `wW` on `{0, 1, 2}` and
weak weight `wV` on `{3, 4}` (the `r = t = 0` specialization of `LeftRightOneCoupling.four`). -/
def diagStrand (wW wV : R) (x y : Fin 5 → R) : R :=
  four wW 0 wV 0 x y

/-- Explicit closed form of `diagStrand wW wV`. -/
theorem diagStrand_explicit (wW wV : R) (x y : Fin 5 → R) :
    diagStrand wW wV x y =
      wW * (x 0 * y 0 + x 1 * y 1 + x 2 * y 2) + wV * (x 3 * y 3 + x 4 * y 4) := by
  simp only [diagStrand, four, Fin.sum_univ_five]
  simp
  ring

/-- `diagStrand wW wV` satisfies full left–right `Gauge` invariance (`S₃ × S₂` + `rho`),
enforces exact orthogonality among `Col2`, `TL2`, `Hyp6`, `TR2`, `X3`, preserves `D`-parity
(`B TL2 TL2 = B TR2 TR2`) and Pati–Salam `SU(4)_C` (`2 B X3 X3 = 3 B Col2 Col2`), and
computes all six cleared gauge norms explicitly in `(wW, wV)`. -/
theorem diagStrand_gauge_and_norms (wW wV : R) :
    Gauge (diagStrand wW wV) ∧
    diagStrand wW wV Col2 Hyp6 = 0 ∧
    diagStrand wW wV TL2 Hyp6 = 0 ∧
    diagStrand wW wV TR2 X3 = 0 ∧
    diagStrand wW wV Col2 Col2 = 2 * wW ∧
    diagStrand wW wV TL2 TL2 = 2 * wV ∧
    diagStrand wW wV TR2 TR2 = 2 * wV ∧
    diagStrand wW wV X3 X3 = 3 * wW ∧
    diagStrand wW wV Hyp6 Hyp6 = 12 * wW + 18 * wV ∧
    diagStrand wW wV Q6 Q6 = 12 * wW + 36 * wV := by
  refine ⟨(four_occurs wW 0 wV 0).1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    rw [diagStrand_explicit] <;>
    simp [Col2, TL2, TR2, X3, Hyp6, Q6] <;>
    ring

/-- **Exact three-coupling UV sum rule & Weinberg defect for arbitrary strand weights `(wW, wV)`.**
Even when `wW ≠ wV` (including the categorical quantum trace `(wW, wV) = ([3]_q / 3, [2]_q / 2)`),
the three SM inverse couplings obey the exact linear identity `5 u₁ = 2 u₃ + 3 u₂`
(`B Hyp6 Hyp6 = 6 B Col2 Col2 + 9 B TL2 TL2`), while the `3/8` Weinberg defect is
`36 (wV - wW)`. -/
theorem diagStrand_three_coupling_uv_sum_rule (wW wV : R) :
    diagStrand wW wV Hyp6 Hyp6 =
      6 * diagStrand wW wV Col2 Col2 + 9 * diagStrand wW wV TL2 TL2 ∧
    diagStrand wW wV Q6 Q6 =
      9 * diagStrand wW wV TL2 TL2 + diagStrand wW wV Hyp6 Hyp6 ∧
    2 * diagStrand wW wV X3 X3 = 3 * diagStrand wW wV Col2 Col2 ∧
    8 * (9 * diagStrand wW wV TL2 TL2) - 3 * diagStrand wW wV Q6 Q6 = 36 * (wV - wW) ∧
    5 * (9 * diagStrand wW wV TL2 TL2) - 3 * diagStrand wW wV Hyp6 Hyp6 = 36 * (wV - wW) := by
  obtain ⟨_, _, _, _, hC, hTL, _, hX, hY, hQ⟩ := diagStrand_gauge_and_norms wW wV
  rw [hC, hTL, hX, hY, hQ]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Obstruction theorem (`#21578` + `#21579` cannot fix `wW = wV`):**
For every pair `(wW, wV) ∈ R × R`, there exists a left–right `Gauge`-invariant form `B`
respecting separate and joint 5D volume-form neutrality and full gauge orthogonality whose
colour/weak norms are `(2 wW, 2 wV)` and whose `3/8` Weinberg defect is `36 (wV - wW)`. -/
theorem sm_axioms_and_volume_forms_leave_weinberg_free (wW wV : R) :
    ∃ B : (Fin 5 → R) → (Fin 5 → R) → R,
      Gauge B ∧
      B Col2 Hyp6 = 0 ∧ B TL2 Hyp6 = 0 ∧ B TR2 X3 = 0 ∧
      B Col2 Col2 = 2 * wW ∧ B TL2 TL2 = 2 * wV ∧ B TR2 TR2 = 2 * wV ∧
      B Hyp6 Hyp6 = 6 * B Col2 Col2 + 9 * B TL2 TL2 ∧
      8 * (9 * B TL2 TL2) - 3 * B Q6 Q6 = 36 * (wV - wW) := by
  refine ⟨diagStrand wW wV, ?_⟩
  obtain ⟨hG, hCY, hTY, hRX, hC, hTL, hTR, _, hY, hQ⟩ := diagStrand_gauge_and_norms wW wV
  refine ⟨hG, hCY, hTY, hRX, hC, hTL, hTR, ?_, ?_⟩
  · rw [hC, hTL, hY]; ring
  · rw [hTL, hQ]; ring

/-- Over an ordered ring, whenever `wV < wW` (such as the categorical quantum trace
`wW = [3]_q / 3 > [2]_q / 2 = wV` for `q > 1`), the `diagStrand` Weinberg ratio lies strictly
below `3/8`: `8 * (9 * B TL2 TL2) < 3 * B Q6 Q6`. -/
theorem diagStrand_strictly_below_three_eighths {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (wW wV : S) (h : wV < wW) :
    8 * (9 * diagStrand wW wV TL2 TL2) < 3 * diagStrand wW wV Q6 Q6 := by
  have hdef := (diagStrand_three_coupling_uv_sum_rule wW wV).2.2.2.1
  linarith

/-- **Reduction of `F8` to `F40` for any left–right `Gauge` form:**
If `B` satisfies `Gauge B` (with `2` regular in `R`) and is invariant under **any single**
`S₅` Bring–Weyl permutation `g` that maps a colour strand `c < 3` to a weak strand `¬ g c < 3`,
then `B` collapses to a single coupling constant: `g₃ = g_{2L} = g_{2R} = g_{BL}`,
`g'² / g² = 3/5`, and `sin² θ_W = 3/8`. -/
theorem gauge_plus_single_s5_mix_forces_f8 {B : (Fin 5 → R) → (Fin 5 → R) → R}
    (hB : Gauge B) (h2 : IsRegular (2 : R)) (g : Perm (Fin 5))
    (hg : ∀ x y, B (act g x) (act g y) = B x y)
    (c : Fin 5) (hc : c < 3) (hgc : ¬ g c < 3) :
    B Col2 Col2 = B TL2 TL2 ∧
    B TL2 TL2 = B TR2 TR2 ∧
    2 * B X3 X3 = 3 * B Col2 Col2 ∧
    3 * B Hyp6 Hyp6 = 5 * (9 * B TL2 TL2) ∧
    3 * B Q6 Q6 = 8 * (9 * B TL2 TL2) := by
  have h1 := one_number hB h2 g hg c hc hgc
  have hCol : B Col2 Col2 = 2 * B (e 0) (e 0) := by
    rw [h1 Col2 Col2]; simp [Fin.sum_univ_five, Col2]; ring
  have hTL : B TL2 TL2 = 2 * B (e 0) (e 0) := by
    rw [h1 TL2 TL2]; simp [Fin.sum_univ_five, TL2]; ring
  have hTR : B TR2 TR2 = 2 * B (e 0) (e 0) := by
    rw [h1 TR2 TR2]; simp [Fin.sum_univ_five, TR2]; ring
  have hX : B X3 X3 = 3 * B (e 0) (e 0) := by
    rw [h1 X3 X3]; simp [Fin.sum_univ_five, X3]; ring
  have hY : B Hyp6 Hyp6 = 30 * B (e 0) (e 0) := by
    rw [h1 Hyp6 Hyp6]; simp [Fin.sum_univ_five, Hyp6]; ring
  have hQ : B Q6 Q6 = 48 * B (e 0) (e 0) := by
    rw [h1 Q6 Q6]; simp [Fin.sum_univ_five, Q6]; ring
  rw [hCol, hTL, hTR, hX, hY, hQ]
  refine ⟨rfl, rfl, by ring, by ring, by ring⟩

/-- **`F8 ↔ F40` equivalence on the diagonal strand family:**
`diagStrand wW wV` is invariant under the Bring–Weyl symmetric group `S₅` if and only if
`wW = wV` (which simultaneously forces `sin² θ_W = 3/8` and `g₃ = g₂ = g₁`). -/
theorem diagStrand_s5_invariant_iff_equal_weights (wW wV : R) :
    (∀ (g : Perm (Fin 5)) (x y : Fin 5 → R),
      diagStrand wW wV (act g x) (act g y) = diagStrand wW wV x y) ↔ wW = wV := by
  constructor
  · intro hS5
    have h03 := hS5 (Equiv.swap (0 : Fin 5) (3 : Fin 5)) (e 0) (e 0)
    rw [act_e, Equiv.swap_apply_left] at h03
    rw [diagStrand_explicit, diagStrand_explicit] at h03
    simp [e] at h03
    exact h03.symm
  · intro hw g x y
    subst hw
    have hsum : ∀ u v : Fin 5 → R, diagStrand wW wW u v = wW * ∑ i : Fin 5, u i * v i := by
      intro u v
      rw [diagStrand_explicit]
      simp [Fin.sum_univ_five]
      ring
    rw [hsum, hsum]
    simp only [act]
    rw [Equiv.sum_comp g.symm (fun i => x i * y i)]

end StrandWeightF8F40

/-! ## §2. Weighted-UV Three-Stage Left–Right Running & `M_{H₂}` Monotonicity -/

section WeightedUVThreeStage

variable {R : Type*} [CommRing R]

/-- **Weighted-UV three-stage projective Georgi–Quinn–Weinberg identity (`5×`-cleared):**
With weighted UV boundary `5 u₁(M_U) = (2 wW + 3 wV) u₀` and `5 u₂(M_U) = 5 wV u₀`, the
three-stage projective Weinberg combination splits cleanly into the UV strand-weight offset
`30 (wV - wW) u₀` minus the additive three-stage RG running. -/
theorem weighted_uv_three_stage_gqw_identity
    (wW wV u0 b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR : R) :
    let U1 := (2 * wW + 3 * wV) * u0 + 5 * (b1_UV * L_UV + b1_mid * L_mid + b1_IR * L_IR)
    let U2 := 5 * wV * u0 + 5 * (b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR)
    8 * (3 * U2) - 3 * (5 * U1 + 3 * U2) =
      30 * (wV - wW) * u0
        - 75 * ((b1_UV - b2_UV) * L_UV + (b1_mid - b2_mid) * L_mid + (b1_IR - b2_IR) * L_IR) := by
  dsimp only
  ring

/-- **Weighted-UV three-stage coupling-triangle shift law (`5×`-cleared):**
Generalizes `three_stage_coupling_triangle_shift_law` to arbitrary UV strand weights `(wW, wV)`
(`5 u₁(M_U) = (2 wW + 3 wV) u₀`, `5 u₂(M_U) = 5 wV u₀`, `5 u₃(M_U) = 5 wW u₀`). The UV weight
splitting enters with the **exact same** coefficient `1320` as the second Higgs doublet! -/
theorem weighted_uv_three_stage_triangle_law
    (wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR : R) :
    let U1 := (2 * wW + 3 * wV) * u0 + 5 * (lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta1Cleared30 Ng NH_mid * t_mid + smBeta1Cleared30 Ng NH_IR * t_IR)
    let U2 := 5 * wV * u0 + 5 * (lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta2Cleared30 Ng NH_mid * t_mid + smBeta2Cleared30 Ng NH_IR * t_IR)
    let U3 := 5 * wW * u0 + 5 * (smBeta3Cleared30 Ng * t_UV
      + smBeta3Cleared30 Ng * t_mid + smBeta3Cleared30 Ng * t_IR)
    sm1Triangle U1 U2 U3 =
      1320 * (wW - wV) * u0
        - 5 * ((13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
          + 1320 * (NH_mid - 1) * t_mid + 1320 * (NH_IR - 1) * t_IR) := by
  dsimp only
  unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
    smBeta3Cleared30
  ring

/-- **Exact `M_{H₂}` threshold shift law (fixed `M_R`, `M_U`, `N_{H,mid} = 2`, `N_{H,IR} = 1`):**
Raising `M_{H₂}` by scaled log-step `Δt` (`t_mid ↦ t_mid - Δt`, `t_IR ↦ t_IR + Δt`) shifts:
1. the cleared GQW combination `8 (3 u₂) - 3 (5 u₁ + 3 u₂)` by `-30 Δt` (lowering `sin² θ_W(M_Z)`),
2. the minimal-SM triangle `sm1Triangle u₁ u₂ u₃` by `+1320 Δt` (raising `α₃⁻¹`, i.e. lowering `α_s(M_Z)`). -/
theorem three_stage_mh2_shift_law
    (inv_aU Ng NPhi Nchi NDelta t_UV t_mid t_IR dt : R) :
    let u1A := inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta1Cleared30 Ng 2 * t_mid + smBeta1Cleared30 Ng 1 * t_IR
    let u2A := inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta2Cleared30 Ng 2 * t_mid + smBeta2Cleared30 Ng 1 * t_IR
    let u3A := inv_aU + smBeta3Cleared30 Ng * (t_UV + t_mid + t_IR)
    let u1B := inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta1Cleared30 Ng 2 * (t_mid - dt) + smBeta1Cleared30 Ng 1 * (t_IR + dt)
    let u2B := inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
      + smBeta2Cleared30 Ng 2 * (t_mid - dt) + smBeta2Cleared30 Ng 1 * (t_IR + dt)
    let u3B := inv_aU + smBeta3Cleared30 Ng * (t_UV + (t_mid - dt) + (t_IR + dt))
    ((8 * (3 * u2B) - 3 * (5 * u1B + 3 * u2B)) - (8 * (3 * u2A) - 3 * (5 * u1A + 3 * u2A)) =
        -30 * dt) ∧
      (sm1Triangle u1B u2B u3B - sm1Triangle u1A u2A u3A = 1320 * dt) := by
  dsimp only
  unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
    smBeta3Cleared30
  exact ⟨by ring, by ring⟩

end WeightedUVThreeStage

/-! ## §3. Exact `D`-Parity Machacek–Vaughn Two-Loop LR Beta Polynomials (`24×`-Cleared) -/

section MachacekVaughnLRTwoLoop

variable {R : Type*} [CommRing R]

/-- Exact `24×`-cleared Machacek–Vaughn two-loop `b_{BL,BL}` for `N_g = 3` Left–Right model
with `D`-parity (`N_χ` pairs `χ_L + χ_R`, `N_Δ` pairs `Δ_L + Δ_R`):
`24 * (7/2 + (9/4) N_χ + 54 N_Δ) = 84 + 54 N_χ + 1296 N_Δ`. -/
def lrMV24_BL_BL (Nchi NDelta : R) : R := 84 + 54 * Nchi + 1296 * NDelta

/-- Exact `24×`-cleared `D`-parity summed `b_{BL,2} = b_{BL,2L} + b_{BL,2R}`:
`24 * (9 + (9/2) N_χ + 72 N_Δ) = 216 + 108 N_χ + 1728 N_Δ`. -/
def lrMV24_BL_2 (Nchi NDelta : R) : R := 216 + 108 * Nchi + 1728 * NDelta

/-- Exact `24×`-cleared `b_{2L,BL}`:
`24 * (3/2 + (3/4) N_χ + 12 N_Δ) = 36 + 18 N_χ + 288 N_Δ`. -/
def lrMV24_2L_BL (Nchi NDelta : R) : R := 36 + 18 * Nchi + 288 * NDelta

/-- Exact `24×`-cleared `D`-parity summed `b_{2L,2} = b_{2L,2L} + b_{2L,2R}`:
`24 * (11/3 + (22/3) N_Φ + (13/6) N_χ + (56/3) N_Δ) = 88 + 176 N_Φ + 52 N_χ + 448 N_Δ`. -/
def lrMV24_2L_2 (NPhi Nchi NDelta : R) : R := 88 + 176 * NPhi + 52 * Nchi + 448 * NDelta

/-- Legacy `#20190` half-counted `24×`-cleared `b_{BL,BL}` (`7/2 + (9/8) N_χ + 27 N_Δ`). -/
def lrLegacy24_BL_BL (Nchi NDelta : R) : R := 84 + 27 * Nchi + 648 * NDelta

/-- Legacy `#20190` half-counted `24×`-cleared `b_{BL,2}` (`9/2 + (9/4) N_χ + 36 N_Δ`). -/
def lrLegacy24_BL_2 (Nchi NDelta : R) : R := 108 + 54 * Nchi + 864 * NDelta

/-- Legacy `#20190` `24×`-cleared `b_{2L,BL}` (`3/2 + (3/4) N_χ + 9 N_Δ`). -/
def lrLegacy24_2L_BL (Nchi NDelta : R) : R := 36 + 18 * Nchi + 216 * NDelta

/-- **Exact `#20190` two-loop LR Machacek–Vaughn discrepancy identities (`24×`-cleared):**
Certifies the exact `D`-parity doubling on `b_{BL,BL}` and `b_{BL,2}` and the `4 * S₂(3) * C₂^{BL}(Δ) = 12`
vs `9` triplet discrepancy on `b_{2L,BL}`. -/
theorem lr_mv_two_loop_vs_legacy_20190 (Nchi NDelta : R) :
    lrMV24_BL_BL Nchi NDelta - lrLegacy24_BL_BL Nchi NDelta = 27 * Nchi + 648 * NDelta ∧
    lrMV24_BL_2 Nchi NDelta = 2 * lrLegacy24_BL_2 Nchi NDelta ∧
    lrMV24_2L_BL Nchi NDelta - lrLegacy24_2L_BL Nchi NDelta = 72 * NDelta := by
  unfold lrMV24_BL_BL lrLegacy24_BL_BL lrMV24_BL_2 lrLegacy24_BL_2 lrMV24_2L_BL lrLegacy24_2L_BL
  exact ⟨by ring, by ring, by ring⟩

/-- Over an ordered ring with `N_χ ≥ 0` and `N_Δ > 0` (such as the Mohapatra–Senjanović
triplet-seesaw model `(N_Φ, N_χ, N_Δ) = (1, 0, 1)`), all three corrected `U(1)_{B-L}` Machacek–Vaughn
two-loop coefficients strictly exceed the legacy `#20190` values. -/
theorem lr_mv_two_loop_strictly_larger_for_triplets {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (Nchi NDelta : S) (hchi : 0 ≤ Nchi) (hdel : 0 < NDelta) :
    lrLegacy24_BL_BL Nchi NDelta < lrMV24_BL_BL Nchi NDelta ∧
    lrLegacy24_BL_2 Nchi NDelta < lrMV24_BL_2 Nchi NDelta ∧
    lrLegacy24_2L_BL Nchi NDelta < lrMV24_2L_BL Nchi NDelta := by
  unfold lrMV24_BL_BL lrLegacy24_BL_BL lrMV24_BL_2 lrLegacy24_BL_2 lrMV24_2L_BL lrLegacy24_2L_BL
  refine ⟨by linarith, by linarith, by linarith⟩

end MachacekVaughnLRTwoLoop

/-! ## §4. Self-Consistent vs Unre-Matched Two-Loop Route-B Re-Matching Bias Theorem -/

section TwoLoopRematchingBias

/-- **Exact algebraic bias identity for unre-matched vs self-consistent two-loop Route B
(arbitrary UV strand weights `(wW, wV)`):**
Let `u2_un, uEM_un = uEM + ΔuEM` be the unre-matched two-loop IR couplings, and let
`u2_sc = u2_un + wV * δU` be the self-consistent two-loop coupling obtained by re-matching
`α_EM⁻¹(M_Z)` via `(2 wW + 6 wV) * δU = -3 * ΔuEM`. Then
`(2 wW + 6 wV) * (u2_un * uEM - u2_sc * uEM_un) = ΔuEM * (3 wV * uEM_un - (2 wW + 6 wV) * u2_un)`. -/
theorem two_loop_unrematched_vs_selfconsistent_bias {R : Type*} [CommRing R]
    (wW wV uEM ΔuEM uEM_un u2_un δU u2_sc : R)
    (hEM : uEM_un = uEM + ΔuEM)
    (hδ : (2 * wW + 6 * wV) * δU = -(3 * ΔuEM))
    (h2 : u2_sc = u2_un + wV * δU) :
    (2 * wW + 6 * wV) * (u2_un * uEM - u2_sc * uEM_un) =
      ΔuEM * (3 * wV * uEM_un - (2 * wW + 6 * wV) * u2_un) := by
  rw [h2]
  linear_combination -(2 * wW + 6 * wV) * u2_un * hEM - wV * uEM_un * hδ

/-- Equal-weight specialization (`wW = wV = 1`, `sin² θ_W^{UV} = 3/8`):
`8 * (u2_un * uEM - u2_sc * uEM_un) = ΔuEM * (3 * uEM_un - 8 * u2_un)`. -/
theorem two_loop_unrematched_bias_three_eighths {R : Type*} [CommRing R]
    (uEM ΔuEM uEM_un u2_un δU u2_sc : R)
    (hEM : uEM_un = uEM + ΔuEM)
    (hδ : 8 * δU = -(3 * ΔuEM))
    (h2 : u2_sc = u2_un + δU) :
    8 * (u2_un * uEM - u2_sc * uEM_un) = ΔuEM * (3 * uEM_un - 8 * u2_un) := by
  have h := two_loop_unrematched_vs_selfconsistent_bias (1 : R) 1 uEM ΔuEM uEM_un u2_un δU u2_sc
    hEM (by linear_combination hδ) (by linear_combination h2)
  linear_combination h

/-- **Sign theorem over any `[IsStrictOrderedRing R]`:**
Whenever `wW + 3 wV > 0`, the two-loop shift increases `u_EM` (`ΔuEM > 0`), and the IR weak
mixing angle lies below its UV value (`(2 wW + 6 wV) * u2_un < 3 wV * uEM_un`), omitting
two-loop Route-B re-matching strictly biases `sin² θ_W(M_Z)` upward:
`u2_sc * uEM_un < u2_un * uEM`. -/
theorem two_loop_unrematched_strictly_biases_sin2_upward {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (wW wV uEM ΔuEM uEM_un u2_un δU u2_sc : R)
    (hEM : uEM_un = uEM + ΔuEM)
    (hδ : (2 * wW + 6 * wV) * δU = -(3 * ΔuEM))
    (h2 : u2_sc = u2_un + wV * δU)
    (hW : 0 < 2 * wW + 6 * wV)
    (hΔ : 0 < ΔuEM)
    (hBelow : (2 * wW + 6 * wV) * u2_un < 3 * wV * uEM_un) :
    u2_sc * uEM_un < u2_un * uEM := by
  have hid := two_loop_unrematched_vs_selfconsistent_bias wW wV uEM ΔuEM uEM_un u2_un δU u2_sc
    hEM hδ h2
  have hrhs : 0 < ΔuEM * (3 * wV * uEM_un - (2 * wW + 6 * wV) * u2_un) :=
    mul_pos hΔ (sub_pos.mpr hBelow)
  have hlhs : 0 < (2 * wW + 6 * wV) * (u2_un * uEM - u2_sc * uEM_un) := by
    rw [hid]
    exact hrhs
  have hdiff : 0 < u2_un * uEM - u2_sc * uEM_un := pos_of_mul_pos_right hlhs (le_of_lt hW)
  linarith

end TwoLoopRematchingBias

/-! ## §5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness -/

section ConditionalClass

/-- **Conditional physical-bridge class (`0` global instances):**
Packages a weighted-UV three-stage Left–Right running trajectory together with its self-consistent
two-loop Route-B re-matching relation. Strictly `0` global instances are declared. -/
class WeightedThreeStageTwoLoopBridgeClass (R : Type*) [CommRing R]
    (wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR U1 U2 U3
     uEM ΔuEM uEM_un u2_un δU u2_sc : R) : Prop where
  rg_U1 : U1 = (2 * wW + 3 * wV) * u0 + 5 * (lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
    + smBeta1Cleared30 Ng NH_mid * t_mid + smBeta1Cleared30 Ng NH_IR * t_IR)
  rg_U2 : U2 = 5 * wV * u0 + 5 * (lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
    + smBeta2Cleared30 Ng NH_mid * t_mid + smBeta2Cleared30 Ng NH_IR * t_IR)
  rg_U3 : U3 = 5 * wW * u0 + 5 * (smBeta3Cleared30 Ng * t_UV
    + smBeta3Cleared30 Ng * t_mid + smBeta3Cleared30 Ng * t_IR)
  rematch_EM : uEM_un = uEM + ΔuEM
  rematch_dU : (2 * wW + 6 * wV) * δU = -(3 * ΔuEM)
  rematch_u2 : u2_sc = u2_un + wV * δU

/-- Consequences of any `WeightedThreeStageTwoLoopBridgeClass` instance. -/
theorem weightedThreeStageTwoLoopBridge_consequences {R : Type*} [CommRing R]
    (wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR U1 U2 U3
     uEM ΔuEM uEM_un u2_un δU u2_sc : R)
    [h : WeightedThreeStageTwoLoopBridgeClass R
      wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR U1 U2 U3
      uEM ΔuEM uEM_un u2_un δU u2_sc] :
    sm1Triangle U1 U2 U3 =
      1320 * (wW - wV) * u0
        - 5 * ((13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
          + 1320 * (NH_mid - 1) * t_mid + 1320 * (NH_IR - 1) * t_IR) ∧
    (2 * wW + 6 * wV) * (u2_un * uEM - u2_sc * uEM_un) =
      ΔuEM * (3 * wV * uEM_un - (2 * wW + 6 * wV) * u2_un) := by
  refine ⟨?_, ?_⟩
  · rw [h.rg_U1, h.rg_U2, h.rg_U3]
    exact weighted_uv_three_stage_triangle_law wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid
      NH_IR t_IR
  · exact two_loop_unrematched_vs_selfconsistent_bias wW wV uEM ΔuEM uEM_un u2_un δU u2_sc
      h.rematch_EM h.rematch_dU h.rematch_u2

/-- **Constructive non-vacuity witness over `ℤ` for `WeightedThreeStageTwoLoopBridgeClass`.**
Takes equal weights `wW = wV = 1`, `u0 = 1290`, triplet-seesaw LR (`Ng = 3, NPhi = 1, Nchi = 0,
NDelta = 1`) with `(t_UV, t_mid, t_IR) = (2, 3, 1)`, `NH_mid = 2`, `NH_IR = 1`, and two-loop
re-matching shift `ΔuEM = 8`, `δU = -3`, `uEM = 128`, `uEM_un = 136`, `u2_un = 32`, `u2_sc = 29`,
certifying `u2_sc * uEM_un = 3944 < 4096 = u2_un * uEM`. -/
theorem weightedThreeStageTwoLoopBridge_consistent :
    ∃ (wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR U1 U2 U3
       uEM ΔuEM uEM_un u2_un δU u2_sc : ℤ),
      u2_sc * uEM_un < u2_un * uEM ∧
      WeightedThreeStageTwoLoopBridgeClass ℤ
        wW wV u0 Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR U1 U2 U3
        uEM ΔuEM uEM_un u2_un δU u2_sc := by
  refine ⟨1, 1, 1290, 3, 1, 0, 1, 2, 2, 3, 1, 1, 9375, 3925, 150,
          128, 8, 136, 32, -3, 29, ?_, ?_⟩
  · decide
  · exact
      { rg_U1 := by unfold lrBeta1Cleared30 smBeta1Cleared30; decide
        rg_U2 := by unfold lrBeta2Cleared30 smBeta2Cleared30; decide
        rg_U3 := by unfold smBeta3Cleared30; decide
        rematch_EM := rfl
        rematch_dU := rfl
        rematch_u2 := rfl }

end ConditionalClass

end QOU.StandardModel.WeinbergThreeStageTwoLoopAndF8S5Closure
