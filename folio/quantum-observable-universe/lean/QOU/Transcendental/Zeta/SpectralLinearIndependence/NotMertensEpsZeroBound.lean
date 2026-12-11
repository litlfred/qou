import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module
import QOU.Transcendental.Zeta.SpectralLinearIndependence.LogPrimeLinearIndependent
import QOU.Transcendental.Zeta.SpectralLinearIndependence.ZetaZerosLIOrdinates

/-!
# `not_mertensEpsZeroBound`

One link of `QOU.Transcendental.Zeta.SpectralLinearIndependence`:
Linear independence on both sides of the explicit formula.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 not_mertensEpsZeroBound
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- **Ingham's theorem (cited, not formalised).** If the ordinates are `ℚ`-linearly independent
then `limsup M(x)/√x = +∞` and `liminf M(x)/√x = -∞`; in particular the `ε = 0` bound fails.
Ingham proved this under RH; without RH the bound fails by the classical `Ω`-theorem for `M`.
Ref: A. E. Ingham, *On two conjectures in the theory of numbers*, Amer. J. Math. 64 (1942)
313–319; Titchmarsh §14.28. -/
class InghamLI : Prop where
  /-- LI refutes `|M(n)| = O(√n)`. -/
  not_epsZero : ZetaZerosLI → ¬ MertensEpsZeroBound

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

theorem not_mertensEpsZeroBound [InghamLI] (h : ZetaZerosLI) : ¬ MertensEpsZeroBound :=
  InghamLI.not_epsZero h

end QOU.Transcendental.Zeta.SpectralLinearIndependence
