import MathlibExt.PBWCrystal.DividedPower
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# Identities behind Lusztig's automorphisms

All statements are about a few elements of an algebra over a commutative ring `R` with an element `p` (the inverse of
the quantum parameter). `E, F, K, L` are the generators at a vertex `i` (`L` is the inverse of `K`), and `e, f, k, l`
those at a neighbour `j`. The root vectors `T_i(E_j)` are

  `br p E e = Ee − p eE` for `a_ij = −1`,  and `(p + p⁻¹)⁻¹ Y p E e` for `a_ij = −2`, where `Y p E e = [E, br p² E e]`.

The lemmas say that these elements satisfy the relations of the quantum group. The Serre relations are `S p x y = 0`
(cubic) and `S4 p x y = 0` (quartic), both without denominators. They are chains of brackets: `S p x y = 0` says that
`br p x y` commutes with `x` up to `p`, and `S4 p x y = 0` that `Y p x y` commutes with `x` up to `p²`.

**Idea for three vertices.** If `X` commutes with `b`, bracketing with `X` passes through `b`. So a relation between
`T_i(E_a)` and `E_b` becomes one between two root vectors at `X`, of `a` and of `br c a b`, and these commute up to a scalar when
`a` and `br c a b` do (`root_two`, `root_two_double`, `root_skew`).

-- Ref: Lusztig, *Introduction to quantum groups*, 37.1, 37.2, 39.2
-/

