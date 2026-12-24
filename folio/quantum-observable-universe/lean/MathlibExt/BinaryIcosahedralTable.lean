import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm

/-!
# The 120 icosahedral quaternions in integer coordinates

The binary icosahedral group is described by 120 words in two generators. A quaternion is given by
twice its four coordinates, and `(a, b)` stands for `a + b φ` with `φ ^ 2 = φ + 1`. Each word also
has a permutation of five letters. This file contains the finite checks on this list; the group
itself, over any commutative ring with one half and a golden ratio, is in
`MathlibExt.BinaryIcosahedral`.
-/

set_option autoImplicit false

open Equiv

namespace BinaryIcosahedral

/-! ## Integer coordinates -/

/-- The product of `a + b φ` and `c + d φ`. -/
def zmul (x y : ℤ × ℤ) : ℤ × ℤ := (x.1 * y.1 + x.2 * y.2, x.1 * y.2 + x.2 * y.1 + x.2 * y.2)

/-- Four elements `a + b φ`, read as the coordinates of twice a quaternion. -/
structure Coord where
  /-- Twice the real part. -/
  re : ℤ × ℤ
  /-- Twice the coefficient of `i`. -/
  im : ℤ × ℤ
  /-- Twice the coefficient of `j`. -/
  jm : ℤ × ℤ
  /-- Twice the coefficient of `k`. -/
  km : ℤ × ℤ
  deriving DecidableEq

/-- Four times the product, for doubled coordinates. -/
def Coord.mul (p q : Coord) : Coord where
  re := zmul p.re q.re - zmul p.im q.im - zmul p.jm q.jm - zmul p.km q.km
  im := zmul p.re q.im + zmul p.im q.re + zmul p.jm q.km - zmul p.km q.jm
  jm := zmul p.re q.jm - zmul p.im q.km + zmul p.jm q.re + zmul p.km q.im
  km := zmul p.re q.km + zmul p.im q.jm - zmul p.jm q.im + zmul p.km q.re

/-- Apply a map to all eight integers. -/
def Coord.map (f : ℤ → ℤ) (p : Coord) : Coord :=
  ⟨(f p.re.1, f p.re.2), (f p.im.1, f p.im.2), (f p.jm.1, f p.jm.2), (f p.km.1, f p.km.2)⟩

/-- The coordinates of `1`. -/
def one : Coord := ⟨(2, 0), (0, 0), (0, 0), (0, 0)⟩

/-- The coordinates of the generators: `false` is `s` and `true` is `t`. -/
def gen : Bool → Coord
  | false => ⟨(1, 0), (1, 0), (1, 0), (1, 0)⟩
  | true => ⟨(0, 1), (-1, 1), (1, 0), (0, 0)⟩

/-- The permutations of the generators: a 3-cycle and a 5-cycle. -/
def genPerm : Bool → Perm (Fin 5)
  | false => ⟨![0, 2, 3, 1, 4], ![0, 3, 1, 2, 4], by decide, by decide⟩
  | true => ⟨![1, 3, 0, 4, 2], ![2, 0, 4, 1, 3], by decide, by decide⟩

/-- The coordinates of a word. -/
def ev : List Bool → Coord
  | [] => one
  | g :: w => ((gen g).mul (ev w)).map (· / 2)

/-- The permutation of a word. -/
def evPerm : List Bool → Perm (Fin 5)
  | [] => 1
  | g :: w => genPerm g * evPerm w

local notation "s" => false
local notation "t" => true

