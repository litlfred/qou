import QOU.Transcendental.FluidDynamics.RightFields.RightDeriv
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.RingTheory.Derivation.Basic

/-!
# The Lie algebra acts by derivations on the functions of the quotient

`rightField h x` is the derivation `f ↦ (m ↦ f'(m)(m x))` of `smoothInv h`, and `[x, y] = x y − y x`
goes to the commutator: `D_x D_y f (m) = f''(m)(m x, m y) + f'(m)(m x y)`, and the second derivative is
symmetric.

Archimedean step: T3 rightField_comm   symmetry of the second derivative
-/

namespace QOU.FluidDynamics.RightFields
open Set Topology
open scoped ContDiff
noncomputable section
variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]
variable {U Γ : Set 𝔸}

/-- `f ↦ (m ↦ f'(m)(m x))` as a derivation of the smooth invariant functions. -/
def rightField (h : IsActionDomain U Γ) (x : 𝔸) : Derivation ℝ (smoothInv h) (smoothInv h) :=
  Derivation.mk'
    { toFun := fun f => ⟨rightDeriv x f, rightDeriv_mem x f.2⟩
      map_add' := fun f g => Subtype.ext <| funext fun m => by
        change fderiv ℝ (ext0 (f.1 + g.1)) m (m * x) = _
        rw [(ext0_eventuallyEq h (F := ext0 f.1 + ext0 g.1) (fun a => by
          simp only [Pi.add_apply, ext0, Subtype.val_injective.extend_apply]) m).fderiv_eq, fderiv_add ((f.2.1.contDiffAt (h.isOpen.mem_nhds m.2)).differentiableAt (by simp)) ((g.2.1.contDiffAt (h.isOpen.mem_nhds m.2)).differentiableAt (by simp))]
        rfl
      map_smul' := fun r f => Subtype.ext <| funext fun m => by
        change fderiv ℝ (ext0 (r • f.1)) m (m * x) = _
        rw [(ext0_eventuallyEq h (F := r • ext0 f.1) (fun a => by
          simp only [Pi.smul_apply, ext0, Subtype.val_injective.extend_apply]) m).fderiv_eq, fderiv_const_smul ((f.2.1.contDiffAt (h.isOpen.mem_nhds m.2)).differentiableAt (by simp))]
        rfl }
    fun f g => Subtype.ext <| funext fun m => by
      change fderiv ℝ (ext0 (f.1 * g.1)) m (m * x) = f.1 m * fderiv ℝ (ext0 g.1) m (m * x) +
        g.1 m * fderiv ℝ (ext0 f.1) m (m * x)
      rw [(ext0_eventuallyEq h (F := ext0 f.1 * ext0 g.1) (fun a => by
        simp only [Pi.mul_apply, ext0, Subtype.val_injective.extend_apply]) m).fderiv_eq, fderiv_mul ((f.2.1.contDiffAt (h.isOpen.mem_nhds m.2)).differentiableAt (by simp)) ((g.2.1.contDiffAt (h.isOpen.mem_nhds m.2)).differentiableAt (by simp))]
      simp [ext0]

/-- `[D_x, D_y] = D_{xy − yx}`. -/
theorem rightField_comm (h : IsActionDomain U Γ) (x y : 𝔸) (f : smoothInv h) :
    rightField h x (rightField h y f) - rightField h y (rightField h x f) =
      rightField h (x * y - y * x) f := by
  refine Subtype.ext <| funext fun m => ?_
  have hm := h.isOpen.mem_nhds m.2
  have key : ∀ x y : 𝔸, fderiv ℝ (ext0 (rightDeriv y f.1)) m (m * x) =
      fderiv ℝ (fderiv ℝ (ext0 f.1)) m (m * x) (m * y) + fderiv ℝ (ext0 f.1) m (m * x * y) := by
    intro x y
    have e0 : ext0 (rightDeriv y f.1) =ᶠ[𝓝 (m : 𝔸)] fun a => fderiv ℝ (ext0 f.1) a (a * y) :=
      ext0_eventuallyEq h (F := fun a => fderiv ℝ (ext0 f.1) a (a * y)) (fun _ => rfl) m
    rw [e0.fderiv_eq]
    have d1 : HasFDerivAt (fderiv ℝ (ext0 f.1)) _ (m : 𝔸) :=
      (((f.2.1.fderiv_of_isOpen h.isOpen (m := ∞) (by simp)).contDiffAt hm).differentiableAt
        (by simp)).hasFDerivAt
    have d2 : HasFDerivAt (fun a : 𝔸 => a * y) _ (m : 𝔸) :=
      ((ContinuousLinearMap.mul ℝ 𝔸).flip y).hasFDerivAt
    rw [(d1.clm_apply d2).fderiv]
    simp [add_comm]
  have sym := (f.2.1.contDiffAt hm).isSymmSndFDerivAt (by simpa using (WithTop.coe_le_coe.2 le_top : ((2 : ℕ∞) : WithTop ℕ∞) ≤ ∞)) (m * x) (m * y)
  change fderiv ℝ (ext0 (rightDeriv y f.1)) m (m * x) - fderiv ℝ (ext0 (rightDeriv x f.1)) m (m * y) =
    fderiv ℝ (ext0 f.1) m (m * (x * y - y * x))
  rw [key, key, sym, mul_sub, map_sub, mul_assoc, mul_assoc]
  ring

end
end QOU.FluidDynamics.RightFields
