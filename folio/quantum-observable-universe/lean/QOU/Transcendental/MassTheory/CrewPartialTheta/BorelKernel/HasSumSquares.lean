import QOU.Transcendental.MassTheory.CrewPartialTheta.LaplaceTerm

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `hasSum_squares`

A step of `BorelKernel`.

Archimedean step: T2 hasSum_squares
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem hasSum_squares {F : ℕ → ℂ} (hF : ∀ n : ℕ, n.sqrt * n.sqrt ≠ n → F n = 0) {S : ℂ} :
    HasSum (fun n : ℕ => F (n * n)) S ↔ HasSum F S := by
  have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
  exact hi.hasSum_iff fun x hx => hF x fun h => hx ⟨_, h⟩

end MathlibExt.PartialTheta
