import QOU.Transcendental.MassTheory.GaussMassLatticeTheta.JacobiThetaIMul

/-!
# `GaussMassLatticeTheta`, step 2 of 9: `thetaR_inv`

Split from `QOU.Transcendental.MassTheory.GaussMassLatticeTheta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GaussMassLatticeTheta.lean`.

Archimedean step: T3 thetaR_inv
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace GaussMassLatticeTheta
open Real Complex

/-- **Poisson / Jacobi.** `θ(1/s) = √s · θ(s)` for `s > 0`. -/
theorem thetaR_inv (s : ℝ) (hs : 0 < s) : thetaR (1 / s) = Real.sqrt s * thetaR s := by
  let τ : UpperHalfPlane := ⟨I * s, by simp [hs]⟩
  have h := jacobiTheta_S_smul τ
  have hS : ((ModularGroup.S • τ : UpperHalfPlane) : ℂ) = I * ((1 / s : ℝ) : ℂ) := by
    rw [UpperHalfPlane.modular_S_smul]
    simp only [τ, UpperHalfPlane.coe_mk]
    have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
    have hI : (I : ℂ) * I = -1 := I_mul_I
    show (-(I * (s : ℂ)))⁻¹ = I * ((1 / s : ℝ) : ℂ)
    push_cast
    rw [inv_neg, mul_inv, Complex.inv_I]
    field_simp
  rw [hS, jacobiTheta_I_mul] at h
  have hτ : ((τ : UpperHalfPlane) : ℂ) = I * s := rfl
  rw [hτ, jacobiTheta_I_mul] at h
  have hm : (-I * (I * (s : ℂ))) = (s : ℂ) := by ring_nf; rw [I_sq]; ring
  rw [hm, show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl,
    ← Complex.ofReal_cpow hs.le] at h
  rw [Real.sqrt_eq_rpow]
  exact_mod_cast h

end GaussMassLatticeTheta
end QOU.Archimedean
