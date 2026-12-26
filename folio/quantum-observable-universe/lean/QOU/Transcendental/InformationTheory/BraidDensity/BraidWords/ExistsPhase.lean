import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords.ExistsBlock

/-!
# exists phase

Every unitary operator becomes an operator of determinant one after multiplication by a phase.

One step of `BraidWords.lean`.

Archimedean step: T3 `exists_phase`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

universe u

section Encode

/-- Every unitary operator becomes an operator of determinant one after multiplication by a phase. -/
theorem exists_phase {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W]
    [FiniteDimensional ℂ W] [CompleteSpace W] {g₀ : W →L[ℂ] W} (hg₀u : g₀ ∈ unitary (W →L[ℂ] W)) :
    ∃ z : ℂ, z • g₀ ∈ unitary (W →L[ℂ] W) ∧ LinearMap.det ((z • g₀ : W →L[ℂ] W) : W →ₗ[ℂ] W) = 1 ∧
      ‖z‖ = 1 := by
  obtain ⟨b, θ, hb⟩ := exists_eigenbasis hg₀u
  have hdet := det_of_eigenbasis b hb
  set φ : ℝ := -(∑ i, θ i) / Module.finrank ℂ W with hφ
  set z := Complex.exp (Complex.I * φ) with hz
  have hz1 : ‖z‖ = 1 := by rw [hz, mul_comm]; exact Complex.norm_exp_ofReal_mul_I _
  have hzz : star z * z = 1 := by
    rw [Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq, hz1]; simp
  refine ⟨z, ?_, ?_, hz1⟩
  · obtain ⟨u1, u2⟩ := unitary.mem_iff.1 hg₀u
    refine unitary.mem_iff.2 ⟨?_, ?_⟩
    · rw [star_smul, smul_mul_smul_comm, hzz, u1, one_smul]
    · rw [star_smul, smul_mul_smul_comm, mul_comm, hzz, u2, one_smul]
  · have e : ((z • g₀ : W →L[ℂ] W) : W →ₗ[ℂ] W) = z • (g₀ : W →ₗ[ℂ] W) := rfl
    rw [e, LinearMap.det_smul, hdet, ← Complex.exp_sum, hz, ← Complex.exp_nat_mul, ← Complex.exp_add]
    rcases Nat.eq_zero_or_pos (Module.finrank ℂ W) with h0 | h0
    · have : IsEmpty (Fin (Module.finrank ℂ W)) := by rw [h0]; infer_instance
      simp [h0]
    · have h1 : (Module.finrank ℂ W : ℂ) ≠ 0 := by exact_mod_cast h0.ne'
      rw [← Complex.exp_zero]; congr 1
      rw [hφ, ← mul_sum]; push_cast; field_simp; ring

end Encode

end QOU.PathTower
