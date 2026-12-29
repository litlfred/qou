import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring

/-!
# The atom word meets more shapes than `3A - Z + 1`

Bean `qou-abd7`. The atom word of a nucleus with `Z` protons and `N` neutrons is an element of the
Hecke algebra on `3A` strands. An old claim said that at most `3A - Z + 1` shapes `λ` of size `3A`
have a character that does not vanish on it. This file shows that the claim is false.

At `q = 1` every letter of the word becomes a transposition of neighbours, and the word becomes a
permutation with cycles `3, …, 3, 2, 1`. A character that does not vanish at `q = 1` does not vanish
as a function of `q` (`active_specialise`). The characters of the symmetric group are computed by the
rule of Murnaghan and Nakayama.

* `tritium`, `helium3`, `helium4`: the shapes with a character that does not vanish at `q = 1` number
  18, 18 and 40. The bounds are 9, 8 and 11.
* `bond_identity_deuteron` and the next two: if the bond between nucleons is a word that becomes the
  identity at `q = 1`, the numbers are 10, 26 and 26.
* `deuteron_reflection`: for the deuteron, `q = 1` gives exactly 6, which is the bound. The seventh
  shape is the reflection representation, with a trace that does not vanish at `q = 2`.
* `norm_…`: the sum of the squares of the characters is the order of the centraliser, as it must be.
-/

set_option autoImplicit false

namespace QOU.Observations.AtomWordShapes

/-- Shapes of size `n` with parts at most `m`; the first argument bounds the number of parts. -/
def shapes : ℕ → ℕ → ℕ → List (List ℕ)
  | _, 0, _ => [[]]
  | 0, _ + 1, _ => []
  | f + 1, n + 1, m => ((List.range (min (n + 1) m)).map fun k =>
      (shapes f (n - k) (k + 1)).map (List.cons (k + 1))).flatten

/-- The first-column hook lengths of a shape, padded to `n` rows, as the set of bits of a number. -/
def beads : ℕ → List ℕ → ℕ
  | 0, _ => 0
  | n + 1, [] => 2 ^ n + beads n []
  | n + 1, a :: l => 2 ^ (a + n) + beads n l

/-- `-1` to the number of bits of `b` among `x, …, x + k - 1`. -/
def sign (b x : ℕ) : ℕ → ℤ
  | 0 => 1
  | k + 1 => if b.testBit (x + k) then -sign b x k else sign b x k

/-- The sum over the places `x < k` to which a bead can be lowered by `r`, with the rest given by `f`. -/
def lower (f : ℕ → ℤ) (b r : ℕ) : ℕ → ℤ
  | 0 => 0
  | x + 1 => (if b.testBit (x + r) && !b.testBit x then
      sign b x r * f (b - 2 ^ (x + r) + 2 ^ x) else 0) + lower f b r x

/-- The rule of Murnaghan and Nakayama: a cycle of length `r` lowers one bead by `r` to a free place,
with the sign of the number of beads that it passes. `m` is a bound for the places. -/
def character (m : ℕ) : List ℕ → ℕ → ℤ
  | [], _ => 1
  | r :: μ, b => lower (character m μ) b r m

/-- The characters of all shapes of size `n` on the permutations with cycles `μ`. -/
def row (n : ℕ) (μ : List ℕ) : List ℤ :=
  (shapes n n n).map fun l => character (2 * n) μ (beads n l)

/-- The number of shapes with a character that does not vanish. -/
def active (r : List ℤ) : ℕ := (r.filter fun x => x ≠ 0).length

/-- The bound of the old claim. -/
def bound (Z N : ℕ) : ℕ := 3 * (Z + N) - Z + 1

/-- **A value that does not vanish after a specialisation did not vanish before.** `f` is the
specialisation `q ↦ 1`, or any other homomorphism of rings. -/
theorem active_specialise {ι R S : Type*} [Fintype ι] [CommRing R] [CommRing S] [DecidableEq R]
    [DecidableEq S] (f : R →+* S) (χ : ι → R) :
    (Finset.univ.filter fun i => f (χ i) ≠ 0).card ≤ (Finset.univ.filter fun i => χ i ≠ 0).card := by
  refine Finset.card_le_card fun i hi => ?_
  rw [Finset.mem_filter] at hi ⊢
  exact ⟨hi.1, fun h => hi.2 (by rw [h, map_zero])⟩

theorem count_shapes : (shapes 6 6 6).length = 11 ∧ (shapes 9 9 9).length = 30 ∧
    (shapes 12 12 12).length = 77 := by decide +kernel

/-! ### The word with crossings between the nucleons -/

theorem norm_three : ((row 9 [3, 3, 2, 1]).map fun x => x ^ 2).sum = 36 := by decide +kernel

theorem norm_four : ((row 12 [3, 3, 3, 2, 1]).map fun x => x ^ 2).sum = 324 := by decide +kernel

theorem deuteron_at_one : active (row 6 [3, 2, 1]) = 6 ∧ bound 1 1 = 6 := by decide +kernel

theorem tritium : active (row 9 [3, 3, 2, 1]) = 18 ∧ bound 1 2 = 9 := by decide +kernel

theorem helium3 : active (row 9 [3, 3, 2, 1]) = 18 ∧ bound 2 1 = 8 := by decide +kernel

theorem helium4 : active (row 12 [3, 3, 3, 2, 1]) = 40 ∧ bound 2 2 = 11 := by decide +kernel

