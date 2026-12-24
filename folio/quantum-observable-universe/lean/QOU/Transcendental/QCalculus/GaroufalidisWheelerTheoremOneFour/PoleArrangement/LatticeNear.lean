/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleArrangement.IntNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lattice_near`

The hyperplanes on which the residue series may be singular.

Archimedean step: T3 `lattice_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem lattice_near {f : StateParam ι → ℂ} (hf : Continuous f) {p₀ : StateParam ι} (h : p₀.2.im ≠ 0) :
    ∀ᶠ p in 𝓝 p₀, ∀ m n : ℤ, f p = m + n * p.2 → f p₀ = m + n * p₀.2 := by
  have c1 : ContinuousAt (fun p : StateParam ι => (f p).im / p.2.im) p₀ := ContinuousAt.div (by fun_prop) (by fun_prop) h
  have c2 : ContinuousAt (fun p : StateParam ι => (f p).re - (f p).im / p.2.im * p.2.re) p₀ := by
    refine ContinuousAt.sub (by fun_prop) (c1.mul (by fun_prop))
  have c3 : ContinuousAt (fun p : StateParam ι => p.2.im) p₀ := by fun_prop
  filter_upwards [c1.eventually (int_near _), c2.eventually (int_near _), c3.eventually_ne h] with p h1 h2 h3 m n he
  have e1 : (f p).im = n * p.2.im := by rw [he]; simp
  have e2 : (f p).re = m + n * p.2.re := by rw [he]; simp
  have a1 := h1 n (by rw [e1]; field_simp)
  have a2 := h2 m (by rw [e1, e2]; field_simp; ring)
  rw [a1] at a2
  apply Complex.ext
  · simp; linarith
  · simp; field_simp at a1; linarith

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
