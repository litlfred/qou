import QOU.PreTranscription.T2SingletScale
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Algebra.Group.Submonoid.Membership
import Mathlib.Tactic.FinCases

/-! # The colour singlet as a sum over the six orderings

`A` is the Hecke algebra on three strands over a commutative ring `R`, given by its two crossings
`a`, `b`. Every element is one combination of `1, a, b, ab, ba, aba`, with coefficients
`C`. Two facts about the scaling `u • S` of the singlet `S = alt (-p) a b` are proved.

* If `u • S` is a combination of six braids with the empty braid counted once, then `u` is fixed by
  every ring map that sends `q` to `-q`. So `u` is not an odd power of `q` unless `2 = 0`.
* If the weight is a product over crossings and the six braids respect the braid relation, then
  either all crossings are positive and `u = 1`, or all are negative and `u = q ^ 6`. -/

namespace QOU.PreTranscription.SingletSumOverOrderings

open QOU.PreTranscription.T2SingletScale

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {q p : R} {a b : A}

/-- Six entries, listed. -/
def six {X : Type*} (x0 x1 x2 x3 x4 x5 : X) : Fin 6 → X
  | 0 => x0 | 1 => x1 | 2 => x2 | 3 => x3 | 4 => x4 | 5 => x5

/-- The six positive lifts. -/
def words (a b : A) : Fin 6 → A := six 1 a b (a * b) (b * a) (a * b * a)

/-- The number of crossings of each of the six positive lifts (`0, 1, 1, 2, 2, 3`). -/
def wordLen : Fin 6 → ℕ := six 0 1 1 2 2 3

/-- The parity of the number of crossings. -/
def sgn : Fin 6 → R := six 1 (-1) (-1) 1 1 (-1)

/-- The Hecke algebra on three strands: its relations, and the coefficients `C x` of each `x` on
the six positive lifts, which exist and are unique. -/
structure IsHecke (q p : R) (a b : A) (C : A → Fin 6 → R) : Prop where
  unit : q * p = 1
  ha : a * a = (q - p) • a + 1
  hb : b * b = (q - p) • b + 1
  hab : a * b * a = b * a * b
  sum_C : ∀ x, ∑ i, C x i • words a b i = x
  C_sum : ∀ c : Fin 6 → R, C (∑ i, c i • words a b i) = c

/-- A crossing, positive for `true` and negative for `false`. -/
def cr (q p : R) (s : Bool) (a : A) : A := if s then a else a - algebraMap R A (q - p)

variable {C : A → Fin 6 → R}

theorem coef (H : IsHecke q p a b C) {c d : Fin 6 → R}
    (h : ∑ i, c i • words a b i = ∑ i, d i • words a b i) : c = d := by
  rw [← H.C_sum c, h, H.C_sum]

/-- The change of sign of `q` and of both crossings. -/
def flip (θ : R →+* R) (C : A → Fin 6 → R) (a b x : A) : A :=
  ∑ i, (sgn i * θ (C x i)) • words a b i

theorem flip_add (H : IsHecke q p a b C) (θ : R →+* R) (x y : A) :
    flip θ C a b (x + y) = flip θ C a b x + flip θ C a b y := by
  have e : C (x + y) = fun i => C x i + C y i := by
    rw [← H.C_sum fun i => C x i + C y i]
    simp only [add_smul, Finset.sum_add_distrib, H.sum_C]
  simp only [flip, e, map_add, mul_add, add_smul, Finset.sum_add_distrib]

theorem flip_smul (H : IsHecke q p a b C) (θ : R →+* R) (r : R) (x : A) :
    flip θ C a b (r • x) = θ r • flip θ C a b x := by
  have e : C (r • x) = fun i => r * C x i := by
    rw [← H.C_sum fun i => r * C x i]
    congr 1
    conv_lhs => rw [← H.sum_C x]
    simp only [Fin.sum_univ_six, mul_smul, smul_add]
  simp only [flip, e, map_mul, Fin.sum_univ_six]
  module

