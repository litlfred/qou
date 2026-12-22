import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# The weight of an unbonded contact is `1/[2]²` of a bond (Jones' relation)

Bean `qou-h1e0`, lead 10 of the 2026-12-19 derivation-gap ranking. Preregistration
`computations/probes/unbonded_contact_jones/PREREGISTRATION.md`.

Port rule P1 (one strand pair per bond) saturates each strand of a bulk nucleon with one bond, so an
unbonded contact joins two strands `b`, `c` that are already bonded, `a – b` and `c – d`. In the planar
order `a, b, c, d` the two bonds are the Temperley–Lieb generators `e₁`, `e₃` and the contact is `e₂`.
Using only `e₁² = δ e₁`, `e₃² = δ e₃`, `e₁ e₃ = e₃ e₁` and `e₃ e₂ e₃ = e₃`, with `P = e₁ e₃`:

* `unbonded_compression`: `P e₂ P = δ • P`;
* `bonded_compression`: `P e₁ P = δ³ • P`;
* `bonded_eq_delta_sq_unbonded`: `δ² • (P e₂ P) = P e₁ P`.

So in the state of the saturated bonds an unbonded contact carries `δ⁻²` of what a bond carries, the
Jones index relation `f_i f_{i±1} f_i = δ⁻² f_i` (Jones 1983). With `δ = [2]` this is `1/[2]²`. Generic
ring, no division, no measured value.

**What is not derived.** That the binding of a contact is proportional to this compressed expectation
(an energy reading), that the bonded fraction of an edge is production's cap (A1, Conditional), and that
FCC contacts are planar in the sense used here (crossed chords are checked numerically in the probe, not
here). Nothing is wired.
-/

namespace QOU.Nuclear.UnbondedContactJonesWeight

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- An unbonded contact `e₂` between two saturated bonds `e₁`, `e₃` compresses to `δ • P`, `P = e₁ e₃`. -/
theorem unbonded_compression {d : R} {e1 e2 e3 : A}
    (h11 : e1 * e1 = d • e1) (h13 : e1 * e3 = e3 * e1) (h323 : e3 * e2 * e3 = e3) :
    e1 * e3 * e2 * (e1 * e3) = d • (e1 * e3) := by
  calc e1 * e3 * e2 * (e1 * e3) = e1 * e3 * e2 * (e3 * e1) := by rw [h13]
    _ = e1 * (e3 * e2 * e3) * e1 := by noncomm_ring
    _ = e1 * (e3 * e1) := by rw [h323, mul_assoc]
    _ = e1 * e1 * e3 := by rw [← h13, mul_assoc]
    _ = d • (e1 * e3) := by rw [h11, smul_mul_assoc]

/-- `P e₁ = δ • P` for `P = e₁ e₃`. -/
theorem bond_absorbs {d : R} {e1 e3 : A}
    (h11 : e1 * e1 = d • e1) (h13 : e1 * e3 = e3 * e1) :
    e1 * e3 * e1 = d • (e1 * e3) := by
  calc e1 * e3 * e1 = e1 * (e3 * e1) := mul_assoc _ _ _
    _ = e1 * e1 * e3 := by rw [← h13, mul_assoc]
    _ = d • (e1 * e3) := by rw [h11, smul_mul_assoc]

/-- `P P = δ² • P` for `P = e₁ e₃`. -/
theorem pair_sq {d : R} {e1 e3 : A}
    (h11 : e1 * e1 = d • e1) (h33 : e3 * e3 = d • e3) (h13 : e1 * e3 = e3 * e1) :
    e1 * e3 * (e1 * e3) = d ^ 2 • (e1 * e3) := by
  calc e1 * e3 * (e1 * e3) = e1 * (e3 * e1) * e3 := by noncomm_ring
    _ = e1 * e1 * (e3 * e3) := by rw [← h13]; noncomm_ring
    _ = d ^ 2 • (e1 * e3) := by
      rw [h11, h33, smul_mul_assoc, mul_smul_comm, smul_smul, sq]

/-- A bonded contact `e₁` compresses to `δ³ • P`. -/
theorem bonded_compression {d : R} {e1 e3 : A}
    (h11 : e1 * e1 = d • e1) (h33 : e3 * e3 = d • e3) (h13 : e1 * e3 = e3 * e1) :
    e1 * e3 * e1 * (e1 * e3) = d ^ 3 • (e1 * e3) := by
  rw [bond_absorbs h11 h13, smul_mul_assoc, pair_sq h11 h33 h13, smul_smul]
  congr 1
  ring

/-- The ratio, division-free: `δ² • (P e₂ P) = P e₁ P`. An unbonded contact carries `δ⁻²` of a bond. -/
theorem bonded_eq_delta_sq_unbonded {d : R} {e1 e2 e3 : A}
    (h11 : e1 * e1 = d • e1) (h33 : e3 * e3 = d • e3) (h13 : e1 * e3 = e3 * e1)
    (h323 : e3 * e2 * e3 = e3) :
    d ^ 2 • (e1 * e3 * e2 * (e1 * e3)) = e1 * e3 * e1 * (e1 * e3) := by
  rw [unbonded_compression h11 h13 h323, bonded_compression h11 h33 h13, smul_smul]
  congr 1
  ring

end QOU.Nuclear.UnbondedContactJonesWeight
