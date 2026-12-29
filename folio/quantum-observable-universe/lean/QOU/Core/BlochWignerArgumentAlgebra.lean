import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Core.BlochWignerArgumentAlgebra — the algebra around the Bloch–Wigner function

Algebraic lemmas extracted from the Bloch–Wigner modules of `QOU/Transcendental/`
(per-theorem transcendental strangler, batch 2, bean `qou-tnz8`; owner 2026-12-04, §7e of
`skills/local/qou-lean-rules.md`). In their source files they were stated over `ℂ`
(or over a field). Nothing in them uses analysis, so they hold over any commutative ring,
with each denominator `d` replaced by an explicit inverse `e`, `d · e = 1`. The forms the
`ℂ` callers use are stated with `Ring.inverse` and unit hypotheses, still over a
commutative ring; a caller recovers `x⁻¹` and `/` with `Ring.inverse_eq_inv`.

What they say, in words:

* **Suslin's five arguments are exceptional units.** If `x`, `1 − x`, `y`, `1 − y` and
  `x − y` are units, then each of the three derived arguments `y/x`,
  `(1 − x⁻¹)/(1 − y⁻¹)` and `(1 − x)/(1 − y)` is a unit `u` with `1 − u` a unit too.
  In a nontrivial ring (e.g. a field): none of them is `0` or `1`. The middle one
  equals `(1 − x)y/((1 − y)x)` and its complement is `(x − y)/((1 − y)x)` (from `BlochWignerFiveTermInstance` and
  `BlochGroupComplex`).
* **The three shapes of an ideal tetrahedron multiply to `−1`:**
  `z · 1/(1 − z) · (1 − 1/z) = −1` (from `BlochWignerLobachevsky`).
* **Landen's substitution.** `z = y/(y − 1)` carries a root of the `5₂` saddle cubic
  `y³ − 2y² + 3y − 1` to a root of the shape cubic `z³ − z² + 1`
  (from `BlochWignerLobachevsky`).
* **Linear combinations through an additive map** (the `Im`-bookkeeping of the
  five-term gradient, from `BlochWignerFiveTermInstance`).
* **Unique factorisation of `2ᵃ3ᵇ`** (from `BlochGroupComplex`, where it gives the
  `ℚ`-independence of `log 2` and `log 3`).

The analytic statements they serve (the five-term relation for the Bloch–Wigner
function, the regulator, the dihedral-angle sum) stay in `QOU/Transcendental/`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.BlochWignerArgumentAlgebra

/-! ## Suslin's five-term arguments, over a commutative ring -/

section FiveTermRing

variable {R : Type*} [CommRing R] {x y a b c d e : R}