theorem flip_word (H : IsHecke q p a b C) (θ : R →+* R) (i : Fin 6) :
    flip θ C a b (words a b i) = (sgn i : R) • words a b i := by
  have e : C (words a b i) = fun j => if j = i then 1 else 0 := by
    rw [← H.C_sum fun j => if j = i then 1 else 0]
    simp
  simp [flip, e]

theorem flip_sum (H : IsHecke q p a b C) (θ : R →+* R) (f : Fin 6 → A) :
    flip θ C a b (∑ i, f i) = ∑ i, flip θ C a b (f i) := by
  simp only [Fin.sum_univ_six, flip_add H]

theorem theta_p (h : q * p = 1) {θ : R →+* R} (hq : θ q = -q) : θ p = -p := by
  have e : θ q * θ p = 1 := by rw [← map_mul, h, map_one]
  rw [hq] at e
  linear_combination (-p) * e - θ p * h

/-- Two maps that agree on the six lifts and are additive and `θ`-linear agree. -/
theorem semilinear_ext (H : IsHecke q p a b C) (θ : R →+* R) {f g : A → A}
    (hf : ∀ x y, f (x + y) = f x + f y) (hg : ∀ x y, g (x + y) = g x + g y)
    (hf' : ∀ (r : R) x, f (r • x) = θ r • f x) (hg' : ∀ (r : R) x, g (r • x) = θ r • g x)
    (h : ∀ i, f (words a b i) = g (words a b i)) (x : A) : f x = g x := by
  rw [← H.sum_C x]
  simp only [Fin.sum_univ_six, hf, hg, hf', hg', h]

theorem flip_mul_a (H : IsHecke q p a b C) {θ : R →+* R} (hq : θ q = -q) (x : A) :
    flip θ C a b (a * x) = -(a * flip θ C a b x) := by
  have hp := theta_p H.unit hq
  have w := flip_word H θ
  have w0 := w 0; have w1 := w 1; have w2 := w 2; have w3 := w 3; have w4 := w 4; have w5 := w 5
  simp only [words, sgn, six] at w0 w1 w2 w3 w4 w5
  have e3 : a * (a * b) = (q - p) • (a * b) + b := by rw [← mul_assoc, H.ha]; simp [add_mul]
  have e4 : a * (b * a) = a * b * a := (mul_assoc _ _ _).symm
  have e5 : a * (a * b * a) = (q - p) • (a * b * a) + b * a := by
    rw [mul_assoc a b a, ← mul_assoc a a, H.ha]; simp [add_mul]
  refine semilinear_ext H θ (f := fun x => flip θ C a b (a * x))
    (g := fun x => -(a * flip θ C a b x)) ?_ ?_ ?_ ?_ ?_ x
  · intro x y; simp only [mul_add, flip_add H]
  · intro x y; simp only [flip_add H, mul_add, neg_add]
  · intro r x; simp only [mul_smul_comm, flip_smul H]
  · intro r x; simp only [flip_smul H, mul_smul_comm, smul_neg]
  · intro i
    fin_cases i <;>
      simp only [words, six, mul_one, H.ha, e3, e4, e5,
        flip_add H, flip_smul H, w0, w1, w2, w3, w4, w5, map_sub, hq, hp, mul_smul_comm] <;>
      module

