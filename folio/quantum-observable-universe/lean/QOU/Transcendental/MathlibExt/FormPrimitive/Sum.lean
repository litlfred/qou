/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# Primitives along a map, for a linear combination of forms

Archimedean step: T2 `IsPrimAlong.sum`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]
  {f : Z → X}

theorem IsPrimAlong.sum {n : ℕ} {ω : Fin n → ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
    {G : Fin n → Z → ℂ} (h : ∀ j, IsPrimAlong (ω j) f (G j)) (a : Fin n → ℂ) :
    IsPrimAlong (∑ j, a j • ω j) f fun z => ∑ j, a j * G j z := by
  induction n with
  | zero =>
    refine fun z => ⟨fun _ => 0, Eventually.of_forall fun x => ?_, Eventually.of_forall fun w => ?_⟩
    · exact hasMFDerivAt_const (0 : ℂ) x
    · simp
  | succ n ih =>
    have h1 := (ih (fun j => h j.succ) fun j => a j.succ).lin (h 0) 1 (a 0)
    simp only [Fin.sum_univ_succ]
    have e1 : (a 0 • ω 0 + ∑ j : Fin n, a j.succ • ω j.succ) =
        (1 : ℂ) • (∑ j : Fin n, a j.succ • ω j.succ) + a 0 • ω 0 := by rw [one_smul, add_comm]
    have e2 : (fun z => a 0 * G 0 z + ∑ j : Fin n, a j.succ * G j.succ z) =
        fun z => 1 * (∑ j : Fin n, a j.succ * G j.succ z) + a 0 * G 0 z := by funext z; ring
    rw [e1, e2]
    exact h1

end MathlibExt.FormPrimitive
