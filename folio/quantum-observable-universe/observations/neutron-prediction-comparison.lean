import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Inverting the beta-stability line

The beta-stability line is `p = A / (2 + c A^{2/3})`. The block reads it backwards:
it fixes the proton number `p` and solves for the mass number `A`. Put `A = s³`, so
that `s` is the nuclear radius in units of the nucleon spacing. The line becomes the
polynomial relation

  `p (2 + c s²) = s³`,

which needs no cube root and makes sense over any ordered commutative ring. The proton
number is strictly increasing along the line, so each proton number has at most one
mass number: the inversion used in the block is well defined.

The comparison with measured neutron numbers is in the block's table and has no Lean.
The Lean that stood here before is in fsh-guts
(`retired-lean/q0-windows-main-2026-12-26/`).

LaTeX label: `rem:neutron-prediction-comparison`
-/

namespace QOU.Archimedean

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `(p, s³)` lies on the beta-stability line with coefficient `c`. -/
def OnStabilityLine (c p s : R) : Prop := p * (2 + c * s ^ 2) = s ^ 3

/-- **The proton number increases along the beta-stability line.** A larger nucleus on
the line has more protons, for every non-negative coefficient `c`: the Coulomb term
slows the growth of `p` but never reverses it. -/
theorem stability_line_strictMono {c p p' s t : R} (hc : 0 ≤ c) (hs : 0 ≤ s) (hst : s < t)
    (h : OnStabilityLine c p s) (h' : OnStabilityLine c p' t) : p < p' := by
  unfold OnStabilityLine at h h'
  have ht : 0 < t := lt_of_le_of_lt hs hst
  have hA : 0 < 2 + c * s ^ 2 := by positivity
  have hB : 0 < 2 + c * t ^ 2 := by positivity
  have hd : 0 < t - s := sub_pos.mpr hst
  have hq : 0 < t ^ 2 + t * s + s ^ 2 := by positivity
  have hkey : (p' - p) * ((2 + c * s ^ 2) * (2 + c * t ^ 2))
      = (t - s) * (2 * (t ^ 2 + t * s + s ^ 2) + c * (s ^ 2 * t ^ 2)) := by
    linear_combination (2 + c * s ^ 2) * h' - (2 + c * t ^ 2) * h
  have hpos : 0 < (p' - p) * ((2 + c * s ^ 2) * (2 + c * t ^ 2)) := by
    rw [hkey]; positivity
  exact sub_pos.mp ((mul_pos_iff_of_pos_right (mul_pos hA hB)).mp hpos)

/-- **A proton number determines the mass number.** Two points of the line with the same
proton number coincide, so the fixed point `A* = p (2 + c A*^{2/3})` is unique. -/
theorem stability_line_mass_unique {c p s t : R} (hc : 0 ≤ c) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (h : OnStabilityLine c p s) (h' : OnStabilityLine c p t) : s = t := by
  rcases lt_trichotomy s t with hlt | heq | hgt
  · exact absurd (stability_line_strictMono hc hs hlt h h') (lt_irrefl p)
  · exact heq
  · exact absurd (stability_line_strictMono hc ht hgt h' h) (lt_irrefl p)

end QOU.Archimedean
