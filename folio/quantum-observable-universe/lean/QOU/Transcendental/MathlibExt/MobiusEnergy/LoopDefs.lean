import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The Möbius energy of a rectifiable loop

S. Bryson, M. H. Freedman, Z.-X. He and Z. Wang, *Möbius invariance of knot energy*, Bull. Amer. Math. Soc. 28 (1993),
Theorem A: among all rectifiable loops, round circles have the least energy, `4`, and a loop of energy `4` runs once round
a circle.

A rectifiable loop is given in its arc length parameter: a periodic map `γ` with Lipschitz constant `1` (`IsLoop`). There
is no smoothness, the loop may cross itself, and the energy is a number in `[0, ∞]`.

* `IsLoop.four_le_loopEnergy`: the energy is at least `4`.
* `IsLoop.isRoundCircle_of_loopEnergy_eq_four`: at energy `4` the image is a round circle, passed once.
* `loopEnergy_roundCircle`: a round circle has energy `4`.
* `IsClosedCurve.loopEnergy_eq`: for curves of class `C²` and unit speed this is the energy of `MobiusEnergy.Defs`.

The proof compares, for each `t`, the integral of `1/|γ(s)-γ(t)|²` with the length of the curve inverted at `γ(t)`. The
length is at least the distance between the ends, plus the defect in the triangle inequality for three more points. In
terms of `γ` that defect is the defect in Ptolemy's inequality (`ptolemy_eq`). The ends contribute the chord from
`γ(t-δ)` to `γ(t+δ)`, and finite energy forces these chords to have average length `2δ - o(δ²)` along a sequence of `δ`
(`IsLoop.exists_small_defect`). What is left is `4` plus the average of Ptolemy's defect. At energy `4` the defect
vanishes, the inverted curve passes the points of a line in order, and the curve is a circle.

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The integrand of the Möbius energy of a loop of length `ℓ`, in the arc length parameter, with values in `[0, ∞]`. It
is infinite where two parameters give the same point. -/
noncomputable def loopIntegrand (ℓ : ℝ) (γ : ℝ → E) (t s : ℝ) : ℝ≥0∞ :=
  (ENNReal.ofReal (‖γ s - γ t‖ ^ 2))⁻¹ - (ENNReal.ofReal (‖((s - t : ℝ) : AddCircle ℓ)‖ ^ 2))⁻¹

/-- The **Möbius energy of a rectifiable loop** in its arc length parameter, a number in `[0, ∞]`. -/
noncomputable def loopEnergy (ℓ : ℝ) (γ : ℝ → E) : ℝ≥0∞ :=
  ∫⁻ t in Ioc 0 ℓ, ∫⁻ s in Ioc 0 ℓ, loopIntegrand ℓ γ t s

/-- A rectifiable loop of length at most `ℓ`, not assumed simple. Every rectifiable loop has such a parameter, its arc
length. -/
structure IsLoop (ℓ : ℝ) (γ : ℝ → E) : Prop where
  pos : 0 < ℓ
  periodic : Function.Periodic γ ℓ
  lip : LipschitzWith 1 γ

/-- The defect of Ptolemy's inequality for the points `γ t, γ x, γ y, γ z`. -/
noncomputable def ptolemy (γ : ℝ → E) (t x y z : ℝ) : ℝ :=
  ‖γ x - γ y‖ * ‖γ z - γ t‖ + ‖γ y - γ z‖ * ‖γ x - γ t‖ - ‖γ x - γ z‖ * ‖γ y - γ t‖

/-- The round circle of radius `ρ` in its arc length parameter. -/
noncomputable def roundCircle (c e f : E) (ρ t : ℝ) : E := c + (ρ * Real.cos (t / ρ)) • e + (ρ * Real.sin (t / ρ)) • f

end MobiusEnergy
