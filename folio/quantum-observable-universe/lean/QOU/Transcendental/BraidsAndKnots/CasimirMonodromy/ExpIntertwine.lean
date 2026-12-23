import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpForm
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Exponentials of intertwined operators

If `L x = y L` for operators `x` on `V` and `y` on `W`, then `L exp(x) = exp(y) L`.

Archimedean step: T3 `exp_intertwine`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance] finNormedRing finNormedAlgebra finCompleteSpace

theorem exp_intertwine {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W]
    [FiniteDimensional ℂ W] {L : V →ₗ[ℂ] W} {x : Module.End ℂ V} {y : Module.End ℂ W} (h : L ∘ₗ x = y ∘ₗ L) :
    L ∘ₗ (NormedSpace.exp ℂ x : Module.End ℂ V) = (NormedSpace.exp ℂ y : Module.End ℂ W) ∘ₗ L := by
  refine LinearMap.ext fun f => ?_
  rw [← sub_eq_zero, ← Module.forall_dual_apply_eq_zero_iff ℂ]
  intro φ
  have hp : ∀ r : ℕ, ∀ v, L ((x ^ r) v) = (y ^ r) (L v) := fun r => by
    induction r with
    | zero => exact fun _ => rfl
    | succ r ih =>
      intro v
      rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih]
      exact congrArg _ (LinearMap.congr_fun h v)
  let F : Module.End ℂ V →ₗ[ℂ] ℂ := φ ∘ₗ L ∘ₗ LinearMap.applyₗ f
  let G : Module.End ℂ W →ₗ[ℂ] ℂ := φ ∘ₗ LinearMap.applyₗ (L f)
  have h1 := hasSum_exp_form F x
  have h2 := hasSum_exp_form G y
  have e : ∀ r : ℕ, F ((r.factorial : ℂ)⁻¹ • x ^ r) = G ((r.factorial : ℂ)⁻¹ • y ^ r) := fun r => by
    rw [map_smul, map_smul]
    exact congrArg (fun v => _ • φ v) (hp r f)
  rw [map_sub, sub_eq_zero]
  exact h1.unique (by simpa only [e] using h2)

end KZHolonomy