/-- One word for each element of the group. -/
def words : List (List Bool) :=
  [[], [s], [t], [s, s], [t, s], [s, t], [t, t], [s, s, s], [t, s, s], [s, t, s], [t, t, s],
   [s, s, t], [s, t, t], [t, t, t], [s, s, s, s], [t, s, s, s], [s, t, s, s], [t, t, s, s],
   [s, s, t, s], [s, t, t, s], [t, t, t, s], [t, s, s, t], [s, s, t, t], [s, t, t, t],
   [s, s, s, s, s], [t, s, s, s, s], [s, t, s, s, s], [t, t, s, s, s], [s, s, t, s, s],
   [s, t, t, s, s], [t, t, t, s, s], [t, s, s, t, s], [s, s, t, t, s], [s, t, t, t, s],
   [t, t, s, s, t], [t, s, s, t, t], [t, s, s, s, s, s], [s, t, s, s, s, s], [t, t, s, s, s, s],
   [s, s, t, s, s, s], [s, t, t, s, s, s], [t, t, t, s, s, s], [t, s, s, t, s, s],
   [s, s, t, t, s, s], [s, t, t, t, s, s], [t, t, s, s, t, s], [t, s, s, t, t, s],
   [s, t, t, s, s, t], [t, t, t, s, s, t], [t, t, s, s, t, t], [s, t, s, s, s, s, s],
   [t, t, s, s, s, s, s], [s, s, t, s, s, s, s], [s, t, t, s, s, s, s], [t, t, t, s, s, s, s],
   [t, s, s, t, s, s, s], [s, s, t, t, s, s, s], [s, t, t, t, s, s, s], [t, t, s, s, t, s, s],
   [t, s, s, t, t, s, s], [s, t, t, s, s, t, s], [t, t, t, s, s, t, s], [t, t, s, s, t, t, s],
   [s, s, t, t, s, s, t], [s, t, t, t, s, s, t], [s, t, t, s, s, t, t], [s, s, t, s, s, s, s, s],
   [s, t, t, s, s, s, s, s], [t, t, t, s, s, s, s, s], [t, s, s, t, s, s, s, s],
   [s, s, t, t, s, s, s, s], [s, t, t, t, s, s, s, s], [t, t, s, s, t, s, s, s],
   [t, s, s, t, t, s, s, s], [s, t, t, s, s, t, s, s], [t, t, t, s, s, t, s, s],
   [t, t, s, s, t, t, s, s], [s, s, t, t, s, s, t, s], [s, t, t, t, s, s, t, s],
   [s, t, t, s, s, t, t, s], [t, s, s, t, t, s, s, t], [s, s, t, t, s, s, t, t],
   [t, s, s, t, s, s, s, s, s], [s, s, t, t, s, s, s, s, s], [s, t, t, t, s, s, s, s, s],
   [t, t, s, s, t, s, s, s, s], [t, s, s, t, t, s, s, s, s], [s, t, t, s, s, t, s, s, s],
   [t, t, t, s, s, t, s, s, s], [t, t, s, s, t, t, s, s, s], [s, s, t, t, s, s, t, s, s],
   [s, t, t, t, s, s, t, s, s], [s, t, t, s, s, t, t, s, s], [s, s, t, t, s, s, t, t, s],
   [t, t, s, s, t, t, s, s, t], [t, s, s, t, t, s, s, t, t], [t, t, s, s, t, s, s, s, s, s],
   [t, s, s, t, t, s, s, s, s, s], [s, t, t, s, s, t, s, s, s, s],
   [t, t, t, s, s, t, s, s, s, s], [t, t, s, s, t, t, s, s, s, s],
   [s, s, t, t, s, s, t, s, s, s], [s, t, t, t, s, s, t, s, s, s],
   [s, t, t, s, s, t, t, s, s, s], [s, s, t, t, s, s, t, t, s, s],
   [t, s, s, t, t, s, s, t, t, s], [s, t, t, s, s, t, t, s, s, t],
   [t, t, s, s, t, t, s, s, t, t], [s, t, t, s, s, t, s, s, s, s, s],
   [t, t, t, s, s, t, s, s, s, s, s], [t, t, s, s, t, t, s, s, s, s, s],
   [s, s, t, t, s, s, t, s, s, s, s], [s, t, t, t, s, s, t, s, s, s, s],
   [s, s, t, t, s, s, t, t, s, s, s], [t, s, s, t, t, s, s, t, t, s, s],
   [t, t, s, s, t, t, s, s, t, t, s], [s, s, t, t, s, s, t, t, s, s, t],
   [s, t, t, s, s, t, t, s, s, t, t], [s, s, t, t, s, s, t, s, s, s, s, s],
   [s, t, t, t, s, s, t, s, s, s, s, s]]

