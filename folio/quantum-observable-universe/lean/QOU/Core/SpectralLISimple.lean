import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Algebra.Rat

/-!
# Spectral linear independence implies simple spectrum

Moved out of `QOU.Transcendental.Zeta.SpectralLinearIndependence` by the per-theorem strangler
(names and namespace unchanged). The spectral parameters are data (a family of reals); the
only fact used is that `ℚ`-linear independence of a family makes it injective.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence

/-- Spectral linear independence of a family of spectral parameters. -/
def SpectralLI {ι : Type*} (r : ι → ℝ) : Prop := LinearIndependent ℚ r

/-- Simple spectrum: distinct labels give distinct spectral parameters. -/
def SimpleSpectrum {ι : Type*} (r : ι → ℝ) : Prop := Function.Injective r

/-- Linear independence implies simplicity. -/
theorem SpectralLI.simpleSpectrum {ι : Type*} {r : ι → ℝ} (h : SpectralLI r) :
    SimpleSpectrum r := LinearIndependent.injective h

/-- **Maass spectral LI** (conjecture): the spectral parameters `r_j` (eigenvalue
`1/4 + r_j²`) of the Maass cusp forms on `SL₂(ℤ)\ℍ`, listed with multiplicity, are linearly
independent over `ℚ`. Stated for the parameter sequence as data, since Mathlib has no
Laplacian on the modular surface. Open. -/
def MaassSpectralLI (r : ℕ → ℝ) : Prop := SpectralLI r

/-- **Maass simple spectrum** (Cartier; Sarnak): the cusp spectrum of `SL₂(ℤ)\ℍ` is simple.
Stated for the parameter sequence as data. Open. -/
def MaassSimpleSpectrum (r : ℕ → ℝ) : Prop := SimpleSpectrum r

theorem MaassSpectralLI.simple {r : ℕ → ℝ} (h : MaassSpectralLI r) : MaassSimpleSpectrum r :=
  SpectralLI.simpleSpectrum h

end QOU.Transcendental.Zeta.SpectralLinearIndependence
