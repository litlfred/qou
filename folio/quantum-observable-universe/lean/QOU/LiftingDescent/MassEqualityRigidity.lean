import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# When the topological mass splits exactly for every cycle

Bean `tmvac`, `conj:topological-mass`. The mass of a cycle is a trace value `t = Σ_i f_i`, with one
piece `f_i` for the descended part and one for each blow-up centre. Each piece is linear in the
cycle. The conjecture asks for `|Σ_i f_i| = Σ_i |f_i|`.

`QOU.Torsion.mass_decomposition_eq_iff` settles one cycle at a time: equality means that the pieces
share a sign. Here the equality is asked for *every* cycle, that is for every combination `a x + b
y`
of two cycles with coefficients in the ring. This is much stronger.

* `pieces_proportional`: the equality on all combinations of `x` and `y` forces
  `f_i(x) f_j(y) = f_j(x) f_i(y)`. So all the pieces are multiples of one functional.
* `piece_eq_zero`: if one cycle has a non-zero piece `f_i` and `f_j = 0`, then `f_j = 0` on every
  cycle. In particular a cycle that is purely descended, with non-zero trace, forces every transient
  trace to vanish.
* `equality_of_multiples`: conversely, if the pieces are non-negative multiples of one value, the
  equality holds.

An absolute value is any function `v` to an ordered additive group with `v 0 = 0`, `v (-x) = v x`,
the triangle inequality, and `v x + v x = 0` only at `x = 0`.

The last section shows that the equality is not a property of idempotent splittings in general. In
the two-strand Hecke algebra over its base ring, with the trace of left multiplication and the
Markov
conditional expectation as descent, the cycle `T + T⁻¹` has trace `0`, while its descended part is
`(q⁴ + 1)/(q (q² + 1))` up to sign.

Over a commutative ring. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Torsion.MassEqualityRigidity

open Finset

section Rigidity

variable {R S ι : Type*} [CommRing R] [AddCommGroup S] [PartialOrder S] [IsOrderedAddMonoid S]

/-- The properties of an absolute value that the argument uses. -/
structure IsAbs (v : R → S) : Prop where
  zero : v 0 = 0
  neg : ∀ x, v (-x) = v x
  add_le : ∀ x y, v (x + y) ≤ v x + v y
  definite : ∀ x, v x + v x = 0 → x = 0