/-- **The middle argument, rewritten.** If `x a = 1`, `y b = 1`, `(1 − b) c = 1` and
`((1 − y) x) d = 1`, then `(1 − a) c = (1 − x) y d`; in field notation,
`(1 − x⁻¹)/(1 − y⁻¹) = (1 − x) y/((1 − y) x)`. -/
theorem f4_eq_of_inv (ha : x * a = 1) (hb : y * b = 1) (hc : (1 - b) * c = 1)
    (hd : (1 - y) * x * d = 1) : (1 - a) * c = (1 - x) * y * d := by
  have hc' : c = -(y * x * d) := by
    linear_combination (-c) * hd - x * d * y * hc - x * d * c * hb
  rw [hc']
  linear_combination y * d * ha

/-- **The middle argument's complement.** If `((1 − y) x) d = 1`, then
`1 − (1 − x) y d = (x − y) d`; in field notation,
`1 − (1 − x) y/((1 − y) x) = (x − y)/((1 − y) x)`. -/
theorem one_sub_f4_of_inv (hd : (1 - y) * x * d = 1) :
    1 - (1 - x) * y * d = (x - y) * d := by
  linear_combination -hd

/-- **Suslin's five arguments are exceptional units.** Let `x a = 1`, `y b = 1`,
`(1 − y) e = 1` and `(1 − b) c = 1`, and let `1 − x` and `x − y` be units. Then the
three derived arguments `u₃ = y a` (`= y/x`), `u₄ = (1 − a) c` (`= (1 − x⁻¹)/(1 − y⁻¹)`)
and `u₅ = (1 − x) e` (`= (1 − x)/(1 − y)`) are units, and so are `1 − u₃`, `1 − u₄`,
`1 − u₅`. -/
theorem fiveArgs_isUnit (ha : x * a = 1) (hb : y * b = 1) (he : (1 - y) * e = 1)
    (hc : (1 - b) * c = 1) (h1x : IsUnit (1 - x)) (hxy : IsUnit (x - y)) :
    (IsUnit (y * a) ∧ IsUnit (1 - y * a)) ∧
      (IsUnit ((1 - a) * c) ∧ IsUnit (1 - (1 - a) * c)) ∧
      (IsUnit ((1 - x) * e) ∧ IsUnit (1 - (1 - x) * e)) := by
  have ua : IsUnit a := IsUnit.of_mul_eq_one_right (b := a) x ha
  have uy : IsUnit y := IsUnit.of_mul_eq_one (a := y) b hb
  have ue : IsUnit e := IsUnit.of_mul_eq_one_right (b := e) (1 - y) he
  have uc : IsUnit c := IsUnit.of_mul_eq_one_right (b := c) (1 - b) hc
  have hc' : c = -(y * e) := by
    linear_combination (-c) * he - e * y * hc - e * c * hb
  refine ⟨⟨uy.mul ua, ?_⟩, ⟨?_, ?_⟩, ⟨h1x.mul ue, ?_⟩⟩
  · rw [show 1 - y * a = (x - y) * a by linear_combination -ha]
    exact hxy.mul ua
  · rw [show 1 - a = -((1 - x) * a) by linear_combination -ha]
    exact (h1x.mul ua).neg.mul uc
  · rw [show 1 - (1 - a) * c = (x - y) * a * e by
      rw [hc']; linear_combination -he - e * ha]
    exact (hxy.mul ua).mul ue
  · rw [show 1 - (1 - x) * e = (x - y) * e by linear_combination -he]
    exact hxy.mul ue

end FiveTermRing

/-! ## The forms used by the `ℂ` callers, with `Ring.inverse`

`Ring.inverse x` is the inverse of `x` when `x` is a unit and `0` otherwise; over a field it
is `x⁻¹` (`Ring.inverse_eq_inv`), so a `ℂ` caller reads these statements in field notation
with `simp only [Ring.inverse_eq_inv, div_eq_mul_inv]`. -/

section FiveTermInverse

variable {R : Type*} [CommRing R] {x y : R}

/-- If `y` and `1 − y` are units, so is `1 − y⁻¹` (it equals `−(1 − y)·y⁻¹`). -/
theorem one_sub_inverse_isUnit (hy : IsUnit y) (hy1 : IsUnit (1 - y)) :
    IsUnit (1 - Ring.inverse y) := by
  rw [show 1 - Ring.inverse y = -((1 - y) * Ring.inverse y) by
    linear_combination -(Ring.mul_inverse_cancel y hy)]
  exact (hy1.mul hy.ringInverse).neg

/-- **The middle argument, rewritten.** For units `x`, `y`, `1 − y`:
`(1 − x⁻¹)/(1 − y⁻¹) = (1 − x) y/((1 − y) x)` (inverses by `Ring.inverse`). -/
theorem f4_eq (hx : IsUnit x) (hy : IsUnit y) (hy1 : IsUnit (1 - y)) :
    (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y)
      = (1 - x) * y * Ring.inverse ((1 - y) * x) :=
  f4_eq_of_inv (Ring.mul_inverse_cancel x hx) (Ring.mul_inverse_cancel y hy)
    (Ring.mul_inverse_cancel _ (one_sub_inverse_isUnit hy hy1))
    (Ring.mul_inverse_cancel _ (hy1.mul hx))

/-- **The middle argument's complement.** If `(1 − y) x` is a unit:
`1 − (1 − x) y/((1 − y) x) = (x − y)/((1 − y) x)` (inverse by `Ring.inverse`). -/
theorem one_sub_f4 (hx : IsUnit x) (hy1 : IsUnit (1 - y)) :
    1 - (1 - x) * y * Ring.inverse ((1 - y) * x) = (x - y) * Ring.inverse ((1 - y) * x) :=
  one_sub_f4_of_inv (Ring.mul_inverse_cancel _ (hy1.mul hx))

/-- In a nontrivial ring, if `u` and `1 − u` are units then `u ≠ 0` and `u ≠ 1`. -/
theorem ne_zero_ne_one_of_isUnit [Nontrivial R] {u : R} (h : IsUnit u ∧ IsUnit (1 - u)) :
    u ≠ 0 ∧ u ≠ 1 :=
  ⟨h.1.ne_zero, fun h1 => h.2.ne_zero (by rw [h1, sub_self])⟩

/-- **Suslin's five arguments avoid `0` and `1`.** In a nontrivial commutative ring, if `x`,
`1 − x`, `y`, `1 − y` and `x − y` are units, none of `y/x`, `(1 − x⁻¹)/(1 − y⁻¹)`,
`(1 − x)/(1 − y)` is `0` or `1` (inverses by `Ring.inverse`). Over a field the hypotheses
say `x, y ∉ {0, 1}` and `x ≠ y`. -/
theorem args_ok [Nontrivial R] (hx : IsUnit x) (h1x : IsUnit (1 - x)) (hy : IsUnit y)
    (h1y : IsUnit (1 - y)) (hxy : IsUnit (x - y)) :
    (y * Ring.inverse x ≠ 0 ∧ y * Ring.inverse x ≠ 1) ∧
    ((1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) ≠ 0 ∧
      (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) ≠ 1) ∧
    ((1 - x) * Ring.inverse (1 - y) ≠ 0 ∧ (1 - x) * Ring.inverse (1 - y) ≠ 1) := by
  obtain ⟨h3, h4, h5⟩ :=
    fiveArgs_isUnit (Ring.mul_inverse_cancel x hx) (Ring.mul_inverse_cancel y hy)
      (Ring.mul_inverse_cancel _ h1y)
      (Ring.mul_inverse_cancel _ (one_sub_inverse_isUnit hy h1y)) h1x hxy
  exact ⟨ne_zero_ne_one_of_isUnit h3, ne_zero_ne_one_of_isUnit h4,
    ne_zero_ne_one_of_isUnit h5⟩

/-- `args_ok` with the five unit hypotheses bundled as one conjunction (over a field, the
shape of the `Admissible` predicate of the pre-Bloch group). -/
theorem fiveArgs_admissible [Nontrivial R]
    (h : IsUnit x ∧ IsUnit (1 - x) ∧ IsUnit y ∧ IsUnit (1 - y) ∧ IsUnit (x - y)) :
    (y * Ring.inverse x ≠ 0 ∧ y * Ring.inverse x ≠ 1) ∧
    ((1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) ≠ 0 ∧
      (1 - Ring.inverse x) * Ring.inverse (1 - Ring.inverse y) ≠ 1) ∧
    ((1 - x) * Ring.inverse (1 - y) ≠ 0 ∧ (1 - x) * Ring.inverse (1 - y) ≠ 1) :=
  args_ok h.1 h.2.1 h.2.2.1 h.2.2.2.1 h.2.2.2.2

end FiveTermInverse

/-! ## Ideal-tetrahedron shapes and Landen's substitution -/

section Shapes

variable {R : Type*} [CommRing R]

/-- **The three shapes multiply to `−1`.** If `u (1 − z) = 1` and `w z = 1`, then
`z · u · (1 − w) = −1`; in field notation `z · 1/(1 − z) · (1 − 1/z) = −1`. -/
theorem tet_shape_prod_of_inv {z u w : R} (hu : u * (1 - z) = 1) (hw : w * z = 1) :
    z * u * (1 - w) = -1 := by
  linear_combination (-u) * hw - hu

/-- **The three shapes multiply to `−1`, with `Ring.inverse`.** If `z` and `1 − z` are
units: `z · 1/(1 − z) · (1 − 1/z) = −1` (inverses by `Ring.inverse`; over a field, for
`z ∉ {0, 1}`). -/
theorem tet_shape_prod (z : R) (hz : IsUnit z) (h1z : IsUnit (1 - z)) :
    z * Ring.inverse (1 - z) * (1 - Ring.inverse z) = -1 :=
  tet_shape_prod_of_inv (Ring.inverse_mul_cancel _ h1z) (Ring.inverse_mul_cancel _ hz)

/-- **Landen's substitution, over a commutative ring.** If `(y − 1) e = 1` and
`y³ − 2y² + 3y − 1 = 0`, then `z = y e` satisfies `z³ − z² + 1 = 0`. -/
theorem landen_root_of_inv {y e : R} (he : (y - 1) * e = 1)
    (h : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) : (y * e) ^ 3 - (y * e) ^ 2 + 1 = 0 := by
  linear_combination e ^ 3 * h
    + ((y * e) ^ 2 - 1 - (y - 1) * e - ((y - 1) * e) ^ 2) * he

/-- **Landen's substitution, with `Ring.inverse`.** If `y − 1` is a unit and `y` is a root
of the `5₂` saddle cubic `y³ − 2y² + 3y − 1`, then `z = y/(y − 1)` is a root of the shape
cubic `z³ − z² + 1` (inverse by `Ring.inverse`; over a field, for `y ≠ 1`). (The unfolded
form of `fiveTwoSaddleCubic` / `fiveTwoShapeCubic`.) -/
theorem landen_root (y : R) (hy : IsUnit (y - 1))
    (h : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0) :
    (y * Ring.inverse (y - 1)) ^ 3 - (y * Ring.inverse (y - 1)) ^ 2 + 1 = 0 :=
  landen_root_of_inv (Ring.mul_inverse_cancel _ hy) h

end Shapes

/-! ## Linear combinations through an additive map -/

section AddHom

variable {R M : Type*} [CommRing R] [AddCommGroup M]

/-- If `a + b − c + e = 0` in a ring `R` and `φ : R →+ M` is additive, then
`φ(a v) − 0 + φ(b v) − φ(c v) + φ(e v) = 0` for every `v`. (With `φ = Im` this is the
bookkeeping of the five-term `x`-gradient.) -/
theorem addHom_comb (φ : R →+ M) {a b c e : R} (h : a + b - c + e = 0) (v : R) :
    φ (a * v) - 0 + φ (b * v) - φ (c * v) + φ (e * v) = 0 := by
  have h2 := congrArg (fun K => φ (K * v)) h
  simp only [add_mul, sub_mul, zero_mul, map_add, map_sub, map_zero] at h2
  rw [sub_zero]; exact h2

/-- If `−a + b − c + e = 0` and `φ` is additive, then
`0 − φ(a v) + φ(b v) − φ(c v) + φ(e v) = 0` (the `y`-gradient bookkeeping). -/
theorem addHom_comb2 (φ : R →+ M) {a b c e : R} (h : -a + b - c + e = 0) (v : R) :
    0 - φ (a * v) + φ (b * v) - φ (c * v) + φ (e * v) = 0 := by
  have h2 := congrArg (fun K => φ (K * v)) h
  simp only [add_mul, sub_mul, neg_mul, zero_mul, map_add, map_sub, map_neg, map_zero] at h2
  rw [zero_sub]; exact h2

end AddHom

/-! ## Unique factorisation of `2ᵃ 3ᵇ` -/

/-- `2ᵃ 3ᵇ = 2ᶜ 3ᵈ` in `ℕ` forces `a = c` and `b = d` (read off the `2`-adic and
`3`-adic valuations). -/
theorem two_three_pow_inj {a b c d : ℕ} (h : 2 ^ a * 3 ^ b = 2 ^ c * 3 ^ d) :
    a = c ∧ b = d := by
  have h2 : ∀ m n : ℕ, padicValNat 2 (2 ^ m * 3 ^ n) = m := by
    intro m n
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    rw [padicValNat.mul (by positivity) (by positivity), padicValNat.prime_pow,
      padicValNat.eq_zero_of_not_dvd, add_zero]
    intro hd
    exact absurd ((Nat.Prime.dvd_of_dvd_pow Nat.prime_two hd)) (by norm_num)
  have h3 : ∀ m n : ℕ, padicValNat 3 (2 ^ m * 3 ^ n) = n := by
    intro m n
    have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    rw [padicValNat.mul (by positivity) (by positivity), padicValNat.prime_pow,
      padicValNat.eq_zero_of_not_dvd, zero_add]
    intro hd
    exact absurd ((Nat.Prime.dvd_of_dvd_pow Nat.prime_three hd)) (by norm_num)
  exact ⟨by rw [← h2 a b, h, h2], by rw [← h3 a b, h, h3]⟩

end QOU.Core.BlochWignerArgumentAlgebra