theorem flip_mul_b (H : IsHecke q p a b C) {θ : R →+* R} (hq : θ q = -q) (x : A) :
    flip θ C a b (b * x) = -(b * flip θ C a b x) := by
  have hp := theta_p H.unit hq
  have w := flip_word H θ
  have w0 := w 0; have w1 := w 1; have w2 := w 2; have w3 := w 3; have w4 := w 4; have w5 := w 5
  simp only [words, sgn, six] at w0 w1 w2 w3 w4 w5
  have e3 : b * (a * b) = a * b * a := by rw [H.hab, mul_assoc]
  have e4 : b * (b * a) = (q - p) • (b * a) + a := by rw [← mul_assoc, H.hb]; simp [add_mul]
  have e5 : b * (a * b * a) = (q - p) • (a * b * a) + a * b := by
    rw [H.hab, mul_assoc b a b, ← mul_assoc b b, H.hb]; simp [add_mul]
  refine semilinear_ext H θ (f := fun x => flip θ C a b (b * x))
    (g := fun x => -(b * flip θ C a b x)) ?_ ?_ ?_ ?_ ?_ x
  · intro x y; simp only [mul_add, flip_add H]
  · intro x y; simp only [flip_add H, mul_add, neg_add]
  · intro r x; simp only [mul_smul_comm, flip_smul H]
  · intro r x; simp only [flip_smul H, mul_smul_comm, smul_neg]
  · intro i
    fin_cases i <;>
      simp only [words, six, mul_one, H.hb, e3, e4, e5,
        flip_add H, flip_smul H, w0, w1, w2, w3, w4, w5, map_sub, hq, hp, mul_smul_comm] <;>
      module

/-- The braids: products of positive and negative crossings. -/
def braids (q p : R) (a b : A) : Submonoid A :=
  Submonoid.closure {cr q p true a, cr q p false a, cr q p true b, cr q p false b}

/-- Each braid changes by a sign. -/
theorem flip_braid (H : IsHecke q p a b C) {θ : R →+* R} (hq : θ q = -q) {w : A}
    (hw : w ∈ braids q p a b) : flip θ C a b w = w ∨ flip θ C a b w = -w := by
  have hp := theta_p H.unit hq
  have neg : ∀ x : A, (∀ y, flip θ C a b (x * y) = -(x * flip θ C a b y)) → ∀ y,
      flip θ C a b ((x - algebraMap R A (q - p)) * y)
        = -((x - algebraMap R A (q - p)) * flip θ C a b y) := by
    intro x hx y
    have e : ∀ z : A, (x - algebraMap R A (q - p)) * z = x * z + (-(q - p)) • z := by
      intro z; rw [sub_mul, ← Algebra.smul_def, neg_smul, sub_eq_add_neg]
    rw [e, e, flip_add H, flip_smul H, hx, map_neg, map_sub, hq, hp]
    module
  induction hw using Submonoid.closure_induction_left with
  | one => left; simpa [words, sgn, six] using flip_word H θ 0
  | mul_left x hx y _ ih =>
    have key : flip θ C a b (x * y) = -(x * flip θ C a b y) := by
      rcases hx with rfl | rfl | rfl | rfl
      · simpa [cr] using flip_mul_a H hq y
      · simpa [cr] using neg a (flip_mul_a H hq) y
      · simpa [cr] using flip_mul_b H hq y
      · simpa [cr] using neg b (flip_mul_b H hq) y
    rcases ih with ih | ih
    · right; rw [key, ih]
    · left; rw [key, ih, mul_neg, neg_neg]

theorem flip_alt (H : IsHecke q p a b C) {θ : R →+* R} (hq : θ q = -q) :
    flip θ C a b (alt (-p) a b) = alt (-p) a b := by
  have hp := theta_p H.unit hq
  have w := flip_word H θ
  have w0 := w 0; have w1 := w 1; have w2 := w 2; have w3 := w 3; have w4 := w 4; have w5 := w 5
  simp only [words, sgn, six] at w0 w1 w2 w3 w4 w5
  simp only [alt, flip_add H, flip_smul H, w0, w1, w2, w3, w4, w5, map_neg, map_pow, hp]
  module

