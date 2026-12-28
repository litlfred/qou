import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# A logarithm that changes by an additive character

Archimedean step: T1 exists_equivariant_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex

/-- **An equivariant logarithm.** A group acts freely, and a function without zeros changes under `g` by the factor `exp (m g)`, up to sign. Then it has,
up to sign, a logarithm that changes by `m g`. -/
theorem exists_equivariant_log {G X : Type*} [Group G] [MulAction G X] (hfree : ∀ (g : G) (a : X), g • a = a → g = 1) {m : G → ℂ}
    (hm : ∀ g g', m (g * g') = m g + m g') {f : X → ℂ} (h0 : ∀ a, f a ≠ 0) (hf : ∀ g a, f (g • a) ^ 2 = exp (2 * m g) * f a ^ 2) :
    ∃ C : X → ℂ, (∀ a, exp (2 * C a) = f a ^ 2) ∧ ∀ g a, C (g • a) = C a + m g := by
  let r : X → X := fun a => (Quotient.mk (MulAction.orbitRel G X) a).out
  have hr : ∀ a, ∃ g : G, g • r a = a := fun a => (MulAction.orbitRel G X).symm (Quotient.mk_out (s := MulAction.orbitRel G X) a)
  choose t ht using hr
  have hrg : ∀ (g : G) a, r (g • a) = r a := fun g a => congrArg Quotient.out (Quotient.sound (s := MulAction.orbitRel G X) ⟨g, rfl⟩)
  refine ⟨fun a => log (f (r a)) + m (t a), fun a => ?_, fun g a => ?_⟩
  · have := hf (t a) (r a)
    rw [ht] at this
    rw [this, mul_add, exp_add, two_mul (log _), exp_add, exp_log (h0 _)]; ring
  · have e : t (g • a) = g * t a := by
      have h1 : (g * t a)⁻¹ • t (g • a) • r a = r a := by rw [← hrg g a, ht, mul_inv_rev, mul_smul, inv_smul_smul, hrg, inv_smul_eq_iff, ht]
      rw [← mul_smul] at h1
      exact (inv_mul_eq_one.1 (hfree _ _ h1)).symm
    show log (f (r (g • a))) + m (t (g • a)) = _
    rw [hrg, e, hm]; ring

end QOU.HyperbolicVolume.Neumann
