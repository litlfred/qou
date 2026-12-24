import QOU.Transcendental.SolovayKitaev.TangentExp.AbsLeTwoMulNorm

/-!
# Exponentials of tangent directions, and unitaries of determinant one

A closed subgroup of the unitary group contains the exponentials of its tangent directions
(`exists_mem_eq_exp`). A unitary operator of determinant one on a finite-dimensional space is the
exponential of a skew operator of trace zero (`exists_exp_eq_of_det_eq_one`): the angles of its
eigenvalues add up to a multiple of `2 π`, and this multiple can be taken off one of the angles.

Archimedean step: T3 `exists_skew_near_one`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- **A unitary operator of determinant one near the identity** differs from the identity by a skew
operator of trace zero, up to an error of second order. -/
theorem exists_skew_near_one [CompleteSpace E] {u : E →L[ℂ] E} (hu : u ∈ unitary (E →L[ℂ] E))
    (hdet : LinearMap.det (u : E →ₗ[ℂ] E) = 1) (hn : (Module.finrank ℂ E + 2) * ‖u - 1‖ ≤ 1) :
    ∃ X : E →L[ℂ] E, star X = -X ∧ LinearMap.trace ℂ E (X : E →ₗ[ℂ] E) = 0 ∧
      ‖X‖ ≤ 2 * ‖u - 1‖ ∧ ‖u - 1 - X‖ ≤ 4 * ‖u - 1‖ ^ 2 := by
  obtain ⟨b, θ, hb⟩ := exists_eigenbasis hu
  set s := ‖u - 1‖ with hs
  have hs0 : 0 ≤ s := norm_nonneg _
  set η : Fin (Module.finrank ℂ E) → ℝ := fun i => (Complex.exp (Complex.I * θ i)).arg with hη
  have hη' : ∀ i, Complex.exp (Complex.I * η i) = Complex.exp (Complex.I * θ i) := fun i => by
    have h := Complex.norm_mul_exp_arg_mul_I (Complex.exp (Complex.I * θ i))
    rw [show ‖Complex.exp (Complex.I * θ i)‖ = 1 by rw [mul_comm]; exact Complex.norm_exp_ofReal_mul_I _,
      Complex.ofReal_one, one_mul] at h
    rw [mul_comm, hη]; exact h
  have hb' : ∀ i, u (b i) = Complex.exp (Complex.I * η i) • b i := fun i => by rw [hη', hb]
  have hsmall : ∀ i, |η i| ≤ 2 * s := by
    intro i
    refine (abs_le_two_mul_norm (Complex.abs_arg_le_pi _)).trans ?_
    have h1 : (u - 1) (b i) = (Complex.exp (Complex.I * η i) - 1) • b i := by
      rw [ContinuousLinearMap.sub_apply, hb', sub_smul, one_smul]; rfl
    have h2 := (u - 1).le_opNorm (b i)
    rw [h1, norm_smul, b.norm_eq_one, mul_one, mul_one] at h2
    linarith
  have hsum : ∑ i, η i = 0 := by
    have hdet' := det_of_eigenbasis b hb'
    rw [hdet, ← Complex.exp_sum, eq_comm, Complex.exp_eq_one_iff] at hdet'
    obtain ⟨k, hk⟩ := hdet'
    have h3 : ∑ i, η i = k * (2 * Real.pi) := by
      have h3 : Complex.I * ((∑ i, η i : ℝ) : ℂ) = Complex.I * ((k * (2 * Real.pi) : ℝ) : ℂ) := by
        push_cast; rw [Finset.mul_sum, hk]; ring
      exact_mod_cast mul_left_cancel₀ Complex.I_ne_zero h3
    have h4 : |∑ i, η i| ≤ 2 := by
      calc |∑ i, η i| ≤ ∑ i, |η i| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _i : Fin (Module.finrank ℂ E), 2 * s := Finset.sum_le_sum fun i _ => hsmall i
        _ = Module.finrank ℂ E * (2 * s) := by simp
        _ ≤ 2 := by nlinarith
    have hk0 : k = 0 := by
      by_contra hk0
      have h5 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hk0
      rw [h3, abs_mul, abs_of_pos (by positivity : 0 < 2 * Real.pi)] at h4
      nlinarith [Real.pi_gt_three]
    rw [h3, hk0]; simp
  obtain ⟨X, h1, h2, hXb⟩ := exists_skew b η
  have hn1 : ∀ i, ‖Complex.I * (η i : ℂ)‖ ≤ 2 * s := fun i => by
    rw [norm_mul, Complex.norm_I, one_mul, Complex.norm_real]; exact hsmall i
  refine ⟨X, h1, by rw [h2, hsum]; simp, norm_le_of_eigenbasis b hXb (by positivity) hn1,
    norm_le_of_eigenbasis b (z := fun i => Complex.exp (Complex.I * η i) - 1 - Complex.I * η i)
      (fun i => ?_) (by positivity) fun i => ?_⟩
  · rw [ContinuousLinearMap.sub_apply, ContinuousLinearMap.sub_apply, hb', hXb, sub_smul, sub_smul,
      one_smul]; rfl
  · have h3 : 2 * s ≤ 1 := by
      have : (0 : ℝ) ≤ Module.finrank ℂ E := Nat.cast_nonneg _
      nlinarith
    calc _ ≤ ‖Complex.I * (η i : ℂ)‖ ^ 2 := Complex.norm_exp_sub_one_sub_id_le ((hn1 i).trans h3)
      _ ≤ (2 * s) ^ 2 := by have := hn1 i; gcongr
      _ = _ := by ring

end Operators

end QOU.InformationTheory
