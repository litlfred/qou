import QOU.Transcendental.SolovayKitaev.TangentExp.DetOfEigenbasis

/-!
# exists exp eq of det eq one

**A unitary operator of determinant one is the exponential of a skew operator of trace zero.**

One step of `TangentExp.lean`.

Archimedean step: T3 `exists_exp_eq_of_det_eq_one`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- **A unitary operator of determinant one is the exponential of a skew operator of trace
zero.** -/
theorem exists_exp_eq_of_det_eq_one [CompleteSpace E] {u : E →L[ℂ] E}
    (hu : u ∈ unitary (E →L[ℂ] E)) (hdet : LinearMap.det (u : E →ₗ[ℂ] E) = 1) :
    ∃ X : E →L[ℂ] E, star X = -X ∧ LinearMap.trace ℂ E (X : E →ₗ[ℂ] E) = 0 ∧
      NormedSpace.exp ℂ X = u := by
  obtain ⟨b, θ, hb⟩ := exists_eigenbasis hu
  have hdet' := det_of_eigenbasis b hb
  rw [hdet, ← Complex.exp_sum, eq_comm, Complex.exp_eq_one_iff] at hdet'
  obtain ⟨k, hk⟩ := hdet'
  -- take the multiple of `2 π` off one angle
  obtain ⟨η, h1, h2⟩ : ∃ η : Fin (Module.finrank ℂ E) → ℝ, ∑ i, η i = 0 ∧
      ∀ i, Complex.exp (Complex.I * η i) = Complex.exp (Complex.I * θ i) := by
    have hsum : ∑ i, θ i = k * (2 * Real.pi) := by
      have h3 : Complex.I * ((∑ i, θ i : ℝ) : ℂ) = Complex.I * ((k * (2 * Real.pi) : ℝ) : ℂ) := by
        push_cast; rw [Finset.mul_sum, hk]; ring
      exact_mod_cast mul_left_cancel₀ Complex.I_ne_zero h3
    rcases isEmpty_or_nonempty (Fin (Module.finrank ℂ E)) with h | ⟨⟨i₀⟩⟩
    · exact ⟨θ, by simp, fun _ => rfl⟩
    · refine ⟨fun i => θ i - if i = i₀ then k * (2 * Real.pi) else 0, ?_, fun i => ?_⟩
      · rw [Finset.sum_sub_distrib, hsum]; simp
      · dsimp only
        split_ifs
        · rw [Complex.exp_eq_exp_iff_exists_int]
          exact ⟨-k, by push_cast; ring⟩
        · rw [sub_zero]
  obtain ⟨X, hs, ht, hXb⟩ := exists_skew b η
  refine ⟨X, hs, by rw [ht, h1]; simp, ?_⟩
  refine ContinuousLinearMap.coe_injective (b.toBasis.ext fun i => ?_)
  rw [OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe, ContinuousLinearMap.coe_coe,
    exp_apply_eigenvector X (hXb i), hb, h2]

end Operators

end QOU.InformationTheory
