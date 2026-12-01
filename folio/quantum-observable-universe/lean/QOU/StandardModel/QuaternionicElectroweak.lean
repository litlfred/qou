import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.LinearCombination

/-!
# Quaternionic Electroweak Alignment — `SU(2)_L × SU(2)_R` on the Flavor Doublet (`[CommRing R]`)

Algebraic `[CommRing R]` formalization of the unit-quaternion (`normSq = 1`) left/right gauge
actions and the algebraic circle subgroup `c² + s² = 1` in the `i`-plane (`u1YAlg`).
The trigonometric angle parametrization `u1Y (θ : ℝ)` lives in
`QOU.Transcendental.StandardModel.QuaternionicElectroweakReal` (`epic qou-dk7p`).

-- Ref: [leitner2026] rem:tetraplectic-su2-gauge-reading
-/

set_option autoImplicit false

namespace QOU.Tetraplectic

section GenericRing

variable {R : Type*} [CommRing R]

/-- The flavor-doublet space: a single quaternion over `R`. -/
abbrev FlavorDoublet (R : Type*) [CommRing R] := Quaternion R

/-- `SU(2)` realized as the unit quaternions (`normSq q = 1`). -/
def IsSU2 (q : Quaternion R) : Prop := Quaternion.normSq q = 1

/-- Group closure: the product of two unit quaternions is a unit quaternion. -/
theorem mul {g h : Quaternion R} (hg : IsSU2 g) (hh : IsSU2 h) :
    IsSU2 (g * h) := by
  unfold IsSU2 at hg hh ⊢
  rw [map_mul, hg, hh, mul_one]

/-- The identity quaternion lies in `SU(2)`. -/
theorem one : IsSU2 (1 : Quaternion R) := by
  unfold IsSU2
  rw [map_one]

/-- Left gauge action `SU(2)_L`. -/
def su2L (g psi : Quaternion R) : Quaternion R := g * psi

/-- Right gauge action `SU(2)_R`. -/
def su2R (g psi : Quaternion R) : Quaternion R := psi * g

/-- **`SU(2)_L` acts by isometries.** -/
theorem su2L_normSq {g : Quaternion R} (hg : IsSU2 g) (psi : Quaternion R) :
    Quaternion.normSq (su2L g psi) = Quaternion.normSq psi := by
  unfold su2L
  unfold IsSU2 at hg
  rw [map_mul, hg, one_mul]

/-- **`SU(2)_R` acts by isometries.** -/
theorem su2R_normSq {g : Quaternion R} (hg : IsSU2 g) (psi : Quaternion R) :
    Quaternion.normSq (su2R g psi) = Quaternion.normSq psi := by
  unfold su2R
  unfold IsSU2 at hg
  rw [map_mul, hg, mul_one]

/-- **`SU(2)_L × SU(2)_R` commute** — associativity between left and right multiplication. -/
theorem su2L_su2R_commute (gL gR psi : Quaternion R) :
    su2L gL (su2R gR psi) = su2R gR (su2L gL psi) := by
  simp only [su2L, su2R, mul_assoc]

/-- Algebraic `U(1)_Y` element in the `i`-plane over `[CommRing R]` for coordinates `(c, s)`. -/
def u1YAlg (c s : R) : Quaternion R := ⟨c, s, 0, 0⟩

/-- Whenever `(c, s)` lies on the algebraic unit circle `c² + s² = 1`, `u1YAlg c s ∈ SU(2)`. -/
theorem u1YAlg_isSU2 {c s : R} (hcs : c ^ 2 + s ^ 2 = 1) : IsSU2 (u1YAlg c s) := by
  simp only [IsSU2, u1YAlg, Quaternion.normSq_def']
  linear_combination hcs

end GenericRing

end QOU.Tetraplectic
