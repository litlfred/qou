import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.PushVFDotPullPot

/-!
# `KhesinHelicityR3`, step 22 of 25: `helicity_pushVF_pullPot`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 helicity_pushVF_pullPot
-/

namespace QOU.FluidDynamics.KhesinHelicityR3

open MeasureTheory

/-- The helicity pairing `H(ξ, A) = ∫_{ℝ³} ξ ⬝ᵥ A`. When `curl A = ξ` this is Khesin's
`∫ ω_ξ ∧ d⁻¹ω_ξ` (Def. 2.1) in coordinates. -/
noncomputable def helicity (ξ A : E3 → E3) : ℝ := ∫ y, ξ y ⬝ᵥ A y

/-- **Helicity is invariant under volume-preserving diffeomorphisms**, with the potential
transported along: `H(φ_* ξ, (φ⁻¹)^* A) = H(ξ, A)`. No integrability hypothesis is needed (both
sides are Bochner integrals, related by the change-of-variables formula).

Cited result: helicity03mmj#theorem:2.2 (part; missing:
manifolds other than R^3) (coordinate case, transported potential) -/
theorem helicity_pushVF_pullPot (φ : VolDiffeo) (ξ A : E3 → E3) :
    helicity (φ.pushVF ξ) (φ.pullPot A) = helicity ξ A := by
  unfold helicity
  simp_rw [φ.pushVF_dot_pullPot]
  have himg : φ.toFun '' Set.univ = Set.univ :=
    Set.image_univ_of_surjective fun y => ⟨φ.invFun y, φ.right_inv y⟩
  have hcv := integral_image_eq_integral_abs_det_fderiv_smul (volume : Measure E3)
    MeasurableSet.univ (f := φ.toFun) (f' := fderiv ℝ φ.toFun)
    (fun x _ => (φ.differentiable_toFun x).hasFDerivAt.hasFDerivWithinAt)
    (Function.LeftInverse.injective φ.left_inv).injOn
    (fun y => ξ (φ.invFun y) ⬝ᵥ A (φ.invFun y))
  rw [himg, Measure.restrict_univ] at hcv
  rw [hcv]
  simp [φ.det_one, φ.left_inv]

end QOU.FluidDynamics.KhesinHelicityR3
