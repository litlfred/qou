import Mathlib.Tactic

/-!
# A square ring and a triangular ring in the two-dimensional block of three strands

`s0`, `s1` are the two crossings in any algebra `A` over a commutative ring `k`, with the Hecke
relation `s² = h s + 1`, the braid relation, and the relation `y² + y + 1 = 0` for `y = s0 s1`,
which holds in the two-dimensional block (`Model.coxeter`). `h` is `q - q⁻¹`.

* The electron word `x = s0 s1 s0` has `x² = 1` and `y` has `y² + y + 1 = 0`, for every `h`.
* The norm of `a + b x - c y` is `a² - b² + c² + a c - h b c` (`strand_norm`). With `i² = -1` in
  the ring, `b ↦ i b` turns it into `a² + b² + c² + a c + s b c` with `s² = -h²`.
* For `s² = 1` that form is the face-centred cubic one (`fcc_norm`, `fcc_unique`). This is
  `q⁴ - q² + 1 = 0` (`fcc_value_iff`), which no ordered ring meets (`no_ordered_fcc`).
* Two mirrors `x`, `y x y⁻¹` of the three strands meet at an angle with `2 cos = 1 + h²`, up to
  sign, the trace of the photon letter (`photon_letter`); `side_of_angle` gives the side of the
  equilateral triangle they bound.

No measured value enters.
-/

namespace QOU.BraidsAndKnots.ThreeStrandRings

section Strands
variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {s0 s1 : A} {h : k}

theorem sq_eq {B : Type*} [AddCommGroup B] {a b c : B} (h : a + b + c = 0) : a = -b - c := by
  rw [← sub_eq_zero, ← h]; abel

theorem electron_sq (hb : s0 * s1 * s0 = s1 * s0 * s1)
    (hy : s0 * s1 * (s0 * s1) + s0 * s1 + 1 = 0) :
    s0 * s1 * s0 * (s0 * s1 * s0) = 1 := by
  have e : s0 * s1 * s0 * (s0 * s1 * s0) = s0 * s1 * (s0 * s1) * (s0 * s1) := by
    calc _ = s0 * s1 * s0 * (s1 * s0 * s1) := by rw [hb]
      _ = _ := by simp only [mul_assoc]
  have y2 : s0 * s1 * (s0 * s1) = -(s0 * s1) - 1 := sq_eq hy
  rw [e, y2, sub_mul, neg_mul, y2, one_mul]; abel

/-- The crossing sum that fixes the pair value of the two rings. -/
theorem pair_value (h1 : s1 * s1 = h • s1 + 1)
    (hb : s0 * s1 * s0 = s1 * s0 * s1) (hy : s0 * s1 * (s0 * s1) + s0 * s1 + 1 = 0) :
    s0 * s1 * s0 * (1 + s0 * s1) + s0 * s1 * (s0 * s1 * s0) = -(h • (1 : A)) := by
  have y2 : 1 + s0 * s1 = -(s0 * s1 * (s0 * s1)) := by rw [sq_eq hy]; abel
  have xx := electron_sq hb hy
  -- `x y² = s1` and `y x = s1⁻¹ = s1 - h`
  have a : s0 * s1 * s0 * (s0 * s1 * (s0 * s1)) = s1 := by
    calc _ = s0 * s1 * s0 * (s0 * s1 * s0) * s1 := by simp only [mul_assoc]
      _ = _ := by rw [xx, one_mul]
  have b : s1 * (s0 * s1 * (s0 * s1 * s0)) = 1 := by
    calc _ = s1 * s0 * s1 * (s0 * s1 * s0) := by simp only [mul_assoc]
      _ = _ := by rw [← hb, xx]
  have c : (s1 - h • (1 : A)) * s1 = 1 := by
    rw [sub_mul, h1, smul_mul_assoc, one_mul]; abel
  have d : s0 * s1 * (s0 * s1 * s0) = s1 - h • (1 : A) := by
    calc _ = (s1 - h • (1 : A)) * s1 * (s0 * s1 * (s0 * s1 * s0)) := by rw [c, one_mul]
      _ = _ := by rw [mul_assoc, b, mul_one]
  rw [y2, mul_neg, a, d]; abel

/-- `u² = e`, `w² = w - 1`, conjugates `-u` and `1 - w`, pair value `s`. -/
theorem norm_form {u w : A} (a b c e s : k) (hu : u * u = e • (1 : A)) (hw : w * w = w - 1)
    (hs : u * (1 - w) - w * u = s • (1 : A)) :
    (a • (1 : A) + b • u + c • w) * (a • (1 : A) - b • u + c • (1 - w))
      = (a ^ 2 - e * b ^ 2 + c ^ 2 + a * c + s * b * c) • (1 : A) := by
  have t : w * u = u - u * w - s • (1 : A) := by rw [← hs]; noncomm_ring
  simp only [mul_add, add_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul,
    smul_sub, hu, hw, t]
  module

