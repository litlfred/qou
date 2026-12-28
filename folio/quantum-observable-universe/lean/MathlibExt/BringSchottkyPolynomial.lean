import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# The rationalised Schottky relation as a polynomial

The Schottky relation on Bring's half-plane, without square roots, as a polynomial in six theta
constants (`rel`), and its behaviour under the substitutions that the generators of `Γ₀(5)` induce:
they permute three versions of it (`rels_inv`, `rels_shift`, `rels_ell`). Everything holds over a
commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.BringSchottkyPolynomial

variable {R : Type*} [CommRing R]

/-- The relation in terms of `X = (p + q)² - r²`, `Z = (p - q)² - r²`, `y = p + q - r`,
`W = (u + v)²` and `W' = (u - v)²`. -/
def core (t X Z y W W' : R) : R :=
  (X * W ^ 3) ^ 2 + (Z * W' ^ 3) ^ 2 + (W ^ 2 * y ^ 4) ^ 2 - 2 * (X * W ^ 3) * (Z * W' ^ 3) -
    2 * t * (Z * W' ^ 3 * (W ^ 2 * y ^ 4) + W ^ 2 * y ^ 4 * (X * W ^ 3))

/-- The rationalised Schottky relation as a polynomial in the theta constants of one variable, and
its two variants with signs `s`, `t`. -/
def rel (s t A B C a b c : R) : R :=
  core t ((A ^ 3 * a + B ^ 3 * b) ^ 2 - (C ^ 3 * c) ^ 2)
    ((A ^ 3 * a - B ^ 3 * b) ^ 2 - (C ^ 3 * c) ^ 2) (A ^ 3 * a + B ^ 3 * b - C ^ 3 * c)
    ((B ^ 2 * A * a + s * (A ^ 2 * B * b)) ^ 2) ((B ^ 2 * A * a - s * (A ^ 2 * B * b)) ^ 2)

theorem core_neg (t X Z y W W' : R) : core t X Z y (-W) (-W') = core (-t) X Z y W W' := by
  simp only [core]; ring

theorem core_smul (l t X Z y W W' : R) :
    core t (l ^ 2 * X) (l ^ 2 * Z) (l * y) (l ^ 2 * W) (l ^ 2 * W') =
      l ^ 16 * core t X Z y W W' := by
  simp only [core]; ring

theorem rel_swap {s : R} (hs : s ^ 2 = 1) (t A B C a b c : R) :
    rel s t B A C b a c = rel s t A B C a b c := by
  simp only [rel]
  congr 1
  · ring
  · ring
  · ring
  · linear_combination ((A ^ 2 * B * b) ^ 2 - (B ^ 2 * A * a) ^ 2) * (-hs)
  · linear_combination ((A ^ 2 * B * b) ^ 2 - (B ^ 2 * A * a) ^ 2) * (-hs)

theorem rel_smul (l m s t A B C a b c : R) :
    rel s t (l * A) (l * B) (l * C) (m * a) (m * b) (m * c) =
      (l ^ 3 * m) ^ 16 * rel s t A B C a b c := by
  simp only [rel]
  rw [← core_smul]
  congr 1 <;> ring

/-- The three forms of the relation. -/
def rels (i : Fin 3) (A B C a b c : R) : R :=
  ![rel 1 1 A B C a b c, rel 1 1 A C B a c b, rel (-1) (-1) C B A c b a] i

theorem rels_smul (l m : R) (i : Fin 3) (A B C a b c : R) :
    rels i (l * A) (l * B) (l * C) (m * a) (m * b) (m * c) =
      (l ^ 3 * m) ^ 16 * rels i A B C a b c := by
  fin_cases i <;> exact rel_smul _ _ _ _ _ _ _ _ _ _

/-- The inversion exchanges the first two forms. -/
theorem rels_inv (i : Fin 3) (A B C a b c : R) :
    rels i A C B a c b = rels (Equiv.swap 0 1 i) A B C a b c := by
  fin_cases i
  · rfl
  · rfl
  · exact rel_swap (by ring) _ _ _ _ _ _ _

/-- The translation exchanges the last two forms. -/
theorem rels_shift {k l : R} (h1 : k ^ 3 * l = 1) (h2 : k * l = -k ^ 2) (h3 : k ^ 4 = -1)
    (i : Fin 3) (A B C a b c : R) :
    rels i B A (k * C) b a (l * c) = rels (Equiv.swap 1 2 i) A B C a b c := by
  have e : (k * C) ^ 3 * (l * c) = C ^ 3 * c := by linear_combination C ^ 3 * c * h1
  fin_cases i
  · show rel 1 1 B A (k * C) b a (l * c) = rel 1 1 A B C a b c
    rw [rel_swap (one_pow 2)]
    simp only [rel, e]
  · show rel 1 1 B (k * C) A b (l * c) a = rel (-1) (-1) C B A c b a
    rw [← rel_swap (by ring)]
    simp only [rel, e, ← core_neg (1 : R)]
    congr 1
    · linear_combination (2 * C ^ 2 * B * b * (B ^ 2 * C * c) * k ^ 2 +
        (B ^ 2 * C * c) ^ 2 * (k * l - k ^ 2)) * h2 +
        (C ^ 2 * B * b - B ^ 2 * C * c) ^ 2 * h3
    · linear_combination (-2 * C ^ 2 * B * b * (B ^ 2 * C * c) * k ^ 2 +
        (B ^ 2 * C * c) ^ 2 * (k * l - k ^ 2)) * h2 +
        (C ^ 2 * B * b + B ^ 2 * C * c) ^ 2 * h3
  · show rel (-1) (-1) (k * C) A B (l * c) a b = rel 1 1 A C B a c b
    rw [← rel_swap (one_pow 2)]
    simp only [rel, e]
    rw [← neg_neg (1 : R), ← core_neg (- -1 : R), neg_neg]
    congr 1
    · linear_combination -(-2 * C ^ 2 * A * a * (A ^ 2 * C * c) * k ^ 2 +
        (A ^ 2 * C * c) ^ 2 * (k * l - k ^ 2)) * h2 -
        (C ^ 2 * A * a + A ^ 2 * C * c) ^ 2 * h3
    · linear_combination -(2 * C ^ 2 * A * a * (A ^ 2 * C * c) * k ^ 2 +
        (A ^ 2 * C * c) ^ 2 * (k * l - k ^ 2)) * h2 -
        (C ^ 2 * A * a - A ^ 2 * C * c) ^ 2 * h3

/-- The elliptic element exchanges the first two forms. -/
theorem rels_ell {j : R} (hj : j ^ 2 = -1) (i : Fin 3) (A B C a b c : R) :
    rels i A (j * C) (-(j * B)) a (j * c) (-(j * b)) = rels (Equiv.swap 0 1 i) A B C a b c := by
  have h4 : j ^ 4 = 1 := by linear_combination (j ^ 2 - 1) * hj
  have e1 : ∀ x y : R, (j * x) ^ 3 * (j * y) = x ^ 3 * y := fun x y => by
    linear_combination x ^ 3 * y * h4
  have e2 : ∀ x y : R, (-(j * x)) ^ 3 * -(j * y) = x ^ 3 * y := fun x y => by
    linear_combination x ^ 3 * y * h4
  fin_cases i
  · show rel 1 1 A (j * C) (-(j * B)) a (j * c) (-(j * b)) = rel 1 1 A C B a c b
    simp only [rel, e1, e2]
    congr 1
    · linear_combination (C ^ 2 * A * a + A ^ 2 * C * c) ^ 2 * h4
    · linear_combination (C ^ 2 * A * a - A ^ 2 * C * c) ^ 2 * h4
  · show rel 1 1 A (-(j * B)) (j * C) a (-(j * b)) (j * c) = rel 1 1 A B C a b c
    simp only [rel, e1, e2]
    congr 1
    · linear_combination (B ^ 2 * A * a + A ^ 2 * B * b) ^ 2 * h4
    · linear_combination (B ^ 2 * A * a - A ^ 2 * B * b) ^ 2 * h4
  · show rel (-1) (-1) (-(j * B)) (j * C) A (-(j * b)) (j * c) a = rel (-1) (-1) C B A c b a
    rw [← rel_swap (by ring)]
    simp only [rel, e1, e2]
    congr 1
    · linear_combination (C ^ 2 * B * b - B ^ 2 * C * c) ^ 2 * (j ^ 4 + 1) * h4
    · linear_combination (C ^ 2 * B * b + B ^ 2 * C * c) ^ 2 * (j ^ 4 + 1) * h4

end MathlibExt.BringSchottkyPolynomial
