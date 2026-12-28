import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.EvenPeriodicFourZero

/-!
# `hasSum_sq`

A step of `CosineTransform`.

Archimedean step: T2 hasSum_sq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem hasSum_sq {g : ℤ → ℂ} {F : ℕ → ℂ} {S : ℂ} :
    HasSum (fun n : ℕ => sq g n * F n) S ↔ HasSum (fun n : ℕ => g n * F (n * n)) S := by
  have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
  rw [← hi.hasSum_iff]
  · rw [show ((fun n : ℕ => sq g n * F n) ∘ fun n : ℕ => n * n) = fun n : ℕ => g n * F (n * n) from
      funext fun n => by simp [sq_sq]]
  · intro x hx
    have : x.sqrt * x.sqrt ≠ x := fun h => hx ⟨_, h⟩
    simp [sq, this]

end MathlibExt.PartialTheta
