import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs

/-!
# The circle around a regular curve has the linking number one: `exists_axes`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `exists_axes`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- The axes: `N` is a unit vector, so that the line through `x₀` in the direction `N` does not meet the curve again. -/
lemma exists_axes {ξ : ℝ → E3} (hξ : ClosedCurve 1 ξ) (x₀ : E3) {T : E3} (hT : T ≠ 0) :
    ∃ N M : E3, N ⬝ᵥ N = 1 ∧ 0 < det3 T N M ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ c : ℝ, x₀ - ξ s = c • N → c = 0 := by
  have cO : Continuous fun v : E3 => cr T v := by
    unfold cr
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp <;> fun_prop
  have oO : IsOpen {v : E3 | cr T v ≠ 0} := isOpen_ne_fun cO continuous_const
  have nO : {v : E3 | cr T v ≠ 0}.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, eq_empty_iff_forall_notMem] at h
    have h0 := not_not.1 (h ![1, 0, 0])
    have h1 := not_not.1 (h ![0, 1, 0])
    refine hT (funext fun i => ?_)
    have a1 := congrFun h0 1
    have a2 := congrFun h0 2
    have b2 := congrFun h1 2
    simp [cr] at a1 a2 b2
    fin_cases i
    · exact b2
    · exact a2
    · exact a1
  obtain ⟨L, hL, hLO⟩ := (hξ.dense_compl_cone x₀).exists_mem_open oO nO
  have L0 : L ≠ 0 := by rintro rfl; exact hLO (by ext i; fin_cases i <;> simp [cr])
  have np := nrm_pos_of_ne L0
  let N := (nrm L)⁻¹ • L
  have LN : L = nrm L • N := by simp only [N, smul_smul, mul_inv_cancel₀ np.ne', one_smul]
  refine ⟨N, cr T N, ?_, ?_, fun s hs c hc => ?_⟩
  · simp only [N]
    rw [smul_dotProduct, dotProduct_smul, ← nrm_sq, smul_eq_mul, smul_eq_mul]
    field_simp
  · rw [det3_cr]
    have h : cr T N ≠ 0 := fun e => hLO (by
      rw [LN]
      ext i
      have := congrFun e i
      fin_cases i <;> simp [cr] at this ⊢ <;> linear_combination nrm L * this)
    by_contra hn
    refine h (funext fun i => ?_)
    have p0 := sq_nonneg (cr T N 0)
    have p1 := sq_nonneg (cr T N 1)
    have p2 := sq_nonneg (cr T N 2)
    fin_cases i
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 0 ^ 2 = 0; linarith)
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 1 ^ 2 = 0; linarith)
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by show cr T N 2 ^ 2 = 0; linarith)
  · by_contra hc0
    refine hL ⟨(nrm L * c⁻¹, s), ⟨mem_univ _, hs⟩, ?_⟩
    show (nrm L * c⁻¹) • (x₀ - ξ s) = L
    rw [hc, smul_smul, mul_assoc, inv_mul_cancel₀ hc0, mul_one, ← LN]

end QOU.TripleLinking
