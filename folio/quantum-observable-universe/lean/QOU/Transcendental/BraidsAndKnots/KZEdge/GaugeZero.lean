import QOU.Transcendental.BraidsAndKnots.KZEdge.AnalyticAtΩs

/-!
# `KZEdge`, step 11 of 13: `gauge_zero`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 gauge_zero
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **The gauge step.** If `c` is a unit and, along `(0, δ)`, the `s`-derivative of
`F = H ε^E` satisfies `∂_s F = Ω_s F + F c⁻¹ c'`, then `c' = −c Ω⁰`. -/
theorem gauge_zero (P Q E A B : R) (hE : NonResonant E) (hEP : Commute E P)
    (hEQ : Commute E Q) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1) {c c' : R} (hc : IsUnit c)
    {δ : ℝ} (hδ : 0 < δ)
    (h : ∀ t : ℝ, 0 < t → t < δ →
      cseries (fun k => deriv (coeff E hE (Mt A B) k) s) t * cpowA E t =
        Ωs P Q B s t * F E A B hE s t + F E A B hE s t * (Ring.inverse c * c')) :
    c' = -(c * Ω0 P Q s) := by
  have hsU : (s : ℂ) ∈ U := ofReal_mem_U (Ioo_subset_Icc_self hs)
  obtain ⟨δH, hδH, hHu⟩ := exists_isUnit_hpar E hE (Mt A B) (hC A B) (by norm_num)
    (by norm_num) hθ (hMb A B)
  set D : ℕ → R := fun k => deriv (coeff E hE (Mt A B) k) s with hD
  set W : ℂ → R := fun z => cseries D z + H E A B hE s z * Ω0 P Q s -
    Ωs P Q B s z * H E A B hE s z with hW
  set Uf : ℂ → R := fun z => Ring.inverse (H E A B hE s z) * W z with hUf
  set κ : R := Ring.inverse c * c' + Ω0 P Q s with hκ
  have hH0 : H E A B hE s 0 = 1 := hpar_zero E hE (Mt A B) s
  have hUan : AnalyticAt ℂ Uf 0 := by
    refine analyticAt_inverse_mul (analyticAt_hpar E hE (Mt A B) (hC A B) (by norm_num)
      (by norm_num) hθ (hMb A B) hsU) ?_ (by rw [hH0]; exact isUnit_one)
    exact ((boundedOn_deriv_coeff E hE (Mt A B) (fun j _ => differentiableOn_Mt A B j) (hC A B)
      (by norm_num) (r := 9 / 10) (by norm_num) hθ (hMb A B) (by norm_num : (0 : ℝ) < 1 / 10)
      (closedBall_subset_U hs)).2.add ((analyticAt_hpar E hE (Mt A B) (hC A B) (by norm_num)
      (by norm_num) hθ (hMb A B) hsU).mul analyticAt_const)).sub
      ((analyticAt_Ωs P Q B s).mul (analyticAt_hpar E hE (Mt A B) (hC A B) (by norm_num)
      (by norm_num) hθ (hMb A B) hsU))
  have hconj : ∀ t : ℝ, 0 < t → t < min δ δH →
      Uf t = cpowA E t * κ * cpowA (-E) t := by
    intro t ht htδ
    have htδ1 : t < δ := htδ.trans_le (min_le_left _ _)
    have hHu' : IsUnit (H E A B hE s t) := hHu _ hsU _ (by
      rw [Complex.norm_real, Real.norm_of_nonneg ht.le]; exact htδ.trans_le (min_le_right _ _))
    have hcm : Commute (cpowA E t) (Ω0 P Q s) := commute_cpowA (commute_Ω0 hEP hEQ s) t
    have h1 := h t ht htδ1
    have hWt : W t * cpowA E t = H E A B hE s t * (cpowA E t * κ) := by
      simp only [hW, hκ, F] at h1 ⊢
      rw [sub_mul, add_mul, h1, mul_assoc (H E A B hE s t) (Ω0 P Q s), ← hcm.eq]
      noncomm_ring
    have hWt' : W t = H E A B hE s t * (cpowA E t * κ * cpowA (-E) t) := by
      calc W t = W t * cpowA E t * cpowA (-E) t := by
            rw [mul_assoc, cpowA_mul_cpowA_neg, mul_one]
        _ = _ := by rw [hWt]; simp only [mul_assoc]
    simp only [hUf]
    rw [hWt', ← mul_assoc, Ring.inverse_mul_cancel _ hHu', one_mul]
  have hg := (gauge_const (fun k hk => (hE k hk).1) hUan (lt_min hδ hδH) hconj).1
  have hU0 : Uf 0 = 0 := by
    have hD0 : cseries D 0 = 0 := by
      rw [KZHalfMonodromy.cseries_zero, hD]
      dsimp only
      have : coeff E hE (Mt A B) 0 = fun _ => 1 := funext (coeff_zero E hE (Mt A B))
      rw [this, deriv_const]
    simp only [hUf, hW, hH0, Ωs_zero, hD0, Ring.inverse_one, one_mul, mul_one, zero_add, sub_self]
  rw [hU0] at hg
  have e : Ring.inverse c * c' = -Ω0 P Q s := eq_neg_of_add_eq_zero_left hg
  calc c' = c * (Ring.inverse c * c') := by rw [← mul_assoc, Ring.mul_inverse_cancel _ hc, one_mul]
    _ = -(c * Ω0 P Q s) := by rw [e, mul_neg]

end QOU.KZ.KZEdge
