import QOU.Transcendental.FluidDynamics.RightFields.SmoothInvariant
import Mathlib.Analysis.Calculus.FDeriv.Mul

/-!
# Left-invariant fields act on functions of the quotient

The field `m ↦ m x` on `U ⊆ 𝔸` is invariant under left multiplications. So the derivative
`m ↦ f'(m)(m x)` of a `Γ`-invariant smooth function is `Γ`-invariant and smooth: the field descends to
the quotient.

Archimedean step: T3 rightDeriv_mem   chain rule for `m ↦ γ m`
-/

namespace QOU.FluidDynamics.RightFields
open Set Topology
open scoped ContDiff
noncomputable section
variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]
variable {U Γ : Set 𝔸} {h : IsActionDomain U Γ}

/-- The derivative of `f` at `m` in the direction `m x`. -/
def rightDeriv (x : 𝔸) (f : U → ℝ) (m : U) : ℝ := fderiv ℝ (ext0 f) m (m * x)

/-- **Descent.** The derivative along a left-invariant field is again smooth and `Γ`-invariant. -/
theorem rightDeriv_mem (x : 𝔸) {f : U → ℝ} (hf : f ∈ smoothInv h) : rightDeriv x f ∈ smoothInv h := by
  refine ⟨?_, fun γ hγ m => ?_⟩
  · refine ((hf.1.fderiv_of_isOpen h.isOpen (m := ∞) (by simp)).clm_apply
      (contDiffOn_id.mul contDiffOn_const)).congr fun m hm => Subtype.val_injective.extend_apply (rightDeriv x f) 0 (⟨m, hm⟩ : U)
  · have e : ext0 f =ᶠ[𝓝 (m : 𝔸)] fun a => ext0 f (γ * a) :=
      ext0_eventuallyEq h (fun a => by
        rw [← hf.2 γ hγ a]; exact (Subtype.val_injective.extend_apply f 0 ⟨γ * a, h.mul_mem γ hγ a a.2⟩).symm) m
    have d : HasFDerivAt (ext0 f) (fderiv ℝ (ext0 f) (γ * m)) (γ * m) :=
      ((hf.1.contDiffAt (h.isOpen.mem_nhds (h.mul_mem γ hγ m m.2))).differentiableAt (by simp)).hasFDerivAt
    have d2 := d.comp (m : 𝔸) ((ContinuousLinearMap.mul ℝ 𝔸 γ).hasFDerivAt (x := (m : 𝔸)))
    have := e.fderiv_eq.trans d2.fderiv
    simp only [rightDeriv, this]
    simp [mul_assoc]

end
end QOU.FluidDynamics.RightFields
