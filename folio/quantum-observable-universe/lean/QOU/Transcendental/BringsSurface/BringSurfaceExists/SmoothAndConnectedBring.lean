/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SmoothProjectiveCurve
import QOU.Transcendental.MathlibExt.ProjectiveZeros.IsConnectedOfFunction
import QOU.BringsSurface.BringCyclicCoordinates
import QOU.BringsSurface.BringFamily
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringOrbits
import QOU.BringsSurface.BringJacobianSmooth
import Mathlib.RingTheory.RootsOfUnity.Complex

set_option autoImplicit false

/-!
# The Riemann surface of Bring's curve exists: `smooth_and_connected_bring`

Archimedean step: T3 `smooth_and_connected_bring`
-/

open MvPolynomial Topology ContDiff

namespace BringSurface

open ProjectiveZeros BringCyclicCoordinates QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- **Bring's curve is smooth and connected.** At each point the tangent space of the affine cone has dimension at most 2.

*Proof.* Smooth: a point has three different coordinates, so a tangent vector is determined by its other two coordinates. Connected: in the
coordinates `u₁, …, u₄` of the cyclic permutation the curve is `u₁ u₄ + u₂ u₃ = u₁² u₃ + u₂² u₁ + u₃² u₄ + u₄² u₂ = 0`. The function
`u₁² / (u₃ u₄)` is holomorphic outside `[1 : 0 : 0 : 0]` and takes each value finitely often. ∎ -/
theorem smooth_and_connected_bring :
    (∀ v : Fin 5 → ℂ, v ≠ 0 → (∀ j, eval v (bringFamily j) = 0) → Module.finrank ℂ (tangent bringFamily v) ≤ 2) ∧
      IsConnected (zeros (Set.range bringFamily)) := by
  have finrank_tangent_bring : ∀ {v : Fin 5 → ℂ}, v ≠ 0 → (∀ j, eval v (bringFamily j) = 0) →
      Module.finrank ℂ (tangent bringFamily v) ≤ 2 := by
    intro v hv h
    obtain ⟨h1, h2, h3⟩ := isZero_iff.1 h
    obtain ⟨i, j, k, hm⟩ : ∃ i j k, QOU.BringsSurface.BringJacobianSmooth.jacMinor v i j k ≠ 0 := by
      by_contra hcon
      push_neg at hcon
      exact hv (QOU.BringsSurface.BringJacobianSmooth.eq_zero_of_minors (by norm_num) (by norm_num) (by norm_num) v
        (by simpa [Fin.sum_univ_five] using h1) (by simpa [Fin.sum_univ_five] using h2) hcon)
    rw [QOU.BringsSurface.BringJacobianSmooth.jacMinor_eq] at hm
    have hij : v i - v j ≠ 0 := fun h0 => hm (by linear_combination -(6 * (v k - v i) * (v k - v j)) * h0)
    have hik : v i - v k ≠ 0 := fun h0 => hm (by linear_combination -(6 * (v j - v i) * (v k - v j)) * h0)
    have hjk : v j - v k ≠ 0 := fun h0 => hm (by linear_combination -(6 * (v j - v i) * (v k - v i)) * h0)
    have nij : i ≠ j := fun e => hij (by rw [e, sub_self])
    have nik : i ≠ k := fun e => hik (by rw [e, sub_self])
    have njk : j ≠ k := fun e => hjk (by rw [e, sub_self])
    obtain ⟨a, b, hab⟩ : ∃ a b : Fin 5, ∀ c, c ≠ i → c ≠ j → c ≠ k → c = a ∨ c = b := by
      clear hm hij hik hjk
      revert i j k; decide
    have hinj : Function.Injective (((LinearMap.proj (R := ℂ) (φ := fun _ : Fin 5 => ℂ) a).prod (LinearMap.proj b)) ∘ₗ
        (tangent bringFamily v).subtype) := (injective_iff_map_eq_zero _).2 fun ⟨w, hw⟩ hw0 => by
      have ha : w a = 0 := congrArg Prod.fst hw0
      have hb : w b = 0 := congrArg Prod.snd hw0
      have hsum : ∀ q : Fin 5 → ℂ, ∑ c, q c * w c = q i * w i + q j * w j + q k * w k := fun q => by
        rw [← Finset.sum_subset (Finset.subset_univ {i, j, k}) fun c _ hc => ?_, Finset.sum_insert (by simp [nij, nik]),
          Finset.sum_pair njk, add_assoc]
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hc
        rcases hab c hc.1 hc.2.1 hc.2.2 with rfl | rfl
        · rw [ha, mul_zero]
        · rw [hb, mul_zero]
      have e1 := (hsum _).symm.trans (hw 0)
      have e2 := (hsum _).symm.trans (hw 1)
      have e3 := (hsum _).symm.trans (hw 2)
      simp [bringFamily, pderiv_X, Pi.single_apply] at e1 e2 e3
      have c1 : w i = 0 := by
        refine (mul_eq_zero.1 (show (v i - v j) * (v i - v k) * w i = 0 by
          linear_combination e3 / 3 - (v j + v k) * e2 / 2 + v j * v k * e1)).resolve_left (mul_ne_zero hij hik)
      have c2 : w j = 0 := by
        refine (mul_eq_zero.1 (show (v i - v j) * (v j - v k) * w j = 0 by
          linear_combination -(e3 / 3 - (v i + v k) * e2 / 2 + v i * v k * e1))).resolve_left (mul_ne_zero hij hjk)
      have c3 : w k = 0 := by
        refine (mul_eq_zero.1 (show (v i - v k) * (v j - v k) * w k = 0 by
          linear_combination e3 / 3 - (v i + v j) * e2 / 2 + v i * v j * e1)).resolve_left (mul_ne_zero hik hjk)
      refine Subtype.ext (funext fun c => ?_)
      change w c = 0
      by_cases d1 : c = i
      · rw [d1, c1]
      by_cases d2 : c = j
      · rw [d2, c2]
      by_cases d3 : c = k
      · rw [d3, c3]
      rcases hab c d1 d2 d3 with rfl | rfl <;> assumption
    simpa using LinearMap.finrank_le_finrank_of_injective hinj
  refine ⟨fun v => finrank_tangent_bring, ?_⟩
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0 := by
    have h := (Complex.isPrimitiveRoot_exp 5 (by norm_num)).geom_sum_eq_zero (by norm_num)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one] at h
    exact ⟨_, by linear_combination h⟩
  have hI : ∀ p ∈ Set.range bringFamily, ∃ d, p.IsHomogeneous d := Set.forall_mem_range.2 bringFamily_homogeneous
  have hrep : ∀ x : zeros (Set.range bringFamily), ∃ v : Fin 5 → ℂ, v ≠ 0 ∧ (∀ j, eval v (bringFamily j) = 0) ∧ x.1 = proj v :=
    fun ⟨_, v, h1, h2, h3⟩ => ⟨v, h1, fun j => h2 _ ⟨j, rfl⟩, h3⟩
  choose V hV0 hVz hVp using hrep
  have hq : ∀ {v : Fin 5 → ℂ}, (∀ j, eval v (bringFamily j) = 0) → cyc z v 1 * cyc z v 4 + cyc z v 2 * cyc z v 3 = 0 := fun h => by
    obtain ⟨h1, h2, h3⟩ := isZero_iff.1 h
    exact (mul_eq_zero.1 (cyc_quadric hz h1 h2)).resolve_left two_ne_zero
  have hc : ∀ {v : Fin 5 → ℂ}, (∀ j, eval v (bringFamily j) = 0) →
      cyc z v 1 ^ 2 * cyc z v 3 + cyc z v 2 ^ 2 * cyc z v 1 + cyc z v 3 ^ 2 * cyc z v 4 + cyc z v 4 ^ 2 * cyc z v 2 = 0 := fun h => by
    obtain ⟨h1, h2, h3⟩ := isZero_iff.1 h
    exact (mul_eq_zero.1 (cyc_cubic hz h1 h2 h3)).resolve_left three_ne_zero
  have heq : ∀ x y (c : ℂ), cyc z (V x) 1 = c * cyc z (V y) 1 → cyc z (V x) 2 = c * cyc z (V y) 2 → cyc z (V x) 3 = c * cyc z (V y) 3 →
      cyc z (V x) 4 = c * cyc z (V y) 4 → x = y := by
    intro x y c h1 h2 h3 h4
    obtain ⟨a0, a1, a2, a3, a4⟩ := cyc_inverse hz (isZero_iff.1 (hVz x)).1
    obtain ⟨b0, b1, b2, b3, b4⟩ := cyc_inverse hz (isZero_iff.1 (hVz y)).1
    rw [h1, h2, h3, h4] at a0 a1 a2 a3 a4
    have h5 : V x = c • V y := funext fun i => by
      refine mul_left_cancel₀ (show (5 : ℂ) ≠ 0 by norm_num) ?_
      rw [Pi.smul_apply, smul_eq_mul]
      fin_cases i
      · change 5 * V x 0 = 5 * (c * V y 0); linear_combination a0 - c * b0
      · change 5 * V x 1 = 5 * (c * V y 1); linear_combination a1 - c * b1
      · change 5 * V x 2 = 5 * (c * V y 2); linear_combination a2 - c * b2
      · change 5 * V x 3 = 5 * (c * V y 3); linear_combination a3 - c * b3
      · change 5 * V x 4 = 5 * (c * V y 4); linear_combination a4 - c * b4
    have hc0 : c ≠ 0 := fun h0 => hV0 x (by rw [h5, h0, zero_smul])
    exact Subtype.ext (by rw [hVp x, hVp y, h5, proj_smul hc0])
  obtain ⟨x₁, e2, e3, e4⟩ : ∃ x₁, cyc z (V x₁) 2 = 0 ∧ cyc z (V x₁) 3 = 0 ∧ cyc z (V x₁) 4 = 0 := by
    have h0 : (fun i : Fin 5 => z ^ (i : ℕ)) ≠ 0 := fun h => by simpa using congrFun h 0
    obtain ⟨x, hx⟩ := exists_point h0 (Set.forall_mem_range.2 (isZero_iff.2 ⟨by simp; linear_combination hz,
      by simp; linear_combination (z ^ 4 - z ^ 3 + z ^ 2 - z + 1) * hz,
      by simp; linear_combination (z ^ 8 - z ^ 7 + z ^ 5 - z ^ 4 + z ^ 3 - z + 1) * hz⟩))
    obtain ⟨l, hl⟩ := exists_ne_zero x
    have h1 := (aff_of_proj hl h0 hx).2
    have h2 := (aff_of_proj hl (hV0 x) (hVp x)).2
    have h3 := (aff_of_proj hl h0 hx).1
    have h4 : V x = (V x l * (z ^ (l : ℕ))⁻¹) • fun i : Fin 5 => z ^ (i : ℕ) := by
      rw [h1, smul_smul]
      change V x = (V x l * (z ^ (l : ℕ))⁻¹ * z ^ (l : ℕ)) • aff l x
      rw [mul_assoc, inv_mul_cancel₀ h3, mul_one]
      exact h2
    refine ⟨x, ?_, ?_, ?_⟩ <;> rw [h4, cyc_smul] <;> refine mul_eq_zero_of_right _ ?_ <;> simp [cyc]
    · linear_combination (z ^ 3 - z + 1) * hz
    · linear_combination (z ^ 3 - z + 1) * hz
    · linear_combination (z ^ 4 - z ^ 3 + z ^ 2 - z + 1) * hz
  have hne : ∀ x, x ≠ x₁ → cyc z (V x) 2 ≠ 0 ∨ cyc z (V x) 3 ≠ 0 ∨ cyc z (V x) 4 ≠ 0 := fun x hx => by
    by_contra hcon
    push_neg at hcon
    have h1 : cyc z (V x₁) 1 ≠ 0 := fun h0 => by
      obtain ⟨a0, a1, a2, a3, a4⟩ := cyc_inverse hz (isZero_iff.1 (hVz x₁)).1
      rw [h0, e2, e3, e4] at a0 a1 a2 a3 a4
      refine hV0 x₁ (funext fun i => mul_left_cancel₀ (show (5 : ℂ) ≠ 0 by norm_num) ?_)
      rw [Pi.zero_apply, mul_zero]
      fin_cases i
      · change 5 * V x₁ 0 = 0; linear_combination a0
      · change 5 * V x₁ 1 = 0; linear_combination a1
      · change 5 * V x₁ 2 = 0; linear_combination a2
      · change 5 * V x₁ 3 = 0; linear_combination a3
      · change 5 * V x₁ 4 = 0; linear_combination a4
    refine hx (heq x x₁ (cyc z (V x) 1 / cyc z (V x₁) 1) (div_mul_cancel₀ _ h1).symm ?_ ?_ ?_)
    · rw [hcon.1, e2, mul_zero]
    · rw [hcon.2.1, e3, mul_zero]
    · rw [hcon.2.2, e4, mul_zero]
  have hex : ∀ x, ∃ t, (cyc z (V x) 2 ≠ 0 ∨ cyc z (V x) 3 ≠ 0 ∨ cyc z (V x) 4 ≠ 0) →
      t * (cyc z (V x) 3 * cyc z (V x) 4) = cyc z (V x) 1 ^ 2 ∧
      t * (cyc z (V x) 2 ^ 4 - cyc z (V x) 1 ^ 2 * cyc z (V x) 4 * cyc z (V x) 2 + cyc z (V x) 1 * cyc z (V x) 4 ^ 3) =
        cyc z (V x) 2 ^ 4 ∧
      t * cyc z (V x) 3 ^ 4 =
        -(cyc z (V x) 3 ^ 4 + cyc z (V x) 1 ^ 3 * cyc z (V x) 4 - cyc z (V x) 1 * cyc z (V x) 4 ^ 2 * cyc z (V x) 3) ∧
      t * cyc z (V x) 4 ^ 3 = cyc z (V x) 2 ^ 2 * cyc z (V x) 3 := fun x => by
    by_cases h : cyc z (V x) 2 ≠ 0 ∨ cyc z (V x) 3 ≠ 0 ∨ cyc z (V x) 4 ≠ 0
    · obtain ⟨q1, q2, q3, q4, q5, q6⟩ := quotients_eq (hq (hVz x)) (hc (hVz x))
      by_cases h4 : cyc z (V x) 4 = 0
      · by_cases h3 : cyc z (V x) 3 = 0
        · have hD := den_ne_zero (hq (hVz x)) (hc (hVz x)) (by simpa [h3, h4] using h)
          refine ⟨_ / _, fun _ => ⟨?_, div_mul_cancel₀ (cyc z (V x) 2 ^ 4) hD, ?_, ?_⟩⟩ <;> rw [div_mul_eq_mul_div, div_eq_iff hD]
          · exact q1.symm
          · exact q4
          · exact q5
        · have hD := pow_ne_zero 4 h3
          refine ⟨_ / _, fun _ => ⟨?_, ?_, div_mul_cancel₀ (-(cyc z (V x) 3 ^ 4 + cyc z (V x) 1 ^ 3 * cyc z (V x) 4 -
            cyc z (V x) 1 * cyc z (V x) 4 ^ 2 * cyc z (V x) 3)) hD, ?_⟩⟩ <;> rw [div_mul_eq_mul_div, div_eq_iff hD]
          · exact q2.symm
          · exact q4.symm
          · exact q6
      · have hD := pow_ne_zero 3 h4
        refine ⟨_ / _, fun _ => ⟨?_, ?_, ?_, div_mul_cancel₀ (cyc z (V x) 2 ^ 2 * cyc z (V x) 3) hD⟩⟩ <;>
          rw [div_mul_eq_mul_div, div_eq_iff hD]
        · exact q3.symm
        · exact q5.symm
        · exact q6.symm
    · exact ⟨0, fun h' => absurd h' h⟩
  choose f hf using hex
  refine isConnected_of_function bringFamily_homogeneous (fun _ => finrank_tangent_bring) x₁ f (fun x hx l hl => ?_) fun c => ?_
  · have hsc : ∀ y : zeros (Set.range bringFamily), y.1 l l ≠ 0 → V y l ≠ 0 ∧ ∀ i, cyc z (V y) i = V y l * cyc z (aff l y) i := fun y hy =>
      ⟨(aff_of_proj hy (hV0 y) (hVp y)).1, fun i => by rw [← cyc_smul, ← (aff_of_proj hy (hV0 y) (hVp y)).2]⟩
    have hca : ∀ i, Continuous fun v : Fin 5 → ℂ => cyc z v i := fun i => by
      fin_cases i <;> simp only [cyc, Fin.isValue] <;> fun_prop
    have han : ∀ i v, AnalyticAt ℂ (fun v : Fin 5 → ℂ => cyc z v i) v := fun i v => by
      have h1 : ∀ i, AnalyticAt ℂ (fun v : Fin 5 → ℂ => v i) v := fun i =>
        (ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin 5 => ℂ) i).analyticAt v
      have h2 : ∀ a b d e : ℂ, AnalyticAt ℂ (fun v : Fin 5 → ℂ => v 0 + v 1 * a + v 2 * b + v 3 * d + v 4 * e) v := fun a b d e =>
        ((((h1 0).add ((h1 1).mul analyticAt_const)).add ((h1 2).mul analyticAt_const)).add ((h1 3).mul analyticAt_const)).add
          ((h1 4).mul analyticAt_const)
      fin_cases i
      · exact (((h1 0).add (h1 1)).add (h1 2)).add (h1 3) |>.add (h1 4)
      all_goals exact h2 _ _ _ _
    have hev : ∀ i, cyc z (V x) i ≠ 0 → cyc z (aff l x) i ≠ 0 ∧ ∀ᶠ y in 𝓝 x, y.1 l l ≠ 0 ∧ cyc z (aff l y) i ≠ 0 := fun i hi => by
      have h1 : cyc z (aff l x) i ≠ 0 := fun h0 => hi (by rw [(hsc x hl).2, h0, mul_zero])
      have h2 : ContinuousAt (aff l) x := (continuousOn_aff l).continuousAt ((isOpen_coord l).mem_nhds hl)
      exact ⟨h1, ((isOpen_coord l).eventually_mem hl).and
        ((ContinuousAt.comp (f := aff l) (hca i).continuousAt h2).eventually_ne h1)⟩
    by_cases h4 : cyc z (V x) 4 = 0
    · by_cases h3 : cyc z (V x) 3 = 0
      · have h2 : cyc z (V x) 2 ≠ 0 := by simpa [h3, h4] using hne x hx
        obtain ⟨h5, h6⟩ := hev 2 h2
        refine ⟨fun v => cyc z v 2 ^ 4 / (cyc z v 2 ^ 4 - cyc z v 1 ^ 2 * cyc z v 4 * cyc z v 2 + cyc z v 1 * cyc z v 4 ^ 3), ?_, ?_⟩
        · refine ((han 2 _).pow 4).div ((((han 2 _).pow 4).sub ((((han 1 _).pow 2).mul (han 4 _)).mul (han 2 _))).add
            ((han 1 _).mul ((han 4 _).pow 3))) ?_
          exact den_ne_zero (hq fun j => (aff_spec hI hl).1 _ ⟨j, rfl⟩) (hc fun j => (aff_spec hI hl).1 _ ⟨j, rfl⟩) h5
        · refine h6.mono fun y hy => ?_
          obtain ⟨h7, h8⟩ := hsc y hy.1
          have h9 := (hf y (.inl (by rw [h8]; exact mul_ne_zero h7 hy.2))).2.1
          simp only [h8] at h9
          refine eq_div_of_mul_eq (den_ne_zero (hq fun j => (aff_spec hI hy.1).1 _ ⟨j, rfl⟩)
            (hc fun j => (aff_spec hI hy.1).1 _ ⟨j, rfl⟩) hy.2) (mul_left_cancel₀ (pow_ne_zero 4 h7) ?_)
          linear_combination h9
      · obtain ⟨h5, h6⟩ := hev 3 h3
        refine ⟨fun v => -(cyc z v 3 ^ 4 + cyc z v 1 ^ 3 * cyc z v 4 - cyc z v 1 * cyc z v 4 ^ 2 * cyc z v 3) / cyc z v 3 ^ 4, ?_, ?_⟩
        · exact ((((han 3 _).pow 4).add (((han 1 _).pow 3).mul (han 4 _))).sub (((han 1 _).mul ((han 4 _).pow 2)).mul (han 3 _))).neg.div
            ((han 3 _).pow 4) (pow_ne_zero 4 h5)
        · refine h6.mono fun y hy => ?_
          obtain ⟨h7, h8⟩ := hsc y hy.1
          have h9 := (hf y (.inr (.inl (by rw [h8]; exact mul_ne_zero h7 hy.2)))).2.2.1
          simp only [h8] at h9
          refine eq_div_of_mul_eq (pow_ne_zero 4 hy.2) (mul_left_cancel₀ (pow_ne_zero 4 h7) ?_)
          linear_combination h9
    · obtain ⟨h5, h6⟩ := hev 4 h4
      refine ⟨fun v => cyc z v 2 ^ 2 * cyc z v 3 / cyc z v 4 ^ 3, ?_, ?_⟩
      · exact (((han 2 _).pow 2).mul (han 3 _)).div ((han 4 _).pow 3) (pow_ne_zero 3 h5)
      · refine h6.mono fun y hy => ?_
        obtain ⟨h7, h8⟩ := hsc y hy.1
        have h9 := (hf y (.inr (.inr (by rw [h8]; exact mul_ne_zero h7 hy.2)))).2.2.2
        simp only [h8] at h9
        refine eq_div_of_mul_eq (pow_ne_zero 3 hy.2) (mul_left_cancel₀ (pow_ne_zero 3 h7) ?_)
        linear_combination h9
  · have hroots : {r : ℂ | (c ^ 3 + c ^ 2) * r ^ 5 = 1 - c}.Finite := by
      by_cases h0 : c ^ 3 + c ^ 2 = 0
      · refine Set.finite_empty.subset fun r hr => ?_
        have h2 : (c ^ 3 + c ^ 2) * r ^ 5 = 1 - c := hr
        have h1 : c = 1 := by linear_combination h2 - r ^ 5 * h0
        rw [h1] at h0
        norm_num at h0
      · have hp : (Polynomial.C (c ^ 3 + c ^ 2) * Polynomial.X ^ 5 - Polynomial.C (1 - c) : Polynomial ℂ) ≠ 0 := fun h => by
          have h1 := congrArg (Polynomial.eval 0) h
          have h2 := congrArg (Polynomial.eval 1) h
          simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
            Polynomial.eval_zero] at h1 h2
          exact h0 (by linear_combination h2 - h1)
        refine (Polynomial.finite_setOf_isRoot hp).subset fun r hr => ?_
        simp only [Polynomial.IsRoot.def, Set.mem_setOf_eq, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
          Polynomial.eval_X]
        exact sub_eq_zero.2 hr
    have hsub : ∀ s : Set (zeros (Set.range bringFamily)), (∀ x ∈ s, ∀ y ∈ s, x = y) → s.Finite := fun s h => Set.Subsingleton.finite h
    have A : ∀ j : Fin 5, {x : zeros (Set.range bringFamily) | cyc z (V x) j ≠ 0 ∧ ∀ i, i ≠ 0 → i ≠ j → cyc z (V x) i = 0}.Finite := fun j => by
      refine hsub _ fun x hx y hy => ?_
      have h : ∀ i, i ≠ 0 → cyc z (V x) i = cyc z (V x) j / cyc z (V y) j * cyc z (V y) i := fun i hi => by
        by_cases hij : i = j
        · rw [hij, div_mul_cancel₀ _ hy.1]
        · rw [hx.2 i hi hij, hy.2 i hi hij, mul_zero]
      exact heq x y _ (h 1 (by decide)) (h 2 (by decide)) (h 3 (by decide)) (h 4 (by decide))
    have B : {x : zeros (Set.range bringFamily) | cyc z (V x) 1 ≠ 0 ∧ c ≠ 0 ∧ cyc z (V x) 3 ≠ 0 ∧
        (c ^ 3 + c ^ 2) * cyc z (V x) 3 ^ 5 = (1 - c) * cyc z (V x) 1 ^ 5 ∧ c * cyc z (V x) 3 ^ 2 * cyc z (V x) 2 = -cyc z (V x) 1 ^ 3 ∧
        c * (cyc z (V x) 3 * cyc z (V x) 4) = cyc z (V x) 1 ^ 2}.Finite := by
      refine Set.Finite.of_finite_image (f := fun x => cyc z (V x) 3 / cyc z (V x) 1) (hroots.subset ?_) ?_
      · rintro _ ⟨x, hx, rfl⟩
        change (c ^ 3 + c ^ 2) * (cyc z (V x) 3 / cyc z (V x) 1) ^ 5 = 1 - c
        rw [div_pow, ← mul_div_assoc, div_eq_iff (pow_ne_zero 5 hx.1)]
        exact hx.2.2.2.1
      · rintro x ⟨x1, x2, x3, -, x5, x6⟩ y ⟨y1, y2, y3, -, y5, y6⟩ h
        have h' : cyc z (V x) 3 / cyc z (V x) 1 = cyc z (V y) 3 / cyc z (V y) 1 := h
        obtain ⟨κ, hκ⟩ : ∃ κ, κ = cyc z (V x) 1 / cyc z (V y) 1 := ⟨_, rfl⟩
        have h1 : cyc z (V x) 1 = κ * cyc z (V y) 1 := by rw [hκ, div_mul_cancel₀ _ y1]
        have h3 : cyc z (V x) 3 = κ * cyc z (V y) 3 := by
          rw [div_eq_div_iff x1 y1] at h'
          rw [hκ, div_mul_eq_mul_div, eq_div_iff y1, h', mul_comm]
        refine heq x y κ h1 (mul_left_cancel₀ (mul_ne_zero x2 (pow_ne_zero 2 x3)) ?_) h3 (mul_left_cancel₀ (mul_ne_zero x2 x3) ?_)
        · rw [x5, h3, h1]
          linear_combination -κ ^ 3 * y5
        · rw [mul_assoc, x6, h3, h1]
          linear_combination -κ ^ 2 * y6
    refine ((((Set.finite_singleton x₁).union (A 2)).union ((A 3).union (A 4))).union B).subset fun x hx => ?_
    by_cases h1 : x = x₁
    · exact .inl (.inl (.inl h1))
    have h2 := hne x h1
    have h3 := (hf x h2).1
    rw [show f x = c from hx] at h3
    rcases fibre (hq (hVz x)) (hc (hVz x)) h2 h3 with ⟨h4, h5⟩ | h5
    · rcases h5 with ⟨h6, h7⟩ | ⟨h6, h7⟩ | ⟨h6, h7⟩
      · refine .inl (.inl (.inr ⟨by simpa [h6, h7] using h2, fun i hi hj => ?_⟩))
        fin_cases i <;> first | exact absurd rfl hi | exact absurd rfl hj | assumption
      · refine .inl (.inr (.inl ⟨by simpa [h6, h7] using h2, fun i hi hj => ?_⟩))
        fin_cases i <;> first | exact absurd rfl hi | exact absurd rfl hj | assumption
      · refine .inl (.inr (.inr ⟨by simpa [h6, h7] using h2, fun i hi hj => ?_⟩))
        fin_cases i <;> first | exact absurd rfl hi | exact absurd rfl hj | assumption
    · exact .inr ⟨h5.1, h5.2.1, h5.2.2.1, h5.2.2.2.1, h5.2.2.2.2, h3⟩

end BringSurface