theorem length_words : words.length = 120 := by decide

/-! ## The finite checks -/

set_option maxRecDepth 100000

/-- Leaving out the first letter of a word in the list gives a word in the list, and the halved
product is exact. -/
theorem words_step : ∀ w ∈ words, ∀ g, ∀ v ∈ [w.tail], w = g :: v →
    v ∈ words ∧ (ev w).map (2 * ·) = (gen g).mul (ev v) := by
  decide +kernel

/-- The list is closed under multiplication by a generator on the left. -/
theorem words_closed : ∀ w ∈ words, ∀ g, ∃ v ∈ words,
    (ev v).map (2 * ·) = (gen g).mul (ev w) ∧ evPerm v = genPerm g * evPerm w := by
  decide +kernel

theorem nil_mem_words : [] ∈ words := by decide

/-- Minus the identity is in the list, over the identity permutation. -/
theorem neg_mem_words : ∃ v ∈ words, ev v = one.map (- ·) ∧ evPerm v = 1 := by decide +kernel

/-- Every even permutation is reached, and only even ones. -/
theorem perm_words : ∀ p : Perm (Fin 5), Perm.sign p = 1 ↔ ∃ w ∈ words, evPerm w = p := by
  decide +kernel

/-- An element over the identity permutation is `1` or `-1`. -/
theorem words_ker : ∀ w ∈ words, evPerm w = 1 → ev w = one ∨ ev w = one.map (- ·) := by
  decide +kernel

/-- The nonzero coordinates that occur. -/
def unitCoord : List (ℤ × ℤ) :=
  [(1, 0), (-1, 0), (2, 0), (-2, 0), (0, 1), (0, -1), (-1, 1), (1, -1)]

/-- An element over a permutation other than the identity has a nonzero imaginary coordinate. -/
theorem words_im : ∀ w ∈ words, evPerm w ≠ 1 →
    (ev w).im ∈ unitCoord ∨ (ev w).jm ∈ unitCoord ∨ (ev w).km ∈ unitCoord := by
  decide +kernel

/-- Over an involution the real part is `0`. -/
theorem words_re_two : ∀ w ∈ words, evPerm w ≠ 1 → evPerm w ^ 2 = 1 → (ev w).re = (0, 0) := by
  decide +kernel

/-- Over a 3-cycle twice the real part is `1` or `-1`. -/
theorem words_re_three : ∀ w ∈ words, evPerm w ≠ 1 → evPerm w ^ 3 = 1 →
    (ev w).re = (1, 0) ∨ (ev w).re = (-1, 0) := by
  decide +kernel

/-- Over a 5-cycle twice the real part is `φ` or `1 - φ`, up to sign. -/
theorem words_re_five : ∀ w ∈ words, evPerm w ≠ 1 → evPerm w ^ 5 = 1 →
    ((ev w).re = (0, 1) ∨ (ev w).re = (0, -1)) ∨ (ev w).re = (1, -1) ∨ (ev w).re = (-1, 1) := by
  decide +kernel

/-- The list is closed under multiplication by the inverse of a generator on the left. -/
theorem words_closed_inv : ∀ w ∈ words, ∀ g, ∃ v ∈ words,
    (ev w).map (2 * ·) = (gen g).mul (ev v) ∧ evPerm w = genPerm g * evPerm v := by
  decide +kernel

/-- The conjugate of `a + b φ` is `a + b (1 - φ)`. -/
def conj (x : ℤ × ℤ) : ℤ × ℤ := (x.1 + x.2, -x.2)

/-- The number of fixed points of a permutation. -/
def fix (p : Perm (Fin 5)) : ℕ := (Finset.univ.filter fun i => p i = i).card

/-- The product of the two conjugate real parts counts fixed points. -/
theorem words_trace : ∀ w ∈ words,
    zmul (ev w).re (conj (ev w).re) = ((fix (evPerm w) : ℤ) - 1, 0) := by
  decide +kernel

end BinaryIcosahedral