/-- The usual absolute value of an ordered ring is one. -/
theorem isAbs_abs {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    IsAbs (fun x : K => |x|) where
  zero := abs_zero
  neg := abs_neg
  add_le := abs_add_le
  definite x h := by
    have h0 := abs_nonneg x
    have h' : |x| + |x| = 0 := h
    exact abs_eq_zero.1 (le_antisymm (h' ▸ le_add_of_nonneg_left h0) h0)

theorem IsAbs.sum_le {v : R → S} (hv : IsAbs v) (s : Finset ι) (f : ι → R) :
    v (∑ i ∈ s, f i) ≤ ∑ i ∈ s, v (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [hv.zero]
  | insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha]
    exact (hv.add_le _ _).trans (by gcongr)

/-- Equality for the whole family gives equality for each pair. -/
theorem pair_equality [DecidableEq ι] {v : R → S} (hv : IsAbs v) {s : Finset ι} {f : ι → R}
    (h : v (∑ i ∈ s, f i) = ∑ i ∈ s, v (f i)) {i j : ι} (hi : i ∈ s) (hj : j ∈ s) (hij : i ≠ j) :
    v (f i) + v (f j) ≤ v (f i + f j) := by
  have hj' : j ∈ s.erase i := mem_erase.2 ⟨hij.symm, hj⟩
  rw [← add_sum_erase s _ hi, ← add_sum_erase (s.erase i) _ hj',
    ← add_sum_erase s (fun k => v (f k)) hi, ← add_sum_erase (s.erase i) (fun k => v (f k)) hj',
    ← add_assoc, ← add_assoc] at h
  have h1 := (hv.add_le (f i + f j) (∑ k ∈ (s.erase i).erase j, f k)).trans
    (add_le_add_left (hv.sum_le ((s.erase i).erase j) f) _)
  rw [h] at h1
  exact le_of_add_le_add_right h1

/-- **Rigidity.** Let `p i` and `r i` be the pieces of two cycles `x` and `y`. If the equality holds
for every combination `a x + b y`, the pieces are proportional: `p i * r j = p j * r i`. -/
theorem pieces_proportional [DecidableEq ι] {v : R → S} (hv : IsAbs v) {s : Finset ι} {p r : ι → R}
    (h : ∀ a b : R, v (∑ i ∈ s, (a * p i + b * r i)) = ∑ i ∈ s, v (a * p i + b * r i))
    {i j : ι} (hi : i ∈ s) (hj : j ∈ s) : p i * r j = p j * r i := by
  rcases eq_or_ne i j with rfl | hij
  · rfl
  -- a combination whose `i`-th piece is `D` and whose `j`-th piece is `-D`
  have h1 := pair_equality hv (h (r i + r j) (-(p i + p j))) hi hj hij
  have e1 : (r i + r j) * p i + -(p i + p j) * r i = p i * r j - p j * r i := by ring
  have e2 : (r i + r j) * p j + -(p i + p j) * r j = -(p i * r j - p j * r i) := by ring
  rw [e1, e2, add_neg_cancel, hv.neg, hv.zero] at h1
  have h0 : 0 ≤ v (p i * r j - p j * r i) + v (p i * r j - p j * r i) := by
    have := hv.add_le (p i * r j - p j * r i) (-(p i * r j - p j * r i))
    rwa [add_neg_cancel, hv.neg, hv.zero] at this
  exact sub_eq_zero.1 (hv.definite _ (le_antisymm h1 h0))

/-- **A purely descended cycle kills the transient traces.** If the equality holds for every
combination of `x` and `y`, and `x` has a piece `p i` that is not a zero divisor while `p j = 0`,
then the `j`-th piece of `y` is zero. -/
theorem piece_eq_zero [DecidableEq ι] {v : R → S} (hv : IsAbs v) {s : Finset ι} {p r : ι → R}
    (h : ∀ a b : R, v (∑ i ∈ s, (a * p i + b * r i)) = ∑ i ∈ s, v (a * p i + b * r i))
    {i j : ι} (hi : i ∈ s) (hj : j ∈ s) (hreg : IsLeftRegular (p i)) (h0 : p j = 0) : r j = 0 :=
  hreg (by
    change p i * r j = p i * 0
    rw [pieces_proportional hv h hi hj, h0, zero_mul, mul_zero])

/-- **`prop:topological-mass-proportional`.** Let the equality hold for every combination
`a x + b y` of two cycles. Then their pieces are proportional, and if `x` has a piece that is not a
zero divisor and no `j`-th piece, then `y` has no `j`-th piece either. -/
theorem mass_equality_rigidity [DecidableEq ι] {v : R → S} (hv : IsAbs v) {s : Finset ι}
    {p r : ι → R}
    (h : ∀ a b : R, v (∑ i ∈ s, (a * p i + b * r i)) = ∑ i ∈ s, v (a * p i + b * r i)) :
    (∀ i ∈ s, ∀ j ∈ s, p i * r j = p j * r i) ∧
      ∀ i ∈ s, ∀ j ∈ s, IsLeftRegular (p i) → p j = 0 → r j = 0 :=
  ⟨fun _ hi _ hj => pieces_proportional hv h hi hj,
    fun _ hi _ hj hreg h0 => piece_eq_zero hv h hi hj hreg h0⟩

end Rigidity

section Converse

/-- **Converse.** If every piece is a non-negative multiple of one value, the equality holds. -/
theorem equality_of_multiples {K ι : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (s : Finset ι) (c : ι → K) (hc : ∀ i ∈ s, 0 ≤ c i) (x : K) :
    |∑ i ∈ s, c i * x| = ∑ i ∈ s, |c i * x| := by
  rw [← sum_mul, abs_mul, abs_of_nonneg (sum_nonneg hc), sum_mul]
  exact sum_congr rfl fun i hi => by rw [abs_mul, abs_of_nonneg (hc i hi)]

end Converse

/-! ## The two-strand Hecke algebra: a splitting where the equality fails -/

section Hecke

variable {R : Type*} [CommRing R]

/-- Left multiplication by `a + b T` on the basis `1, T`, when `T² = h T + 1`. -/
theorem left_mul_basis {A : Type*} [Ring A] [Algebra R A] (h a b : R) (T : A)
    (hT : T * T = h • T + 1) :
    (a • (1 : A) + b • T) * 1 = a • 1 + b • T ∧
      (a • (1 : A) + b • T) * T = b • 1 + (a + b * h) • T := by
  constructor
  · rw [mul_one]
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hT, smul_add, smul_smul, add_smul]
    abel

/-- The trace of left multiplication by `a + b T`: the two diagonal coefficients of
`left_mul_basis`. -/
def regTrace (h a b : R) : R := a + (a + b * h)

/-- The descended part: the Markov conditional expectation onto the base ring, `T ↦ z`. -/
def descTrace (z a b : R) : R := a + b * z

/-- **The equality fails for this splitting.** With `q qi = 1`, `h = q − qi` and
`z (q² + 1) = q³`, the cycle `h − 2T = −(T + T⁻¹)` has trace `0`, and its descended part times
`q (q² + 1)` is `−(q⁴ + 1)`. -/
theorem hecke_two_equality_fails {q qi z : R} (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    regTrace (q - qi) (q - qi) (-2) = 0 ∧
      q * (q ^ 2 + 1) * descTrace z (q - qi) (-2) = -(q ^ 4 + 1) := by
  constructor
  · rw [regTrace]; ring
  · rw [descTrace]; linear_combination (-(q ^ 2 + 1)) * hq - 2 * q * hz

/-- So over an ordered ring the mass of this cycle is strictly below the sum of its two parts. -/
theorem hecke_two_strict {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi z : K} (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    |regTrace (q - qi) (q - qi) (-2)| <
      |descTrace z (q - qi) (-2)| +
        |regTrace (q - qi) (q - qi) (-2) - descTrace z (q - qi) (-2)| := by
  obtain ⟨h0, h1⟩ := hecke_two_equality_fails hq hz
  have hne : descTrace z (q - qi) (-2) ≠ 0 := by
    intro h
    rw [h, mul_zero] at h1
    have h4 : 0 ≤ (q ^ 2) ^ 2 := sq_nonneg _
    have h5 : (q ^ 2) ^ 2 + 1 = 0 := by linear_combination h1
    exact (add_pos_of_nonneg_of_pos h4 one_pos).ne' h5
  rw [h0, zero_sub, abs_neg, abs_zero]
  exact add_pos (abs_pos.2 hne) (abs_pos.2 hne)

end Hecke

end QOU.Torsion.MassEqualityRigidity