/-- If a scaled singlet is a combination of six independent braids with the empty braid counted
once, the scale does not change when `q` changes sign. -/
theorem scale_even (H : IsHecke q p a b C) {θ : R →+* R} (hq : θ q = -q) {w : Fin 6 → A}
    (hw : ∀ i, w i ∈ braids q p a b) (w0 : w 0 = 1)
    (hi : ∀ c d : Fin 6 → R, ∑ i, c i • w i = ∑ i, d i • w i → c = d) {c : Fin 6 → R}
    (c0 : c 0 = 1) {u : R} (h : u • alt (-p) a b = ∑ i, c i • w i) : θ u = u := by
  have hs : ∀ i, ∃ e : R, flip θ C a b (w i) = e • w i := fun i => by
    rcases flip_braid H hq (hw i) with h | h
    · exact ⟨1, by rw [h, one_smul]⟩
    · exact ⟨-1, by rw [h, neg_smul, one_smul]⟩
  choose e he using hs
  have e0 : flip θ C a b (w 0) = w 0 := by rw [w0]; simpa [words, sgn, six] using flip_word H θ 0
  have h' : θ u • alt (-p) a b = ∑ i, θ (c i) • flip θ C a b (w i) := by
    have := congrArg (flip θ C a b) h
    simpa only [flip_smul H, flip_alt H hq, flip_sum H] using this
  have k : ∑ i, (θ u * c i) • w i = ∑ i, (u * θ (c i)) • flip θ C a b (w i) := by
    simp only [mul_smul, ← Finset.smul_sum]
    rw [← h, ← h', smul_smul, smul_smul, mul_comm]
  have k' : ∑ i, (θ u * c i) • w i = ∑ i, (u * θ (c i) * (if i = 0 then 1 else e i)) • w i := by
    rw [k]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs with hi0
    · rw [hi0, e0, mul_one]
    · rw [he, smul_smul]
  simpa [c0] using congrFun (hi _ _ k') 0

/-- An odd power of `q`, of either sign of the exponent, is not such a scale unless `2 = 0`. -/
theorem odd_power (h : q * p = 1) {θ : R →+* R} (hq : θ q = -q) {n : ℕ} (hn : Odd n) :
    (θ (q ^ n) = q ^ n → (2 : R) = 0) ∧ (θ (p ^ n) = p ^ n → (2 : R) = 0) := by
  have hpq : q ^ n * p ^ n = 1 := by rw [← mul_pow, h, one_pow]
  constructor <;> intro e
  · rw [map_pow, hq, hn.neg_pow] at e
    linear_combination (-p ^ n) * e - 2 * hpq
  · rw [map_pow, theta_p h hq, hn.neg_pow] at e
    linear_combination (-q ^ n) * e - 2 * hpq

/-- The sum over the six orderings with weight `x` for each crossing `a'` and `y` for each `b'`. -/
def stateSum (x y : R) (a' b' : A) : A :=
  1 + x • a' + y • b' + (x * y) • (a' * b' + b' * a') + (x * y * x) • (a' * b' * a')

/-- With a weight for each crossing and lifts that respect the braid relation, the singlet is the
sum with all crossings positive or the sum with all crossings negative. -/
theorem uniform (H : IsHecke q p a b C) (hqp : q ≠ p) {s t : Bool} {x y : R}
    (hbr : cr q p s a * cr q p t b * cr q p s a = cr q p t b * cr q p s a * cr q p t b)
    (h1 : a * stateSum x y (cr q p s a) (cr q p t b)
      = (-p) • stateSum x y (cr q p s a) (cr q p t b))
    (h2 : b * stateSum x y (cr q p s a) (cr q p t b)
      = (-p) • stateSum x y (cr q p s a) (cr q p t b)) :
    s = t ∧ (s = true → x = -p ∧ y = -p ∧ stateSum x y (cr q p s a) (cr q p t b) = alt (-p) a b) ∧
      (s = false → x = -q ∧ y = -q ∧
        stateSum x y (cr q p s a) (cr q p t b) = q ^ 6 • alt (-p) a b) := by
  have h := H.unit
  have ea : ∀ z : A, z - algebraMap R A (q - p) = z - (q - p) • (1 : A) := fun z => by
    rw [Algebra.algebraMap_eq_smul_one]
  have a3 : a * (a * b) = (q - p) • (a * b) + b := by rw [← mul_assoc, H.ha]; simp [add_mul]
  have a4 : a * (b * a) = a * b * a := (mul_assoc _ _ _).symm
  have a5 : a * (a * b * a) = (q - p) • (a * b * a) + b * a := by
    rw [mul_assoc a b a, ← mul_assoc a a, H.ha]; simp [add_mul]
  have b3 : b * (a * b) = a * b * a := by rw [H.hab, mul_assoc]
  have b4 : b * (b * a) = (q - p) • (b * a) + a := by rw [← mul_assoc, H.hb]; simp [add_mul]
  have b5 : b * (a * b * a) = (q - p) • (a * b * a) + a * b := by
    rw [H.hab, mul_assoc b a b, ← mul_assoc b b, H.hb]; simp [add_mul]
  have ba3 : b * a * b = a * b * a := H.hab.symm
  have key : ∀ c d : Fin 6 → R, c 0 • (1 : A) + c 1 • a + c 2 • b + c 3 • (a * b) + c 4 • (b * a)
      + c 5 • (a * b * a) = d 0 • (1 : A) + d 1 • a + d 2 • b + d 3 • (a * b) + d 4 • (b * a)
      + d 5 • (a * b * a) → c = d := fun c d hcd => coef H (by
    simpa [Fin.sum_univ_six, words, six] using hcd)
  cases s <;> cases t <;>
    simp only [cr, ite_true, Bool.false_eq_true, ite_false, ea] at hbr h1 h2 ⊢
  · -- both negative
    obtain ⟨z, hz⟩ : ∃ z, z = x * y * x := ⟨_, rfl⟩
    obtain ⟨r, hr⟩ : ∃ r, r = q - p := ⟨_, rfl⟩
    have hS : stateSum x y (a - (q - p) • (1 : A)) (b - (q - p) • (1 : A))
        = (1 - r * x - r * y + 2 * r ^ 2 * (x * y) - (r ^ 3 + r) * z) • (1 : A)
          + (x - 2 * r * (x * y) + r ^ 2 * z) • a + (y - 2 * r * (x * y) + r ^ 2 * z) • b
          + (x * y - r * z) • (a * b) + (x * y - r * z) • (b * a) + z • (a * b * a) := by
      simp only [stateSum, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, H.ha,
        ← hr, hz]
      module
    set s0 := 1 - r * x - r * y + 2 * r ^ 2 * (x * y) - (r ^ 3 + r) * z with d0
    set s1 := x - 2 * r * (x * y) + r ^ 2 * z with d1
    set s2 := y - 2 * r * (x * y) + r ^ 2 * z with d2
    set s3 := x * y - r * z with d3
    rw [hS] at h1 h2
    have k1 := key (six s1 (s0 + r * s1) s3 (s2 + r * s3) z (s3 + r * z))
      (six (-p * s0) (-p * s1) (-p * s2) (-p * s3) (-p * s3) (-p * z)) (by
        simp only [mul_add, mul_smul_comm, mul_one, H.ha, a3, a4, a5, ← hr] at h1
        simp only [six]
        linear_combination (norm := module) h1)
    have k2 := key (six s2 s3 (s0 + r * s2) z (s1 + r * s3) (s3 + r * z))
      (six (-p * s0) (-p * s1) (-p * s2) (-p * s3) (-p * s3) (-p * z)) (by
        simp only [mul_add, mul_smul_comm, mul_one, H.hb, b3, b4, b5, ← hr] at h2
        simp only [six]
        linear_combination (norm := module) h2)
    have u5 := congrFun k1 5
    have u3 := congrFun k1 3
    have u1 := congrFun k1 1
    have v4 := congrFun k2 4
    simp only [six] at u5 u3 u1 v4
    have m3 : s3 = -q * z := by linear_combination u5 - z * hr
    have m2 : s2 = q ^ 2 * z := by linear_combination u3 - s3 * hr - q * m3
    have m1 : s1 = q ^ 2 * z := by linear_combination v4 - s3 * hr - q * m3
    have m0 : s0 = -q ^ 3 * z := by linear_combination u1 - s1 * hr - q * m1
    have mxy : x * y = -p * z := by linear_combination m3 - d3 + z * hr
    have mx : x = p ^ 2 * z := by
      rw [hr] at d1; linear_combination m1 - d1 + 2 * (q - p) * mxy
    have my : y = p ^ 2 * z := by
      rw [hr] at d2; linear_combination m2 - d2 + 2 * (q - p) * mxy
    have one : p ^ 3 * z = -1 := by
      rw [hr] at d0
      linear_combination m0 - d0 + (q - p) * mx + (q - p) * my - 2 * (q - p) ^ 2 * mxy
        - ((q - p) * z) * h
    have hzq : z = -q ^ 3 := by
      linear_combination q ^ 3 * one - z * (q ^ 2 * p ^ 2 + q * p + 1) * h
    have hx : x = -q := by
      rw [mx, hzq]; linear_combination (-q) * (q * p + 1) * h
    have hy : y = -q := by
      rw [my, hzq]; linear_combination (-q) * (q * p + 1) * h
    refine ⟨trivial, by simp, fun _ => ⟨hx, hy, ?_⟩⟩
    rw [← alt_neg_lift h H.ha, ea, ea, hx, hy]
    simp only [stateSum, alt]
    module
  · -- `a` negative, `b` positive
    exfalso
    have k := key (six 0 0 ((q - p) ^ 2) (-(q - p)) (-(q - p)) 1)
      (six (-(q - p)) 0 (-(q - p) ^ 2) 0 0 1)
      (by
        simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, H.hb,
          ba3] at hbr
        simp only [six]
        linear_combination (norm := module) hbr)
    have := congrFun k 0
    simp only [six] at this
    exact hqp (by linear_combination this)
  · -- `a` positive, `b` negative
    exfalso
    have k := key (six (-(q - p)) (-(q - p) ^ 2) 0 0 0 1)
      (six 0 ((q - p) ^ 2) 0 (-(q - p)) (-(q - p)) 1)
      (by
        simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, H.ha,
          ba3] at hbr
        simp only [six]
        linear_combination (norm := module) hbr)
    have := congrFun k 0
    simp only [six] at this
    exact hqp (by linear_combination -this)
  · -- both positive
    have k1 := key (six x (1 + (q - p) * x) (x * y) (y + (q - p) * (x * y)) (x * y * x)
        (x * y + (q - p) * (x * y * x)))
      (six (-p) (-p * x) (-p * y) (-p * (x * y)) (-p * (x * y)) (-p * (x * y * x))) (by
        simp only [stateSum, mul_add, mul_smul_comm, mul_one, H.ha, a3, a4, a5] at h1
        simp only [six]
        linear_combination (norm := module) h1)
    have k2 := key (six y (x * y) (1 + (q - p) * y) (x * y * x) (x + (q - p) * (x * y))
        (x * y + (q - p) * (x * y * x)))
      (six (-p) (-p * x) (-p * y) (-p * (x * y)) (-p * (x * y)) (-p * (x * y * x))) (by
        simp only [stateSum, mul_add, mul_smul_comm, mul_one, H.hb, b3, b4, b5] at h2
        simp only [six]
        linear_combination (norm := module) h2)
    have hx : x = -p := by simpa [six] using congrFun k1 0
    have hy : y = -p := by simpa [six] using congrFun k2 0
    refine ⟨trivial, fun _ => ⟨hx, hy, ?_⟩, by simp⟩
    rw [hx, hy]
    simp only [stateSum, alt]
    module

/-- Both facts together. The first excludes the odd powers `u = q ^ n` and `u = p ^ n` for every
unit `q`, the second (under `q ≠ p`) leaves `u = 1` and `u = q ^ 6`. The last clause writes the
singlet `S = alt (-p) a b` over the six word lengths `0, 1, 1, 2, 2, 3` and equates its scalar
`c = (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)` (satisfying `q ^ 3 * c = [3]_q!`) to
`1 + 2 * x ^ 2 + 2 * x ^ 4 + x ^ 6 = ∑ i, x ^ (2 * wordLen i)` at `x = -p`. -/
theorem sum_over_orderings (H : IsHecke q p a b C) :
    (∀ θ : R →+* R, θ q = -q → ∀ w : Fin 6 → A, (∀ i, w i ∈ braids q p a b) → w 0 = 1 →
      (∀ c d : Fin 6 → R, ∑ i, c i • w i = ∑ i, d i • w i → c = d) →
      ∀ (c : Fin 6 → R) (u : R), c 0 = 1 →
      u • alt (-p) a b = ∑ i, c i • w i →
      θ u = u ∧ ∀ n : ℕ, Odd n → u = q ^ n ∨ u = p ^ n → (2 : R) = 0) ∧
    (q ≠ p → ∀ (s t : Bool) (x y : R),
      cr q p s a * cr q p t b * cr q p s a = cr q p t b * cr q p s a * cr q p t b →
      a * stateSum x y (cr q p s a) (cr q p t b)
        = (-p) • stateSum x y (cr q p s a) (cr q p t b) →
      b * stateSum x y (cr q p s a) (cr q p t b)
        = (-p) • stateSum x y (cr q p s a) (cr q p t b) →
      s = t ∧
        (s = true → x = -p ∧ y = -p ∧ stateSum x y (cr q p s a) (cr q p t b) = alt (-p) a b) ∧
        (s = false → x = -q ∧ y = -q ∧
          stateSum x y (cr q p s a) (cr q p t b) = q ^ 6 • alt (-p) a b)) ∧
    (alt (-p) a b = ∑ i : Fin 6, (-p) ^ wordLen i • words a b i ∧
      alt (-p) a b * alt (-p) a b = ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) • alt (-p) a b ∧
      q ^ 3 * ((1 + p ^ 2) * (1 + p ^ 2 + p ^ 4)) = (q + p) * (q ^ 2 + 1 + p ^ 2) ∧
      (1 + p ^ 2) * (1 + p ^ 2 + p ^ 4) = 1 + 2 * (-p) ^ 2 + 2 * (-p) ^ 4 + (-p) ^ 6 ∧
      1 + 2 * (-p) ^ 2 + 2 * (-p) ^ 4 + (-p) ^ 6 = ∑ i : Fin 6, (-p) ^ (2 * wordLen i)) := by
  refine ⟨fun θ hq w hw w0 hi c u c0 h => ?_,
    fun hqp s t x y hbr h1 h2 => uniform H hqp hbr h1 h2, ?_⟩
  · have e := scale_even H hq hw w0 hi c0 h
    refine ⟨e, fun n hn hu => ?_⟩
    rcases hu with rfl | rfl
    · exact (odd_power H.unit hq hn).1 e
    · exact (odd_power H.unit hq hn).2 e
  · refine ⟨?_, alt_sq H.unit H.ha H.hb H.hab, ?_, by ring, ?_⟩
    · simp only [alt, words, wordLen, six, Fin.sum_univ_six]
      module
    · linear_combination (p^5*q^2 + p^4*q + 2*p^3*q^2 + p^3 + 2*p^2*q + 2*p*q^2 + p + q) * H.unit
    · simp only [Fin.sum_univ_six, wordLen, six]
      ring

end QOU.PreTranscription.SingletSumOverOrderings
