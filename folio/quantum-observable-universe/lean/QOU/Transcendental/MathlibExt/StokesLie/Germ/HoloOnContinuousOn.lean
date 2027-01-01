import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.Deriv.ZPow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Topology.Instances.Complex
import QOU.Transcendental.MathlibExt.StokesLie.Pure
import MathlibExt.StokesLie.Bundle

/-!
# Germs of solutions extend to the full preimage of the horizon: `HoloOn.continuousOn`

A step of `Germ`.

Archimedean step: T2 HoloOn.continuousOn
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- `X` is holomorphic on the open set `U` of nonzero complex numbers. -/
def HoloOn (U : Set ℂˣ) (X : ℂˣ → E) : Prop :=
  ∀ z ∈ U, ∃ Y : ℂ → E, DifferentiableAt ℂ Y z ∧ ∀ᶠ w : ℂˣ in 𝓝 z, X w = Y w

theorem HoloOn.continuousOn {U : Set ℂˣ} {X : ℂˣ → E} (h : HoloOn U X) : ContinuousOn X U := by
  intro z hz
  obtain ⟨Y, h1, h2⟩ := h z hz
  have h3 : ContinuousAt (fun w : ℂˣ => Y w) z :=
    ContinuousAt.comp (f := fun w : ℂˣ => (w : ℂ)) h1.continuousAt Units.continuous_val.continuousAt
  exact (h3.congr (h2.mono fun _ h => h.symm)).continuousWithinAt

end MathlibExt.StokesLie
