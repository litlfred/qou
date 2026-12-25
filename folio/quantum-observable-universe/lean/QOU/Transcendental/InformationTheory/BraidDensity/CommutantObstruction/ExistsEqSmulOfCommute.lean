import QOU.Transcendental.InformationTheory.BraidDensity.BraidWords
import HeckeTemperleyLieb.TLSpinChainMarkovTrace

/-!
# exists eq smul of commute

An operator that commutes with the special unitary group maps every vector to a multiple of
itself.

One step of `CommutantObstruction.lean`.

Archimedean step: T3 `exists_eq_smul_of_commute`
-/

namespace QOU.PathTower

open QOU.InformationTheory QOU.MathlibExt.Braid

section Obstruction

variable {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℂ W] [FiniteDimensional ℂ W]
  [CompleteSpace W]

variable (W) in
/-- The special unitary group in the group of invertible operators. -/
def specialUnitary : Subgroup (W →L[ℂ] W)ˣ where
  carrier := {g | (g : W →L[ℂ] W) ∈ unitary (W →L[ℂ] W) ∧
    LinearMap.det ((g : W →L[ℂ] W) : W →ₗ[ℂ] W) = 1}
  one_mem' := ⟨one_mem _, LinearMap.det_id⟩
  mul_mem' {g h} hg hh := ⟨mul_mem hg.1 hh.1, by
    have e : ((g * h : (W →L[ℂ] W)ˣ) : W →L[ℂ] W).toLinearMap =
      (g : W →L[ℂ] W).toLinearMap * (h : W →L[ℂ] W).toLinearMap := rfl
    show LinearMap.det ((g * h : (W →L[ℂ] W)ˣ) : W →L[ℂ] W).toLinearMap = 1
    rw [e, map_mul, hg.2, hh.2, mul_one]⟩
  inv_mem' {g} hg := by
    have h1 : ((g⁻¹ : (W →L[ℂ] W)ˣ) : W →L[ℂ] W) = star (g : W →L[ℂ] W) :=
      Units.inv_eq_of_mul_eq_one_right (unitary.mul_star_self_of_mem hg.1)
    refine ⟨by rw [h1]; exact unitary.star_mem hg.1, ?_⟩
    have e : (g : W →L[ℂ] W).toLinearMap * ((g⁻¹ : (W →L[ℂ] W)ˣ) : W →L[ℂ] W).toLinearMap = 1 := by
      have := g.mul_inv
      exact congrArg ContinuousLinearMap.toLinearMap this
    have h2 := congrArg LinearMap.det e
    rw [map_mul, hg.2, one_mul] at h2
    exact h2.trans LinearMap.det_id

/-- An operator that commutes with the special unitary group maps every vector to a multiple of
itself. -/
theorem exists_eq_smul_of_commute {T : W →L[ℂ] W}
    (hT : ∀ g ∈ specialUnitary W, (g : W →L[ℂ] W) * T = T * g) (v : W) : ∃ c : ℂ, T v = c • v := by
  rcases eq_or_ne v 0 with rfl | hv
  · exact ⟨0, by simp⟩
  -- the projection to the line of `v`
  have hn : (inner ℂ v v : ℂ) ≠ 0 := inner_self_ne_zero.2 hv
  set P : W →L[ℂ] W := (inner ℂ v v : ℂ)⁻¹ • (innerSL ℂ v).smulRight v with hP
  have hPv : ∀ w, P w = ((inner ℂ v v : ℂ)⁻¹ * inner ℂ v w) • v := fun w => by
    rw [hP, ContinuousLinearMap.smul_apply, ContinuousLinearMap.smulRight_apply, smul_smul]; rfl
  have hPP : P * P = P := by
    refine ContinuousLinearMap.ext fun w => ?_
    rw [ContinuousLinearMap.mul_apply, hPv w, map_smul, hPv v, inv_mul_cancel₀ hn, one_smul]
  have hPs : star P = P := by
    symm
    refine (ContinuousLinearMap.eq_adjoint_iff _ _).2 fun x y => ?_
    rw [hPv, hPv, inner_smul_left, inner_smul_right, map_mul, map_inv₀, inner_conj_symm,
      inner_conj_symm]
    ring
  have hu : (2 : ℂ) • P - 1 ∈ unitary (W →L[ℂ] W) := by
    have hs : star ((2 : ℂ) • P - 1) = (2 : ℂ) • P - 1 := by
      rw [star_sub, star_smul, hPs, star_one, star_ofNat]
    have h2 : ((2 : ℂ) • P - 1) * ((2 : ℂ) • P - 1) = 1 := by
      simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hPP]; module
    exact unitary.mem_iff.2 ⟨by rw [hs, h2], by rw [hs, h2]⟩
  obtain ⟨z, hz, hd, hz1⟩ := exists_phase hu
  have hz0 : z ≠ 0 := fun h => by rw [h, norm_zero] at hz1; exact zero_ne_one hz1
  have h1 := hT ⟨z • ((2 : ℂ) • P - 1), star (z • ((2 : ℂ) • P - 1)),
    unitary.mul_star_self_of_mem hz, unitary.star_mul_self_of_mem hz⟩ ⟨hz, hd⟩
  have h2 : P * T = T * P := by
    have h3 : (z * 2) • (P * T - T * P) = 0 := by
      have h4 : z • ((2 : ℂ) • P - 1) * T - T * z • ((2 : ℂ) • P - 1) = 0 := sub_eq_zero.2 h1
      simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one] at h4
      rw [← h4]; module
    exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h3).resolve_left (mul_ne_zero hz0 two_ne_zero))
  have h3 := congrArg (fun A : W →L[ℂ] W => A v) h2
  simp only [ContinuousLinearMap.mul_apply] at h3
  rw [hPv, hPv v, inv_mul_cancel₀ hn, one_smul] at h3
  exact ⟨_, h3.symm⟩

end Obstruction

end QOU.PathTower
