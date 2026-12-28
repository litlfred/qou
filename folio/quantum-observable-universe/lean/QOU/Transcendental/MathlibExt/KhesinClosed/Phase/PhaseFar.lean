import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.AbsMonoFieldDotLe

/-!
# The circle map of a closed curve in `ℝ³`: `phase_far`

One step towards `phase_const`; see `Phase.lean`.

Archimedean step: T2 phase_far
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- **Far from the curve the circle map is near `1`.** -/
theorem phase_far {a : ℝ} {η : ℝ → E3} (h : ClosedCurve a η) {ρ B : ℝ} (hB0 : 0 ≤ B)
    (hρ : ∀ t ∈ Icc 0 a, nrm (η t) ≤ ρ)
    (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 a), nrm (deriv η t) ≤ B) {x : E3} (hx : ρ < nrm x) :
    ∃ c : ℝ, |c| ≤ B * a / (nrm x - ρ) ∧ phase a η x = Circle.exp c := by
  have hρ0 : 0 ≤ ρ := (nrm_nonneg _).trans (hρ 0 ⟨le_rfl, h.nonneg⟩)
  have hx0 : 0 < nrm x := hρ0.trans_lt hx
  let N : E3 := (nrm x)⁻¹ • x
  have hN : N ⬝ᵥ N = 1 := by
    simp only [N, smul_dotProduct, dotProduct_smul, smul_eq_mul]
    rw [← nrm_sq]
    field_simp
  have hN1 : nrm N = 1 := by
    have := nrm_sq N
    rw [hN] at this
    exact (pow_eq_one_iff_of_nonneg (nrm_nonneg _) two_ne_zero).1 this
  have hNx : N ⬝ᵥ x = nrm x := by
    simp only [N, smul_dotProduct, smul_eq_mul]
    rw [← nrm_sq]
    field_simp
  have hd : ∀ t ∈ Icc 0 a, nrm x - ρ ≤ N ⬝ᵥ (x - η t) := fun t ht => by
    rw [dotProduct_sub, hNx]
    have h1 := (le_abs_self _).trans (abs_dot_le N (η t))
    rw [hN1, one_mul] at h1
    linarith [hρ t ht]
  have hr : ∀ t ∈ Icc 0 a, nrm x - ρ ≤ nrm (x - η t) := fun t ht => by
    have h1 := (le_abs_self _).trans (abs_dot_le N (x - η t))
    rw [hN1, one_mul] at h1
    exact (hd t ht).trans h1
  have hp : 0 < nrm x - ρ := sub_pos.2 hx
  have hV : x ∈ V N a η := fun t ht => by
    change 0 < nrm (x - η t) + N ⬝ᵥ (x - η t)
    linarith [hd t ht, hr t ht]
  refine ⟨cpot N a η x / 2, ?_, phase_eq h hN hV⟩
  have h1 : ‖cpot N a η x‖ ≤ B / (nrm x - ρ) * a := by
    have h2 := norm_setIntegral_le_of_norm_le_const_ae (μ := volume) (s := Ioc 0 a)
      (f := fun t => monoField N (x - η t) ⬝ᵥ deriv η t) (C := B / (nrm x - ρ))
      measure_Ioc_lt_top (by
        filter_upwards [hB, ae_restrict_mem measurableSet_Ioc] with t ht hta
        have hta := Ioc_subset_Icc_self hta
        refine (abs_monoField_dot_le hN (hp.trans_le (hr t hta)) (hp.le.trans (hd t hta))
          _).trans ?_
        exact div_le_div₀ hB0 ht hp (hr t hta))
    rwa [measureReal_def, Real.volume_Ioc, sub_zero, ENNReal.toReal_ofReal h.nonneg] at h2
  rw [Real.norm_eq_abs] at h1
  rw [abs_div, abs_two]
  have h3 : B * a / (nrm x - ρ) = B / (nrm x - ρ) * a := by ring
  rw [h3]
  linarith [abs_nonneg (cpot N a η x)]

end MathlibExt.KhesinClosed
