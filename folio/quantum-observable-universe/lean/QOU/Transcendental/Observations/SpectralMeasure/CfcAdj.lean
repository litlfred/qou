import QOU.Observations.CoulombFormAlgebra
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Basic
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# SpectralMeasure: `cfc_adj`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 cfc_adj
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `ν` is the spectral measure of `K` at the vector `x`. -/
structure IsSpectral (K : V →L[ℂ] V) (x : V) (ν : Measure ℝ) : Prop where
  finite : IsFiniteMeasure ν
  bounded : ∃ M : ℝ, ∀ᵐ s ∂ν, |s| ≤ M
  integral_eq : ∀ f : ℝ → ℝ, Continuous f → ∫ s, f s ∂ν = (⟪x, cfc f K x⟫).re

theorem cfc_adj (f : ℝ → ℝ) (u v : V) : ⟪(cfc f K : V →L[ℂ] V) u, v⟫ = ⟪u, cfc f K v⟫ := by
  have h : IsSelfAdjoint (cfc f K) := cfc_predicate f K
  exact h.isSymmetric u v

end QOU.Transcendental.Observations.SpectralMeasure
