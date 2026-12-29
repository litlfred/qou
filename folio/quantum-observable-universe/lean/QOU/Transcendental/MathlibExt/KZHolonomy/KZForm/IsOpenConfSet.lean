import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.FlatTransportEqOfEndpoints
import MathlibExt.KZHolonomy.GaudinCommute
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Comp
import QOU.Transcendental.MassTheory.KZHolonomy.ArnoldSumBridge
import QOU.Core.KZLocalMonodromyAlgebra

/-!
# `KZForm`, step 1 of 13: `isOpen_confSet`

Split from `QOU.Transcendental.MathlibExt.KZHolonomy.KZForm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZForm.lean`.

Archimedean step: T1 isOpen_confSet
-/

open Equiv Finset

namespace KZHolonomy

variable {n : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- Configurations of `n` distinct points of `ℂ`. -/
def confSet (n : ℕ) : Set (Fin n → ℂ) := {z | Function.Injective z}

theorem isOpen_confSet (n : ℕ) : IsOpen (confSet n) := by
  have h : confSet n = ⋂ p ∈ {p : Fin n × Fin n | p.1 ≠ p.2}, {z | z p.1 ≠ z p.2} := by
    ext z
    simp only [confSet, Set.mem_setOf_eq, Set.mem_iInter, Function.Injective]
    constructor
    · intro hz p hp h; exact hp (hz h)
    · intro hz a b hab
      by_contra hne
      exact hz (a, b) hne hab
  rw [h]
  exact (Set.toFinite _).isOpen_biInter fun p _ =>
    isOpen_ne_fun (continuous_apply _) (continuous_apply _)

end KZHolonomy
