import MathlibExt.LatticePairing
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import QOU.Transcendental.MathlibExt.LatticeGreen.IntegralMFourier
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol

/-!
# Definitions for the long-distance theorem of the lattice Green function

The shifted frequency, the symbol and its quadratic part, the jump part on the torus, and the heat kernels
of the walk and of the Gaussian.

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι]

/-- The factor `e^{-2π e·η}`. -/
noncomputable def tilt (η : ι → ℝ) (e : ι → ℤ) : ℂ := Complex.exp (-(2 * Real.pi * dot e η : ℝ))

/-- The jump part of the symbol at the shifted frequency. -/
noncomputable def jump (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (η : ι → ℝ) :
    C(UnitAddTorus ι, ℂ) := ∑ e ∈ S, ((w e : ℂ) * tilt η e) • mFourier e

/-- `2π e·(k + i η)`. -/
noncomputable def freq (e : ι → ℤ) (k η : ι → ℝ) : ℂ :=
  ((2 * π * dot e k : ℝ) : ℂ) + ((2 * π * dot e η : ℝ) : ℂ) * Complex.I

/-- The symbol at the frequency `k + i η`. -/
noncomputable def latticeSym (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) : ℂ :=
  ∑ e ∈ S, (w e : ℂ) * (1 - Complex.exp (freq e k η * Complex.I))

/-- The quadratic part of the symbol at the frequency `k + i η`. -/
noncomputable def gaussSym (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (k η : ι → ℝ) : ℂ :=
  ∑ e ∈ S, (w e : ℂ) * (freq e k η ^ 2 / 2)

/-- The character `e^{2π i v·k}`. -/
noncomputable def chi (v : ι → ℤ) (k : ι → ℝ) : ℂ :=
  Complex.exp ((2 * π * dot v k : ℝ) * Complex.I)

/-- The heat kernel of the continuous problem. -/
noncomputable def gaussHeat (T U : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) (t : ℝ) (v : ι → ℤ) : ℝ :=
  |LinearMap.det T|⁻¹ * ((4 * π * t) ^ (-(Fintype.card ι / 2 : ℝ))
    * exp (-(sq (U fun i => (v i : ℝ)) / (4 * t))))

/-- The heat kernel of the walk, as a complex number. -/
noncomputable def latticeHeat (S : Finset (ι → ℤ)) (w : (ι → ℤ) → ℝ) (t : ℝ) (v : ι → ℤ) : ℂ :=
  ∫ x : UnitAddTorus ι, mFourier v x * Complex.exp (-(t * LatticeGreen.symbol S w x))

/-- The fundamental cube. -/
def cube (ι : Type*) : Set (ι → ℝ) := Set.pi univ fun _ => Ioc (-(1 / 2) : ℝ) (-(1 / 2) + 1)

end LatticeGreenDecay
