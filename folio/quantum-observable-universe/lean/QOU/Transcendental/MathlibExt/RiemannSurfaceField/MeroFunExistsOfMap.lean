/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EventuallyCodiscrete

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `exists_ofMap`

Archimedean step: T3 `exists_ofMap`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The germs of meromorphic functions: two functions are equal when they agree off a closed discrete set. -/
def meroSubring : Subring (Germ (codiscrete X) ℂ) where
  carrier := {g | ∃ f : X → ℂ, (∀ p, MeroAt f p) ∧ (f : Germ (codiscrete X) ℂ) = g}
  zero_mem' := ⟨0, fun p => MeromorphicAt.const 0 _, rfl⟩
  one_mem' := ⟨1, fun p => MeromorphicAt.const 1 _, rfl⟩
  add_mem' := by
    rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩
    exact ⟨f + g, fun p => MeromorphicAt.add (hf p) (hg p), rfl⟩
  mul_mem' := by
    rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩
    exact ⟨f * g, fun p => MeromorphicAt.mul (hf p) (hg p), rfl⟩
  neg_mem' := by
    rintro _ ⟨f, hf, rfl⟩
    exact ⟨-f, fun p => MeromorphicAt.neg (hf p), rfl⟩

/-- **The meromorphic functions on the Riemann surface `X`.** -/
def MeroFun : Type _ := meroSubring X

namespace MeroFun

noncomputable instance : CommRing (MeroFun X) := inferInstanceAs (CommRing (meroSubring X))

variable {X}

/-- The meromorphic function given by a map. -/
def ofMap (f : X → ℂ) (hf : ∀ p, MeroAt f p) : MeroFun X := ⟨f, f, hf, rfl⟩

theorem exists_ofMap (g : MeroFun X) : ∃ f hf, ofMap f hf = g := by
  obtain ⟨_, f, hf, rfl⟩ := g
  exact ⟨f, hf, rfl⟩

end MeroFun

end RiemannSurfaceField