/-! ### The word with a bond that is the identity at `q = 1` -/

theorem bond_identity_deuteron : active (row 6 [2, 2, 1, 1]) = 10 ∧ bound 1 1 = 6 := by
  decide +kernel

theorem bond_identity_tritium : active (row 9 [2, 2, 2, 1, 1, 1]) = 26 ∧ bound 1 2 = 9 := by
  decide +kernel

theorem bond_identity_helium3 : active (row 9 [2, 2, 2, 1, 1, 1]) = 26 ∧ bound 2 1 = 8 := by
  decide +kernel

/-! ### The deuteron, in the reflection representation -/

section Reflection

/-- Five coordinates. -/
@[ext] structure Five (R : Type*) where
  a : R
  b : R
  c : R
  d : R
  e : R

variable {R : Type*} [CommRing R]

/-- The crossing `i` times `q`, with `v = q²`: coordinate `i` becomes `-xᵢ + v xᵢ₋₁ + xᵢ₊₁`, and the
others are multiplied by `v`. -/
def crossing (v : R) : ℕ → Five R → Five R
  | 0, x => ⟨-x.a + x.b, v * x.b, v * x.c, v * x.d, v * x.e⟩
  | 1, x => ⟨v * x.a, v * x.a - x.b + x.c, v * x.c, v * x.d, v * x.e⟩
  | 2, x => ⟨v * x.a, v * x.b, v * x.b - x.c + x.d, v * x.d, v * x.e⟩
  | 3, x => ⟨v * x.a, v * x.b, v * x.c, v * x.c - x.d + x.e, v * x.e⟩
  | _, x => ⟨v * x.a, v * x.b, v * x.c, v * x.d, v * x.d - x.e⟩

/-- `m` times the crossing minus `k` times the identity, for `l = (i, m, k)`. -/
def letter (v : R) (l : ℕ × R × R) (x : Five R) : Five R :=
  let y := crossing v l.1 x
  ⟨l.2.1 * y.a - l.2.2 * x.a, l.2.1 * y.b - l.2.2 * x.b, l.2.1 * y.c - l.2.2 * x.c,
    l.2.1 * y.d - l.2.2 * x.d, l.2.1 * y.e - l.2.2 * x.e⟩

/-- The quadratic relation `S² = (v - 1) S + v`, that is `σ² = (q - q⁻¹) σ + 1` for `S = q σ`. -/
theorem crossing_sq (v : R) (i : ℕ) (hi : i < 5) (x : Five R) :
    crossing v i (crossing v i x) = letter v (i, v - 1, -v) x := by
  interval_cases i <;> ext <;> simp only [crossing, letter] <;> ring

/-- The braid relation for neighbours. -/
theorem crossing_braid (v : R) (i : ℕ) (hi : i < 4) (x : Five R) :
    crossing v i (crossing v (i + 1) (crossing v i x)) =
      crossing v (i + 1) (crossing v i (crossing v (i + 1) x)) := by
  interval_cases i <;> ext <;> simp only [crossing] <;> ring

/-- Crossings that are not neighbours commute. -/
theorem crossing_comm (v : R) (i j : ℕ) (hj : j < 5) (hij : i + 1 < j) (x : Five R) :
    crossing v i (crossing v j x) = crossing v j (crossing v i x) := by
  have hi : i < 4 := by omega
  interval_cases i <;> interval_cases j <;> first | omega | (ext <;> simp only [crossing] <;> ring)

/-- The trace of a product of letters, the last letter acting first. -/
def trace (v : R) (w : List (ℕ × R × R)) : R :=
  (w.foldr (letter v) ⟨1, 0, 0, 0, 0⟩).a + (w.foldr (letter v) ⟨0, 1, 0, 0, 0⟩).b +
    (w.foldr (letter v) ⟨0, 0, 1, 0, 0⟩).c + (w.foldr (letter v) ⟨0, 0, 0, 1, 0⟩).d +
    (w.foldr (letter v) ⟨0, 0, 0, 0, 1⟩).e

/-- The deuteron word at `q = 2`, so `v = 4`, with denominators cleared. A crossing is `S`, an inverse
one is `S - 3`, an averaged one is `2 S - 3`, and the crossing between proton and neutron is
`64 S - 81`, because its shift is `-(q - q⁻¹)(1/2 - δ/4)` with `δ = (q - 1)² (1 - q⁻⁴) / 3`. -/
def deuteronWord : List (ℕ × ℤ × ℤ) :=
  [(0, 1, 0), (1, 1, 3), (0, 1, 0), (1, 1, 3), (0, 1, 0), (1, 1, 3), (0, 1, 0), (0, 2, 3), (1, 2, 3),
    (0, 1, 0), (0, 1, 0), (2, 64, 81),
    (3, 1, 0), (4, 1, 3), (3, 1, 0), (4, 1, 3), (3, 1, 0), (4, 1, 3), (3, 2, 3), (3, 2, 3), (4, 1, 3),
    (3, 1, 0), (3, 1, 0)]

/-- **The reflection representation sees the deuteron.** -/
theorem deuteron_reflection : trace 4 deuteronWord = 57112434508800 := by decide +kernel

/-- Its shape `(5, 1)` is not among the six of `deuteron_at_one`, so the deuteron meets at least
seven. -/
theorem reflection_at_one : character 12 [3, 2, 1] (beads 6 [5, 1]) = 0 := by decide +kernel

end Reflection

end QOU.Observations.AtomWordShapes
