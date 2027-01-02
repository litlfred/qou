import QOU.Transcendental.Observations.CoulombSpectrum.AtomLevel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombSpectrum: `atom_nonneg`

One archimedean statement of `QOU.Transcendental.Observations.CoulombSpectrum`.

Archimedean step: T3 atom_nonneg
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

/-- **The continuum**: no single energy `E ≥ 0` has weight. -/
theorem atom_nonneg (hκ : κ ≠ 0) (hβ : 0 < β) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ)
    {E : ℝ} (hE : 0 ≤ E) : μ.real {E} = 0 := by
  have := h.atom E (by positivity) 0 (by simp) fun e' he' => by
    rw [no_level hκ hβ.le hE he', inner_zero_left]
  simpa using this

end QOU.Transcendental.Observations.CoulombSpectrum