namespace QuantumWeight.PBWCrystal.Lusztig

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Expand products and compare coefficients of words. -/
local macro "words" : tactic => `(tactic| (
  simp only [mul_sub, sub_mul, mul_add, add_mul, mul_neg, neg_mul, mul_smul_comm, smul_mul_assoc, mul_assoc,
    zero_mul, mul_zero, mul_one, one_mul]
  module))

/-- `xy − p yx`. -/
def br (p : R) (x y : A) : A := x * y - p • (y * x)
/-- `[x, xy − p² yx]`. -/
def Y (p : R) (x y : A) : A := x * br (p ^ 2) x y - br (p ^ 2) x y * x
/-- The cubic Serre element, times `p`. -/
def S (p : R) (x y : A) : A := p • (x * x * y) - (1 + p ^ 2) • (x * y * x) + p • (y * (x * x))
/-- The quartic Serre element, times `p²`. -/
def S4 (p : R) (x y : A) : A :=
  p ^ 2 • (x * x * x * y) - (1 + p ^ 2 + p ^ 4) • (x * x * y * x) + (1 + p ^ 2 + p ^ 4) • (x * y * x * x)
    - p ^ 2 • (y * (x * x * x))

theorem cancel {c : R} (hc : IsUnit c) {M : Type*} [AddCommGroup M] [Module R M] {x y : M} (h : c • x = c • y) :
    x = y := by
  obtain ⟨u, rfl⟩ := hc
  rw [← one_smul R x, ← one_smul R y, ← u.inv_mul, mul_smul, h, mul_smul]

/-- `S` as a chain of two brackets. -/
theorem S_eq (p : R) (x y : A) : S p x y = p • (x * br p x y) - br p x y * x := by
  rw [S, br]; words
/-- `S4` as a chain of three brackets. -/
theorem S4_eq (p : R) (x y : A) : S4 p x y = p ^ 2 • (x * Y p x y) - Y p x y * x := by
  rw [S4, Y, br]; words

/-! ### Moving a commuting factor through -/

theorem S_br_right {p d : R} {X a b : A}
    (h : b * X = X * b) :
    S p b (br d X a) = br d X (S p b a) := by
  simp only [br, S] at *
  linear_combination (norm := words) (-p^2 - 1 : R) • (h * (a * b)) + (p : R) • (h * (b * a))
    + (d*p : R) • (a * h * b) + (d*p : R) • ((a * b) * h) + (p : R) • (b * h * a) + (-d*p^2 - d : R) • ((b * a) * h)

theorem S4_br_right {p d : R} {X a b : A}
    (h : b * X = X * b) :
    S4 p b (br d X a) = br d X (S4 p b a) := by
  simp only [br, S4] at *
  linear_combination (norm := words) (p^4 + p^2 + 1 : R) • (h * (a * b * b))
    + (-p^4 - p^2 - 1 : R) • (h * (b * a * b)) + (p^2 : R) • (h * (b * b * a)) + (-d*p^2 : R) • (a * h * (b * b))
    + (-d*p^2 : R) • ((a * b) * h * b) + (-d*p^2 : R) • ((a * b * b) * h) + (-p^4 - p^2 - 1 : R) • (b * h * (a * b))
    + (p^2 : R) • (b * h * (b * a)) + (d*p^4 + d*p^2 + d : R) • ((b * a) * h * b)
    + (d*p^4 + d*p^2 + d : R) • ((b * a * b) * h) + (p^2 : R) • ((b * b) * h * a)
    + (-d*p^4 - d*p^2 - d : R) • ((b * b * a) * h)

theorem S_br_left {p d : R} {X a b : A}
    (h : b * X = X * b) :
    S p X (br d a b) = br d (S p X a) b := by
  simp only [br, S] at *
  linear_combination (norm := words) (d*p : R) • (h * (X * a)) + (-d*p^2 - d : R) • (h * (a * X))
    + (d*p : R) • (X * h * a) + (-p^2 - 1 : R) • ((X * a) * h) + (p : R) • (a * h * X) + (p : R) • ((a * X) * h)

theorem S4_br_left {p d : R} {X a b : A}
    (h : b * X = X * b) :
    S4 p X (br d a b) = br d (S4 p X a) b := by
  simp only [br, S4] at *
  linear_combination (norm := words) (d*p^2 : R) • (h * (X * X * a)) + (-d*p^4 - d*p^2 - d : R) • (h * (X * a * X))
    + (d*p^4 + d*p^2 + d : R) • (h * (a * X * X)) + (d*p^2 : R) • (X * h * (X * a))
    + (-d*p^4 - d*p^2 - d : R) • (X * h * (a * X)) + (d*p^2 : R) • ((X * X) * h * a)
    + (-p^4 - p^2 - 1 : R) • ((X * X * a) * h) + (p^4 + p^2 + 1 : R) • ((X * a) * h * X)
    + (p^4 + p^2 + 1 : R) • ((X * a * X) * h) + (-p^2 : R) • (a * h * (X * X)) + (-p^2 : R) • ((a * X) * h * X)
    + (-p^2 : R) • ((a * X * X) * h)

theorem br_br_comm {s d : R} {X a b : A}
    (h : a * b = b * a) :
    br d a (br s b X) = br s b (br d a X) := by
  simp only [br] at *
  linear_combination (norm := words) (1 : R) • (h * X) + (-d*s : R) • (X * h)

theorem br_br_left {s d : R} {X a b : A}
    (h : b * X = X * b) :
    br d (br s X a) b = br s X (br d a b) := by
  simp only [br] at *
  linear_combination (norm := words) (-d : R) • (h * a) + (s : R) • (a * h)

/-! ### Root vectors at two neighbours -/

theorem root_two {p s : R} {X a b : A} (u2 : IsUnit (1 + p ^ 2))
    (hab : a * b = s • (b * a))
    (ha : S p X a = 0)
    (hb : S p X b = 0) :
    br p X a * br p X b = s • (br p X b * br p X a) := by
  refine cancel u2 ?_
  simp only [br, S] at *
  linear_combination (norm := words) (-1 : R) • (ha * b) + (p^3 : R) • (hab * (X * X)) + (s : R) • (hb * a)
    + (-p^3 - p : R) • (X * hab * X) + (p : R) • ((X * X) * hab) + (-p^2 : R) • (a * hb) + (p^2*s : R) • (b * ha)

theorem root_two_double {p s : R} {X a b : A} (u3 : IsUnit (1 + p ^ 2 + p ^ 4)) (u4 : IsUnit (1 + p ^ 4))
    (hab : a * b = s • (b * a))
    (ha : S4 p X a = 0)
    (hb : S4 p X b = 0) :
    Y p X a * Y p X b = s • (Y p X b * Y p X a) := by
  refine cancel (u3.mul u4) ?_
  simp only [br, S4, Y] at *
  linear_combination (norm := words) (-p^4 - p^2 - 1 : R) • (ha * (X * b))
    + (p^6 + p^4 + p^2 + 1 : R) • (ha * (b * X)) + (p^8 : R) • (hab * (X * X * X * X))
    + (p^4*s + p^2*s + s : R) • (hb * (X * a)) + (-p^6*s - p^4*s - p^2*s - s : R) • (hb * (a * X))
    + (-p^2 : R) • (X * ha * b) + (-p^10 - p^8 - p^6 - p^4 : R) • (X * hab * (X * X * X)) + (p^2*s : R) • (X * hb * a)
    + (p^10 + p^8 + 2*p^6 + p^4 + p^2 : R) • ((X * X) * hab * (X * X))
    + (-p^8 - p^6 - p^4 - p^2 : R) • ((X * X * X) * hab * X) + (p^4 : R) • ((X * X * X * X) * hab)
    + (-p^8 - p^6 - p^4 - p^2 : R) • ((X * a) * hb) + (p^8*s + p^6*s + p^4*s + p^2*s : R) • ((X * b) * ha)
    + (p^6 : R) • (a * hb * X) + (p^8 + p^6 + p^4 : R) • ((a * X) * hb) + (-p^6*s : R) • (b * ha * X)
    + (-p^8*s - p^6*s - p^4*s : R) • ((b * X) * ha)

theorem root_mixed {p : R} {X a b : A} (u3 : IsUnit (1 + p ^ 2 + p ^ 4))
    (hab : a * b = b * a)
    (ha : S4 p X a = 0)
    (hb : S p X b = 0) :
    Y p X a * br p X b = br p X b * Y p X a := by
  refine cancel u3 ?_
  simp only [br, S, S4, Y] at *
  linear_combination (norm := words) (-1 : R) • (ha * b) + (-p^5 : R) • (hab * (X * X * X))
    + (p^2 + 1 : R) • (hb * (X * a)) + (-p^4 - p^2 - 1 : R) • (hb * (a * X))
    + (p^6 + p^4 + p^2 : R) • (X * hab * (X * X)) + (p : R) • (X * hb * a)
    + (-p^5 - p^3 - p : R) • ((X * X) * hab * X) + (p^2 : R) • ((X * X * X) * hab)
    + (-p^5 - p^3 - p : R) • ((X * a) * hb) + (p^4 : R) • (a * hb * X) + (p^5 + p^3 : R) • ((a * X) * hb)
    + (p^3 : R) • (b * ha)

theorem S4_comm {p : R} {X a b : A} (hp : IsUnit (p))
    (ha : S p X a = 0)
    (hb : S p X b = 0) :
    S4 p X (a * b - b * a) = 0 := by
  refine cancel hp ?_
  simp only [S, S4] at *
  linear_combination (norm := words) (p^3 + p : R) • (ha * (X * b)) + (-p^4 - p^2 - 1 : R) • (ha * (b * X))
    + (-p^3 - p : R) • (hb * (X * a)) + (p^4 + p^2 + 1 : R) • (hb * (a * X)) + (p^2 : R) • (X * ha * b)
    + (-p^2 : R) • (X * hb * a) + (p^4 + p^2 + 1 : R) • ((X * a) * hb) + (-p^4 - p^2 - 1 : R) • ((X * b) * ha)
    + (-p^2 : R) • (a * hb * X) + (-p^3 - p : R) • ((a * X) * hb) + (p^2 : R) • (b * ha * X)
    + (p^3 + p : R) • ((b * X) * ha)

theorem root_comm_eq {p : R} {X a b : A}
    (ha : S p X a = 0)
    (hb : S p X b = 0) :
    (1 + p ^ 2) • (br p X a * br p X b - br p X b * br p X a) = p • (Y p X (a * b - b * a)) := by
  simp only [br, S, Y] at *
  linear_combination (norm := words) (-1 : R) • (ha * b) + (1 : R) • (hb * a) + (-p^2 : R) • (a * hb)
    + (p^2 : R) • (b * ha)

theorem root_skew {p : R} {X a b : A} (u3 : IsUnit (1 + p ^ 2 + p ^ 4))
    (hab : p ^ 2 • (a * b) = b * a)
    (ha : S p X a = 0)
    (hb : S4 p X b = 0) :
    p ^ 2 • (br p X a * Y p X b) = Y p X b * br p X a := by
  refine cancel u3 ?_
  simp only [br, S, S4, Y] at *
  linear_combination (norm := words) (-p^4 - p^2 : R) • (ha * (X * b)) + (p^6 + p^4 + p^2 : R) • (ha * (b * X))
    + (-p^5 : R) • (hab * (X * X * X)) + (1 : R) • (hb * a) + (-p^3 : R) • (X * ha * b)
    + (p^6 + p^4 + p^2 : R) • (X * hab * (X * X)) + (-p^5 - p^3 - p : R) • ((X * X) * hab * X)
    + (p^2 : R) • ((X * X * X) * hab) + (p^5 + p^3 + p : R) • ((X * b) * ha) + (-p^5 : R) • (a * hb)
    + (-p^4 : R) • (b * ha * X) + (-p^5 - p^3 : R) • ((b * X) * ha)

/-! ### The generators at `i` and a neighbour -/

theorem F_br {p r : R} {E F K L e : A} (u1 : IsUnit (1 - p ^ 2)) (hr : r * (1 - p ^ 2) = p)
    (hEF : E * F - F * E = r • (K - L))
    (he : e * F = F * e)
    (hKe : K * e = p • (e * K))
    (heL : e * L = p • (L * e)) :
    F * br p E e - br p E e * F = e * L := by
  refine cancel u1 ?_
  simp only [br] at *
  linear_combination (norm := words) (-1 : R) • ((1 - p^2 : R) • (hEF * e) + (p : R) • (hKe)
    + (p^3 - p : R) • (he * E) + (1 : R) • (heL) + (1 - p^2 : R) • (E * he) + (p^3 - p : R) • (e * hEF)
    + (p : R) • (hr • (e * L)) + (1 : R) • (hr • (K * e)) + (-1 : R) • (hr • (L * e)) + (-p : R) • (hr • (e * K)))

theorem F_br2 {p r : R} {E F K L e : A} (u1 : IsUnit (1 - p ^ 2)) (hr : r * (1 - p ^ 2) = p)
    (hEF : E * F - F * E = r • (K - L))
    (he : e * F = F * e)
    (hKe : K * e = p ^ 2 • (e * K))
    (heL : e * L = p ^ 2 • (L * e)) :
    p • (F * br (p ^ 2) E e - br (p ^ 2) E e * F) = (1 + p ^ 2) • (e * L) := by
  refine cancel u1 ?_
  simp only [br] at *
  linear_combination (norm := words) (-1 : R) • ((-p^3 + p : R) • (hEF * e) + (p^2 : R) • (hKe)
    + (p^5 - p^3 : R) • (he * E) + (1 : R) • (heL) + (-p^3 + p : R) • (E * he) + (p^5 - p^3 : R) • (e * hEF)
    + (p^3 : R) • (hr • (e * L)) + (p : R) • (hr • (K * e)) + (-p : R) • (hr • (L * e)) + (-p^3 : R) • (hr • (e * K)))

theorem F_Y {p r : R} {E F K L e w : A} (u1 : IsUnit (1 - p ^ 2)) (hr : r * (1 - p ^ 2) = p)
    (h : p • (F * w - w * F) = (1 + p ^ 2) • (e * L))
    (hEF : E * F - F * E = r • (K - L))
    (hw : w = E * e - p ^ 2 • (e * E))
    (hK : K * w = w * K)
    (hL : L * w = w * L)
    (hLE : L * E = p ^ 2 • (E * L)) :
    p • (F * (E * w - w * E) - (E * w - w * E) * F) = (1 + p ^ 2) • (w * L) := by
  refine cancel u1 ?_
  linear_combination (norm := words) (-1 : R) • ((1 - p^2 : R) • (h * E) + (-p^3 + p : R) • (hEF * w)
    + (p^2 : R) • (hK) + (-p^2 : R) • (hL) + (1 - p^4 : R) • (hw * L) + (p^2 - 1 : R) • (E * h)
    + (1 - p^4 : R) • (e * hLE) + (p^3 - p : R) • (w * hEF) + (p : R) • (hr • (w * L)) + (p : R) • (hr • (K * w))
    + (-p : R) • (hr • (L * w)) + (-p : R) • (hr • (w * K)))

theorem H_br {p : R} {F K L e y : A}
    (h : F * y - y * F = e * L)
    (hK : p • (K * y) = y * K)
    (hLK : L * K = 1) :
    p • (F * K * y) - y * (F * K) = e := by
  linear_combination (norm := words) (1 : R) • (h * K) + (1 : R) • (F * hK) + (1 : R) • (e * hLK)

theorem H_br2 {p : R} {F K L v y : A}
    (h : p • (F * y - y * F) = (1 + p ^ 2) • (v * L))
    (hK : K * y = y * K)
    (hLK : L * K = 1) :
    p • (F * K * y - y * (F * K)) = (1 + p ^ 2) • v := by
  linear_combination (norm := words) (1 : R) • (h * K) + (p : R) • (F * hK) + (p^2 + 1 : R) • (v * hLK)

theorem H_Y {p : R} {F K L v y : A}
    (h : p • (F * y - y * F) = (1 + p ^ 2) • (v * L))
    (hK : p ^ 2 • (K * y) = y * K)
    (hLK : L * K = 1) :
    p • (p ^ 2 • (F * K * y) - y * (F * K)) = (1 + p ^ 2) • v := by
  linear_combination (norm := words) (1 : R) • (h * K) + (p : R) • (F * hK) + (p^2 + 1 : R) • (v * hLK)

/-! ### Serre relations of `h = −T_i(E_i)` and a root vector -/

theorem S_h_br {p : R} {e h y : A}
    (h1 : p • (h * y) - y * h = e)
    (h2 : h * e = p • (e * h)) :
    S p h y = 0 := by
  simp only [S] at *
  linear_combination (norm := words) (-p : R) • (h1 * h) + (1 : R) • (h2) + (1 : R) • (h * h1)

theorem S_br_h {p : R} {e h y : A}
    (h1 : p • (h * y) - y * h = e)
    (h2 : e * y = p • (y * e)) :
    S p y h = 0 := by
  simp only [S] at *
  linear_combination (norm := words) (1 : R) • (h1 * y) + (1 : R) • (h2) + (-p : R) • (y * h1)

theorem S4_h_Y {p : R} {e h v y : A} (hp : IsUnit (p))
    (h1 : p • (p ^ 2 • (h * y) - y * h) = (1 + p ^ 2) • v)
    (h2 : p • (h * v - v * h) = (1 + p ^ 2) • e)
    (h3 : h * e = p ^ 2 • (e * h)) :
    S4 p h y = 0 := by
  refine cancel (hp.mul hp) ?_
  simp only [S4] at *
  linear_combination (norm := words) (p^3 : R) • (h1 * (h * h)) + (-p^4 - p^2 : R) • (h2 * h)
    + (p^4 + 2*p^2 + 1 : R) • (h3) + (-p^3 - p : R) • (h * h1 * h) + (p^2 + 1 : R) • (h * h2)
    + (p : R) • ((h * h) * h1)

theorem S_Y_h {p : R} {h v y : A} (hp : IsUnit (p))
    (h1 : p • (p ^ 2 • (h * y) - y * h) = (1 + p ^ 2) • v)
    (h2 : p ^ 2 • (y * v) = v * y) :
    S (p ^ 2) y h = 0 := by
  refine cancel hp ?_
  simp only [S] at *
  linear_combination (norm := words) (1 : R) • (h1 * y) + (-p^2 - 1 : R) • (h2) + (-p^2 : R) • (y * h1)

theorem S4_br_h {p : R} {e h y : A}
    (h1 : p ^ 2 • (h * y) - y * h = e)
    (h2 : p ^ 2 • (y * (y * e - e * y)) = (y * e - e * y) * y) :
    S4 p y h = 0 := by
  simp only [S4] at *
  linear_combination (norm := words) (-1 : R) • (h1 * (y * y)) + (-1 : R) • (h2) + (p^2 + 1 : R) • (y * h1 * y)
    + (-p^2 : R) • ((y * y) * h1)

theorem e_br {p : R} {E e : A}
    (h : S p e E = 0) :
    e * br p E e = p • (br p E e * e) := by
  simp only [br, S] at *
  linear_combination (norm := words) (-1 : R) • (h)

theorem E_br {p : R} {E e : A}
    (h : S p E e = 0) :
    p • (E * br p E e) = br p E e * E := by
  simp only [br, S] at *
  linear_combination (norm := words) (1 : R) • (h)

theorem E_Y {p : R} {E e : A}
    (h : S4 p E e = 0) :
    p ^ 2 • (E * Y p E e) = Y p E e * E := by
  simp only [br, S4, Y] at *
  linear_combination (norm := words) (1 : R) • (h)

theorem Y_br2 {p : R} {E e : A}
    (h1 : S4 p E e = 0)
    (h2 : S (p ^ 2) e E = 0) :
    p ^ 2 • (Y p E e * br (p ^ 2) E e) = br (p ^ 2) E e * Y p E e := by
  simp only [br, S, S4, Y] at *
  linear_combination (norm := words) (-1 : R) • (h1 * e) + (p^2 : R) • (h2 * (E * E)) + (-p^2 - 1 : R) • (E * h2 * E)
    + (1 : R) • ((E * E) * h2) + (p^2 : R) • (e * h1)

theorem br_short {p : R} {E e : A}
    (h1 : S4 p e E = 0)
    (h2 : S (p ^ 2) E e = 0) :
    p ^ 2 • (br (p ^ 2) E e * (br (p ^ 2) E e * e - e * br (p ^ 2) E e)) = (br (p ^ 2) E e * e - e * br (p ^ 2) E e) * br (p ^ 2) E e := by
  simp only [br, S, S4] at *
  linear_combination (norm := words) (-p^2 : R) • (h1 * E) + (1 : R) • (h2 * (e * e)) + (1 : R) • (E * h1)
    + (-p^2 - 1 : R) • (e * h2 * e) + (p^2 : R) • ((e * e) * h2)

/-! ### Commutators of `E`'s and `F`'s -/

theorem H_G {p r : R} {E F K L : A}
    (hEF : E * F - F * E = r • (K - L))
    (hKL : K * L = 1)
    (hLK : L * K = 1)
    (hLE : L * E = p ^ 2 • (E * L))
    (hFL : F * L = p ^ 2 • (L * F)) :
    F * K * (L * E) - L * E * (F * K) = r • (L - K) := by
  linear_combination (norm := words) (-1 : R) • (hEF) + (-1 : R) • (hLE * (F * K)) + (1 : R) • (E * hFL * K)
    + (-1 : R) • ((E * F) * hLK) + (1 : R) • (F * hKL * E)

theorem y_G {p : R} {E L y : A} (hp : IsUnit (p))
    (h1 : p • (E * y) = y * E)
    (h2 : L * y = p • (y * L)) :
    y * (L * E) = L * E * y := by
  refine cancel hp ?_
  linear_combination (norm := words) (-1 : R) • (h2 * E) + (-1 : R) • (L * h1)

theorem y_z_ne {p : R} {F L g v y : A}
    (h : F * y - y * F = v * L)
    (hy : y * g = g * y)
    (hv : v * g = g * v)
    (hL : L * g = p • (g * L)) :
    y * (p • (g * F) - F * g) = (p • (g * F) - F * g) * y := by
  linear_combination (norm := words) (1 : R) • (h * g) + (p : R) • (hv * L) + (p : R) • (hy * F) + (-1 : R) • (F * hy)
    + (-p : R) • (g * h) + (1 : R) • (v * hL)

theorem y_f {p s : R} {E e f k l : A}
    (hef : e * f - f * e = s • (k - l))
    (hEf : E * f = f * E)
    (hkE : k * E = p • (E * k))
    (hEl : E * l = p • (l * E)) :
    br p E e * f - f * br p E e = (s * (1 - p ^ 2)) • (E * k) := by
  simp only [br] at *
  linear_combination (norm := words) (1 : R) • (hEf * e) + (-s : R) • (hEl) + (-p : R) • (hef * E)
    + (-p*s : R) • (hkE) + (1 : R) • (E * hef) + (-p : R) • (e * hEf)

theorem y_z {p r s : R} {E F K L e f k l y : A} (hr : r * (1 - p ^ 2) = p)
    (h1 : F * y - y * F = e * L)
    (h2 : y * f - f * y = (s * (1 - p ^ 2)) • (E * k))
    (hEF : E * F - F * E = r • (K - L))
    (hef : e * f - f * e = s • (k - l))
    (hkF : p • (k * F) = F * k)
    (hLf : L * f = p • (f * L))
    (hlL : l * L = L * l)
    (hkL : k * L = L * k) :
    y * (p • (f * F) - F * f) - (p • (f * F) - F * f) * y = (p * s) • (K * k - L * l) := by
  linear_combination (norm := words) (1 : R) • (h1 * f) + (p : R) • (h2 * F) + (-p^2*s + s : R) • (hEF * k)
    + (p : R) • (hef * L) + (p*s : R) • (hkL) + (-p*s : R) • (hlL) + (-p^2*s + s : R) • (E * hkF)
    + (-1 : R) • (F * h2) + (1 : R) • (e * hLf) + (-p : R) • (f * h1) + (s : R) • (hr • (K * k))
    + (-s : R) • (hr • (L * k))

theorem e_x {p s : R} {F e f k l : A}
    (hef : e * f - f * e = s • (k - l))
    (he : e * F = F * e)
    (hkF : p ^ 2 • (k * F) = F * k)
    (hlF : l * F = p ^ 2 • (F * l)) :
    e * (p ^ 2 • (f * F) - F * f) - (p ^ 2 • (f * F) - F * f) * e = (s * (1 - p ^ 4)) • (F * l) := by
  linear_combination (norm := words) (-1 : R) • (he * f) + (p^2 : R) • (hef * F) + (s : R) • (hkF)
    + (-p^2*s : R) • (hlF) + (-1 : R) • (F * hef) + (p^2 : R) • (f * he)

theorem E_x {p r : R} {E F K L f : A} (u1 : IsUnit (1 - p ^ 2)) (hr : r * (1 - p ^ 2) = p)
    (hEF : E * F - F * E = r • (K - L))
    (hEf : E * f = f * E)
    (hKf : p ^ 2 • (K * f) = f * K)
    (hLf : L * f = p ^ 2 • (f * L)) :
    p ^ 2 • (E * (p ^ 2 • (f * F) - F * f) - (p ^ 2 • (f * F) - F * f) * E) = (-(r * (1 - p ^ 4))) • (f * K) := by
  refine cancel u1 ?_
  linear_combination (norm := words) (-1 : R) • ((-p^4 + p^2 : R) • (hEF * f) + (p^6 - p^4 : R) • (hEf * F)
    + (p : R) • (hKf) + (-p^3 : R) • (hLf) + (-p^4 + p^2 : R) • (F * hEf) + (p^6 - p^4 : R) • (f * hEF)
    + (-1 : R) • (hr • (f * K)) + (p^2 : R) • (hr • (K * f)) + (-p^2 : R) • (hr • (L * f))
    + (p^4 : R) • (hr • (f * L)))

theorem w_x {p r s : R} {E F K L e f k l w x : A} (hr : r * (1 - p ^ 2) = p)
    (hw : w = E * e - p ^ 2 • (e * E))
    (he : e * x - x * e = (s * (1 - p ^ 4)) • (F * l))
    (hE : p ^ 2 • (E * x - x * E) = (-(r * (1 - p ^ 4))) • (f * K))
    (hEF : E * F - F * E = r • (K - L))
    (hef : e * f - f * e = s • (k - l))
    (hKe : K * e = p ^ 2 • (e * K))
    (hEl : E * l = p ^ 2 • (l * E))
    (hkK : k * K = K * k)
    (hlK : l * K = K * l) :
    p ^ 2 • (w * x - x * w) = (p ^ 2 * r * s * (1 - p ^ 4)) • (K * k - L * l) := by
  linear_combination (norm := words) (1 : R) • (hE * e) + (-p^6*s + p^2*s : R) • (hEF * l) + (-p^4 : R) • (he * E)
    + (p^5 + p^3 : R) • (hef * K) + (p^5*s + p^3*s : R) • (hkK) + (-p^5*s - p^3*s : R) • (hlK) + (p^2 : R) • (hw * x)
    + (p^2 : R) • (E * he) + (-p^6*s + p^2*s : R) • (F * hEl) + (-p^2 : R) • (e * hE) + (-p^3 - p : R) • (f * hKe)
    + (-p^2 : R) • (x * hw) + (-p^4*s - p^2*s : R) • (hr • (K * k)) + (-p^2 - 1 : R) • (hr • (f * K * e))
    + (p^4*s + p^2*s : R) • (hr • (K * l)) + (p^4 + p^2 : R) • (hr • (e * f * K))

theorem w_f {p s : R} {E e f k l : A}
    (hef : e * f - f * e = s • (k - l))
    (hEf : E * f = f * E)
    (hkE : k * E = p ^ 2 • (E * k))
    (hEl : E * l = p ^ 2 • (l * E)) :
    br (p ^ 2) E e * f - f * br (p ^ 2) E e = (s * (1 - p ^ 4)) • (E * k) := by
  simp only [br] at *
  linear_combination (norm := words) (1 : R) • (hEf * e) + (-s : R) • (hEl) + (-p^2 : R) • (hef * E)
    + (-p^2*s : R) • (hkE) + (1 : R) • (E * hef) + (-p^2 : R) • (e * hEf)

theorem Y_x {p r s : R} {E K L f k l w x : A} (hr : r * (1 - p ^ 2) = p)
    (h1 : p ^ 2 • (w * x - x * w) = (p ^ 2 * r * s * (1 - p ^ 4)) • (K * k - L * l))
    (hE : p ^ 2 • (E * x - x * E) = (-(r * (1 - p ^ 4))) • (f * K))
    (hwf : w * f - f * w = (s * (1 - p ^ 4)) • (E * k))
    (hKw : K * w = w * K)
    (hkE : k * E = p ^ 2 • (E * k))
    (hKE : p ^ 2 • (K * E) = E * K)
    (hEl : E * l = p ^ 2 • (l * E))
    (hLE : L * E = p ^ 2 • (E * L))
    (hkK : k * K = K * k) :
    p ^ 2 • ((E * w - w * E) * x - x * (E * w - w * E)) = (r * s * (1 - p ^ 4) ^ 2) • (E * (K * k)) := by
  linear_combination (norm := words) (-1 : R) • (h1 * E) + (1 : R) • (hE * w) + (-p^5*s - p^3*s : R) • (hKE * k)
    + (p^3*s + p*s : R) • (hLE * l) + (p^3 + p : R) • (hwf * K) + (1 : R) • (E * h1)
    + (-p^7*s - p^5*s + p^3*s + p*s : R) • (E * hkK) + (-p^5*s - p^3*s : R) • (K * hkE)
    + (-p^3*s - p*s : R) • (L * hEl) + (-p^3 - p : R) • (f * hKw) + (-1 : R) • (w * hE)
    + (p^6*s + 2*p^4*s - s : R) • (hr • (E * K * k)) + (-p^4*s - p^2*s : R) • (hr • (K * k * E))
    + (p^4*s + p^2*s : R) • (hr • (L * l * E)) + (-p^2 - 1 : R) • (hr • (f * K * w))
    + (-p^4*s - p^2*s : R) • (hr • (E * L * l)) + (p^2 + 1 : R) • (hr • (w * f * K))

theorem Y_z {p r : R} {E F K L k l w x y : A} (u1 : IsUnit (1 - p ^ 2)) (hr : r * (1 - p ^ 2) = p)
    (h1 : p • (F * y - y * F) = (1 + p ^ 2) • (w * L))
    (h2 : y * x - x * y = (p * (1 + p ^ 2)) • (E * (K * k)))
    (h3 : w * x - x * w = (p ^ 2 * r) • (K * k - L * l))
    (hEF : E * F - F * E = r • (K - L))
    (hKF : K * F = p ^ 2 • (F * K))
    (hkF : p ^ 2 • (k * F) = F * k)
    (hLx : L * x = x * L)
    (hLk : L * k = k * L)
    (hLK : L * K = 1)
    (hKL : K * L = 1)
    (hLl : L * l = l * L) :
    p • (y * (x * F - F * x) - (x * F - F * x) * y) = (r * (1 + p ^ 2) * p ^ 2) • (K * (K * k) - L * (L * l)) := by
  refine cancel u1 ?_
  linear_combination (norm := words) (-1 : R) • ((p^2 - 1 : R) • (h1 * x) + (p^3 - p : R) • (h2 * F)
    + (p^4 - 1 : R) • (h3 * L) + (p^6 - p^2 : R) • (hEF * (K * k)) + (-p^5 - p^3 : R) • (hKL * k)
    + (p^5 + p^3 : R) • (hLK * k) + (p^4 - 1 : R) • (E * hKF * k) + (p^4 - 1 : R) • ((E * K) * hkF)
    + (-p^3 + p : R) • (F * h2) + (p^5 + p^3 : R) • (K * hLk) + (-p^5 - p^3 : R) • (L * hLl)
    + (p^4 - 1 : R) • (w * hLx) + (1 - p^2 : R) • (x * h1) + (-p^4 - p^2 : R) • (hr • (L * L * l))
    + (-p^4 - p^2 : R) • (hr • (K * k * L)) + (p^4 + p^2 : R) • (hr • (L * l * L))
    + (p^4 + p^2 : R) • (hr • (L * K * k)))

/-! ### Identities behind the braid relations -/

theorem br_h {p : R} {e h y : A}
    (h0 : p • (h * y) - y * h = e) :
    br p y (-h) = e := by
  simp only [br] at *
  linear_combination (norm := words) (1 : R) • (h0)

theorem braid_double {p : R} {i j m : A}
    (hjm : j * m = m * j)
    (h1 : S p j i = 0) :
    p • (Y p j (Y p i m)) = (1 + p ^ 2) • (Y p (br p j i) m) := by
  simp only [br, S, Y] at *
  linear_combination (norm := words) (1 : R) • (h1 * (i * m)) + (-p^2 - 1 : R) • (h1 * (m * i))
    + (-p^5 - p^3 : R) • (hjm * (i * i * j)) + (p^3 : R) • (hjm * (j * i * i)) + (p^2 : R) • (i * h1 * m)
    + (p^6 + 2*p^4 + p^2 : R) • (i * hjm * (i * j)) + (-p^5 - p^3 : R) • (i * hjm * (j * i))
    + (-p^3 : R) • ((i * i) * hjm * j) + (-p^3 : R) • ((i * i * j) * hjm) + (p^3 + p : R) • ((i * j) * hjm * i)
    + (-p^4 - p^2 : R) • ((i * m) * h1) + (p^3 : R) • (j * hjm * (i * i))
    + (-p^4 - 2*p^2 - 1 : R) • ((j * i) * hjm * i) + (p^3 + p : R) • ((j * i * i) * hjm) + (p^2 : R) • (m * h1 * i)
    + (p^4 : R) • ((m * i) * h1)

theorem braid_long {p : R} {i j m : A} (u4 : IsUnit (1 + p ^ 4))
    (hjm : j * m = m * j)
    (h1 : S (p ^ 2) i j = 0)
    (h2 : S (p ^ 2) i m = 0) :
    br (p ^ 2) (br (p ^ 2) i j * j - j * br (p ^ 2) i j) (br (p ^ 2) i m) = br (p ^ 2) i (br (p ^ 2) (Y p j i) m) := by
  refine cancel u4 ?_
  simp only [br, S, Y] at *
  linear_combination (norm := words) (-p^2 - 1 : R) • (h1 * (j * m)) + (-p^4 + p^2 : R) • (h2 * (j * j))
    + (-p^6 + p^4 : R) • (hjm * (j * i * i)) + (p^8 - p^6 + p^4 - p^2 : R) • (i * hjm * (j * i))
    + (-p^6 + p^4 : R) • ((i * i) * hjm * j) + (-p^6 + p^4 : R) • ((i * i * j) * hjm)
    + (p^8 - p^6 + p^4 - p^2 : R) • ((i * j) * hjm * i) + (p^2 + 1 : R) • (j * h1 * m)
    + (-p^6 + p^4 : R) • (j * hjm * (i * i)) + (p^4 - p^2 : R) • ((j * j) * h2) + (p^6 + p^4 : R) • (m * h1 * j)
    + (-p^6 - p^4 : R) • ((m * j) * h1)

theorem braid_short {p : R} {i j m : A}
    (him : i * m = m * i)
    (h1 : S p j m = 0) :
    br p j (br p (br (p ^ 2) i j) m) = br p (br (p ^ 2) j i) (br p j m) := by
  simp only [br, S] at *
  linear_combination (norm := words) (-p : R) • (h1 * i) + (-p^2 : R) • (him * (j * j)) + (p : R) • (i * h1)
    + (p^3 + p : R) • (j * him * j) + (-p^2 : R) • ((j * j) * him)

end QuantumWeight.PBWCrystal.Lusztig