theorem strand_norm (h1 : s1 * s1 = h • s1 + 1)
    (hb : s0 * s1 * s0 = s1 * s0 * s1) (hy : s0 * s1 * (s0 * s1) + s0 * s1 + 1 = 0) (a b c : k) :
    (a • (1 : A) + b • (s0 * s1 * s0) + c • -(s0 * s1)) *
        (a • (1 : A) - b • (s0 * s1 * s0) + c • (1 - -(s0 * s1)))
      = (a ^ 2 - b ^ 2 + c ^ 2 + a * c - h * b * c) • (1 : A) := by
  have y2 : s0 * s1 * (s0 * s1) = -(s0 * s1) - 1 := sq_eq hy
  have := norm_form (u := s0 * s1 * s0) (w := -(s0 * s1)) a b c 1 (-h)
    (by rw [electron_sq hb hy, one_smul]) (by rw [neg_mul_neg, y2])
    (by rw [sub_neg_eq_add, neg_mul, sub_neg_eq_add, pair_value h1 hb hy, neg_smul])
  rw [this]; congr 1; ring

/-- The photon letter `s0 s1⁻¹ = s0 (s1 - h)` plus its inverse `s1 (s0 - h)` is `-(1 + h²)`. -/
theorem photon_letter (h1 : s1 * s1 = h • s1 + 1) (h0 : s0 * s0 = h • s0 + 1)
    (hy : s0 * s1 * (s0 * s1) + s0 * s1 + 1 = 0) :
    s0 * (s1 - h • (1 : A)) + s1 * (s0 - h • (1 : A)) = -((1 + h ^ 2) • (1 : A)) := by
  -- `(s1 - h)(s0 - h)` inverts `y`, and so does `-y - 1`
  have inv : s0 * s1 * ((s1 - h • (1 : A)) * (s0 - h • (1 : A))) = 1 := by
    have c1 : s1 * (s1 - h • (1 : A)) = 1 := by rw [mul_sub, h1, mul_smul_comm, mul_one]; abel
    have c0 : s0 * (s0 - h • (1 : A)) = 1 := by rw [mul_sub, h0, mul_smul_comm, mul_one]; abel
    calc _ = s0 * (s1 * (s1 - h • (1 : A))) * (s0 - h • (1 : A)) := by simp only [mul_assoc]
      _ = 1 := by rw [c1, mul_one, c0]
  have inv' : (-(s0 * s1) - 1) * (s0 * s1) = 1 := by
    rw [sub_mul, neg_mul, sq_eq hy, one_mul]; abel
  have e : (s1 - h • (1 : A)) * (s0 - h • (1 : A)) = -(s0 * s1) - 1 := by
    calc _ = (-(s0 * s1) - 1) * (s0 * s1) * ((s1 - h • (1 : A)) * (s0 - h • (1 : A))) := by
          rw [inv', one_mul]
      _ = _ := by rw [mul_assoc, inv, mul_one]
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, smul_sub,
    smul_smul] at e ⊢
  have e' : s1 * s0 = -(s0 * s1) - 1 + h • s1 + h • s0 - (h * h) • (1 : A) := by rw [← e]; abel
  rw [e']; module
end Strands

/-! ### The block exists for every unit `q` -/
namespace Model
variable {k : Type*} [CommRing k] (q p : k)

def s0 : Module.End k (k × k) :=
  ((q • LinearMap.fst k k k + LinearMap.snd k k k).prod (-p • LinearMap.snd k k k))
def s1 : Module.End k (k × k) :=
  ((-p • LinearMap.fst k k k).prod (LinearMap.fst k k k + q • LinearMap.snd k k k))

theorem hecke (hq : q * p = 1) : s0 q p * s0 q p = (q - p) • s0 q p + 1 ∧
    s1 q p * s1 q p = (q - p) • s1 q p + 1 := by
  constructor <;> ext <;> simp [s0, s1] <;> first | ring1 | linear_combination hq
theorem braid (hq : q * p = 1) : s0 q p * s1 q p * s0 q p = s1 q p * s0 q p * s1 q p := by
  ext <;> simp [s0, s1] <;>
    first
      | ring1
      | linear_combination hq
      | linear_combination (-1 : k) * hq
      | linear_combination (q + p) * hq
      | linear_combination (-(q + p)) * hq
theorem coxeter (hq : q * p = 1) :
    s0 q p * s1 q p * (s0 q p * s1 q p) + s0 q p * s1 q p + 1 = 0 := by
  ext <;> simp [s0, s1] <;>
    first
      | ring1
      | linear_combination hq
      | linear_combination (-1 : k) * hq
      | linear_combination (q * p - 3) * hq
      | linear_combination (q * p - 1) * hq
      | linear_combination (q * p - 2) * hq
      | linear_combination q * hq
      | linear_combination (-q) * hq
      | linear_combination p * hq
      | linear_combination (-p) * hq
      | linear_combination (2 * p) * hq
      | linear_combination (2 * q) * hq
      | linear_combination (-2 * q) * hq
end Model

section Forms
variable {R : Type*} [CommRing R]

/-- `b ↦ i b` turns the strand form into the positive one, with pair value `-(i h)`. -/
theorem to_pair_value (i a b c h : R) (hi : i ^ 2 = -1) :
    a ^ 2 - (i * b) ^ 2 + c ^ 2 + a * c - h * (i * b) * c
      = a ^ 2 + b ^ 2 + c ^ 2 + a * c + (-(i * h)) * b * c := by linear_combination -b ^ 2 * hi
theorem pair_sq (i h : R) (hi : i ^ 2 = -1) : (-(i * h)) ^ 2 = -h ^ 2 := by
  linear_combination h ^ 2 * hi
theorem fcc_value_iff {q p : R} (hq : q * p = 1) :
    -(q - p) ^ 2 = 1 ↔ q ^ 4 - q ^ 2 + 1 = 0 := by
  constructor
  · intro h; linear_combination (-q ^ 2) * h + (-(q * p) - 1 + 2 * q ^ 2) * hq
  · intro h; linear_combination (-p ^ 2) * h + (q ^ 2 * (q * p + 1) - (q * p - 1)) * hq
theorem fcc_norm (a b c : R) :
    2 * (a ^ 2 + b ^ 2 + c ^ 2 + a * c + 1 * b * c) = (a + b + c) ^ 2 + (a - b) ^ 2 + c ^ 2 := by
  ring
/-- Every point with even coordinate sum comes from exactly one `(a, b, c)`. -/
theorem fcc_unique (x y z : ℤ) (h : Even (x + y + z)) :
    ∃! t : ℤ × ℤ × ℤ, t.1 + t.2.1 + t.2.2 = x ∧ t.1 - t.2.1 = y ∧ t.2.2 = z := by
  obtain ⟨m, hm⟩ := h
  refine ⟨(m - z, x - m, z), ⟨by simp, by simp; omega, rfl⟩, ?_⟩
  rintro ⟨a, b, c⟩ ⟨h1, h2, h3⟩
  simp only [Prod.mk.injEq] at *; omega
theorem fcc_even (a b c : ℤ) : Even ((a + b + c) + (a - b) + c) := ⟨a + c, by ring⟩
/-- An equilateral hyperbolic triangle with angle cosine `t` has side with `c (1 - t) = t`, where
`c` is the hyperbolic cosine. With `2 t = 1 + h²` this is `c (1 - h²) = 1 + h²`. -/
theorem side_of_angle (t c h : R) (ht : 2 * t = 1 + h ^ 2) (hc : c * (1 - t) = t) :
    c * (1 - h ^ 2) = 1 + h ^ 2 := by linear_combination 2 * hc + (1 + c) * ht

end Forms

section Ordered
variable {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]

theorem no_ordered_fcc (h : k) : -h ^ 2 ≠ 1 := by nlinarith [sq_nonneg h]

end Ordered

/-- If all sites have the same contact directions `N`, the opposite of a direction is one too. -/
theorem same_directions {M : Type*} [AddCommGroup M] {S N : Set M} {touch : M → M → Prop}
    (sym : ∀ x y, touch x y → touch y x)
    (same : ∀ x ∈ S, ∀ d, d ∈ N ↔ (x + d ∈ S ∧ touch x (x + d))) {x : M} (hx : x ∈ S) {d : M}
    (hd : d ∈ N) : -d ∈ N ∧ x - d ∈ S := by
  obtain ⟨hy, ht⟩ := (same x hx d).1 hd
  have hn : -d ∈ N := (same (x + d) hy (-d)).2 (by
    rw [add_neg_cancel_right]; exact ⟨hx, sym _ _ ht⟩)
  exact ⟨hn, by simpa [sub_eq_add_neg] using ((same x hx (-d)).1 hn).1⟩
end QOU.BraidsAndKnots.ThreeStrandRings
