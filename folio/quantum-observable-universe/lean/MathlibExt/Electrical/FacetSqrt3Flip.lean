import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The √3 flip mesh of the chiral q-tetrahedron has positive cotangent weights for every q

Refine each facet of the chiral q-tetrahedron (side conductances `c₁₂ = c₀₃ = 1`, `c₁₃ = c₀₂ = q`,
`c₀₁ = c₂₃ = q⁻¹`) at its orthocentre `H_f` (the Kennelly q-barycentre) and flip the six old edges. The new
mesh has six centre–centre edges `H_f H_g` and twelve vertex–centre legs `v H_f`.

Every facet is the acute triangle whose angle opposite a side of conductance `c` has `cot = c / r`,
`r² = q + 1 + q⁻¹`, scaled to circumdiameter `1`. Write `q = p²`, `n = √(p⁴ + p² + 1)`,
`m = √((p² + 1)(p⁴ + 1))`; then `1 / r = p / n` and the three sines are `n / m`, `n p / m`, `n / (p² + 1)`.

**Input taken as classical, not formalised here.** In a triangle with circumdiameter `1`, `|v H| = cos V`, and the
segment `v H` makes the angle `π/2 − W` with the side `v w`. Unfolding the two facets on the hinge `v w`, the
triangle `(v, H_f, H_g)` therefore has apex angle `π − W_f − W_g` at `v`, whose cotangent is `apexCot`, and the
cotangent of its angle at `H_g` is `legCot`, written through cotangents `t` and sines `s` of the facet angles
(`cos = t · s`, valid because the facets are acute). A cotangent weight is half the sum of the two cotangents
opposite an edge.

**Statements.** Over any commutative ring `K` where `p, n, m, p² + 1, p⁴ + 1, 2` are units (with
division read as `* Ring.inverse`), each of the eighteen weights equals `r⁻¹` times a monomial: the
centre–centre edge replacing an old edge of conductance `c` has weight `c · r⁻¹`, and each leg has
weight `r⁻¹`, `q² · r⁻¹` or `q⁻² · r⁻¹` (written with `p`). Over any strict linearly ordered
commutative ring with `p, n > 0` units, every weight is positive (`all_weights_pos`): the flipped
mesh is intrinsically Delaunay (Bobenko–Springborn 2007, Prop. 17). Computation and 60-digit
cross-check: `computations/probes/facet-q-spiral/sqrt3_exact_weights.py`. Issue #11170, bean `qou-fvb0`.
-/

namespace MathlibExt.Electrical.FacetSqrt3Flip

section Ring

variable {K : Type*} [CommRing K]

local notation "inv" => Ring.inverse

private lemma ringInverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : inv a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

/-- Cotangent of the angle at `v` of the flip triangle `(v, H_f, H_g)`: the apex angle is `π − W_f − W_g`. -/
noncomputable def apexCot (twf twg : K) : K := (1 - twf * twg) * inv (twf + twg)

/-- Cotangent of the angle at `H_g` of the flip triangle `(v, H_f, H_g)`, from the facet cotangents `t` and sines
`s` of the angles at `v` and `w` in the facets `f` and `g`. -/
noncomputable def legCot (tvf svf twf swf tvg svg twg swg : K) : K :=
  (twf * twg - 1) * inv (twf + twg) +
    tvg * svg * inv (tvf * svf * swf * swg * (twf + twg))

private lemma inv_sum_1 (p n : K) (hp : IsUnit p) (hn : IsUnit n) (h1 : IsUnit (p ^ 2 + 1)) :
    inv (p ^ 3 * inv n + p * inv n) = inv (p ^ 2 + 1) * inv p * n := by
  have eA := Ring.mul_inverse_cancel _ h1
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  refine ringInverse_eq_of_mul_eq_one ?_
  grind

private lemma inv_sum_2 (p n : K) (hp : IsUnit p) (hn : IsUnit n) (h1 : IsUnit (p ^ 2 + 1)) :
    inv (inv (n * p) + p * inv n) = inv (p ^ 2 + 1) * n * p := by
  have eA := Ring.mul_inverse_cancel _ h1
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  rw [Ring.mul_inverse_rev]
  refine ringInverse_eq_of_mul_eq_one ?_
  grind

private lemma inv_sum_3 (p n : K) (hp : IsUnit p) (hn : IsUnit n) (h2 : IsUnit (p ^ 4 + 1)) :
    inv (inv (n * p) + p ^ 3 * inv n) = inv (p ^ 4 + 1) * n * p := by
  have eB := Ring.mul_inverse_cancel _ h2
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  rw [Ring.mul_inverse_rev]
  refine ringInverse_eq_of_mul_eq_one ?_
  grind

private lemma legCot_reduce (tvf svf twf swf tvg svg twg swg : K)
    (ht : IsUnit tvf) (hs1 : IsUnit svf) (hs2 : IsUnit swf) (hs3 : IsUnit swg)
    (hsum : IsUnit (twf + twg)) :
    legCot tvf svf twf swf tvg svg twg swg =
      (twf * twg - 1) * inv (twf + twg) +
        tvg * svg * inv tvf * inv svf * inv swf * inv swg * inv (twf + twg) := by
  unfold legCot
  congr 1
  have hinv : inv (tvf * svf * swf * swg * (twf + twg)) =
      inv tvf * inv svf * inv swf * inv swg * inv (twf + twg) := by
    refine ringInverse_eq_of_mul_eq_one ?_
    have e1 := Ring.mul_inverse_cancel _ ht
    have e2 := Ring.mul_inverse_cancel _ hs1
    have e3 := Ring.mul_inverse_cancel _ hs2
    have e4 := Ring.mul_inverse_cancel _ hs3
    have e5 := Ring.mul_inverse_cancel _ hsum
    calc tvf * svf * swf * swg * (twf + twg) * (inv tvf * inv svf * inv swf * inv swg * inv (twf + twg))
        = (tvf * inv tvf) * (svf * inv svf) * (swf * inv swf) * (swg * inv swg) *
            ((twf + twg) * inv (twf + twg)) := by ring
      _ = 1 := by rw [e1, e2, e3, e4, e5]; ring
  rw [hinv]; ring

private lemma inv_of_mul_inv (a b : K) (ha : IsUnit a) (hb : IsUnit b) :
    inv (a * inv b) = b * inv a := by
  refine ringInverse_eq_of_mul_eq_one ?_
  have ea := Ring.mul_inverse_cancel _ ha
  have eb := Ring.mul_inverse_cancel _ hb
  calc a * inv b * (b * inv a) = (a * inv a) * (b * inv b) := by ring
    _ = 1 := by rw [ea, eb, mul_one]

private lemma inv_inv_of_isUnit (a : K) (ha : IsUnit a) : inv (inv a) = a :=
  ringInverse_eq_of_mul_eq_one (by rw [mul_comm]; exact Ring.mul_inverse_cancel _ ha)

private lemma isUnit_of_mul_inv {a b : K} (ha : IsUnit a) (hb : IsUnit b) : IsUnit (a * inv b) :=
  ha.mul hb.ringInverse

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 1, 2)). -/
theorem leg_0_0_1_2 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (legCot (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1)) +
      legCot (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))) * inv 2 =
      p * inv n := by
  have hS1 := inv_sum_1 p n hp hn h1
  have hS2 := inv_sum_2 p n hp hn h1
  have hsum1 : IsUnit (p ^ 3 * inv n + p * inv n) := by
    have : p ^ 3 * inv n + p * inv n = (p ^ 2 + 1) * p * inv n := by ring
    rw [this]; exact (h1.mul hp).mul hn.ringInverse
  have hsum2 : IsUnit (inv (n * p) + p * inv n) := by
    have eP := Ring.mul_inverse_cancel _ hp
    have : inv (n * p) + p * inv n = (p ^ 2 + 1) * inv n * inv p := by
      rw [Ring.mul_inverse_rev]; linear_combination (-p * inv n) * eP
    rw [this]; exact (h1.mul hn.ringInverse).mul hp.ringInverse
  rw [legCot_reduce _ _ _ _ _ _ _ _ (isUnit_of_mul_inv hp hn) (isUnit_of_mul_inv hn h1)
        (isUnit_of_mul_inv hn hm) (isUnit_of_mul_inv hn h1) hsum1,
      legCot_reduce _ _ _ _ _ _ _ _ (isUnit_of_mul_inv hp hn) (isUnit_of_mul_inv hn h1)
        (isUnit_of_mul_inv (hn.mul hp) hm) (isUnit_of_mul_inv hn h1) hsum2]
  rw [hS1, hS2, inv_of_mul_inv _ _ hp hn, inv_of_mul_inv _ _ hn h1,
      inv_of_mul_inv _ _ hn hm, inv_of_mul_inv _ _ (hn.mul hp) hm,
      Ring.mul_inverse_rev (a := n) (b := p)]
  have eA := Ring.mul_inverse_cancel _ h1
  have eM := Ring.mul_inverse_cancel _ hm
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  grind

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 1, 3)). -/
theorem leg_0_0_1_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m) +
      legCot (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)) * inv 2 =
      inv (n * p ^ 3) := by
  have hS1 : inv (p * inv n + p ^ 3 * inv n) = inv (p ^ 2 + 1) * inv p * n := by
    rw [add_comm]; exact inv_sum_1 p n hp hn h1
  have hS2 := inv_sum_3 p n hp hn h2
  have hsum1 : IsUnit (p * inv n + p ^ 3 * inv n) := by
    have : p * inv n + p ^ 3 * inv n = (p ^ 2 + 1) * p * inv n := by ring
    rw [this]; exact (h1.mul hp).mul hn.ringInverse
  have hsum2 : IsUnit (inv (n * p) + p ^ 3 * inv n) := by
    have eP := Ring.mul_inverse_cancel _ hp
    have : inv (n * p) + p ^ 3 * inv n = (p ^ 4 + 1) * inv n * inv p := by
      rw [Ring.mul_inverse_rev]; linear_combination (-p ^ 3 * inv n) * eP
    rw [this]; exact (h2.mul hn.ringInverse).mul hp.ringInverse
  rw [legCot_reduce _ _ _ _ _ _ _ _ (isUnit_of_mul_inv (hp.pow 3) hn) (isUnit_of_mul_inv hn hm)
        (isUnit_of_mul_inv hn h1) (isUnit_of_mul_inv hn hm) hsum1,
      legCot_reduce _ _ _ _ _ _ _ _ (isUnit_of_mul_inv (hp.pow 3) hn) (isUnit_of_mul_inv hn hm)
        (isUnit_of_mul_inv (hn.mul hp) hm) (isUnit_of_mul_inv hn hm) hsum2]
  rw [hS1, hS2, inv_of_mul_inv _ _ (hp.pow 3) hn, inv_of_mul_inv _ _ hn h1,
      inv_of_mul_inv _ _ hn hm, inv_of_mul_inv _ _ (hn.mul hp) hm,
      Ring.mul_inverse_rev (a := n) (b := p), Ring.mul_inverse_rev (a := n) (b := p ^ 3),
      ← Ring.inverse_pow p 3]
  have eA := Ring.mul_inverse_cancel _ h1
  have eB := Ring.mul_inverse_cancel _ h2
  have eM := Ring.mul_inverse_cancel _ hm
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  have hden : IsUnit (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) :=
    ((((h2K.mul hn).mul (hm.pow 2)).mul (hp.pow 3)).mul h1).mul h2
  refine hden.mul_left_cancel ?_
  have hN2 : n ^ 2 * inv n ^ 2 = 1 := by rw [← mul_pow, eN, one_pow]
  have hP3 : p ^ 3 * inv p ^ 3 = 1 := by rw [← mul_pow, eP, one_pow]
  have hP4 : p ^ 4 * inv p ^ 4 = 1 := by rw [← mul_pow, eP, one_pow]
  have hM2 : m ^ 2 * inv m ^ 2 = 1 := by rw [← mul_pow, eM, one_pow]
  have h_t1 : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      ((p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 =
      m ^ 2 * p ^ 2 * (p ^ 4 + 1) * (p ^ 4 - n ^ 2) := by
    have : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        ((p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 =
        (2 * inv 2) * ((p ^ 2 + 1) * inv (p ^ 2 + 1)) * (p * inv p) *
          m ^ 2 * p ^ 2 * (p ^ 4 + 1) * (p ^ 4 * (n ^ 2 * inv n ^ 2) - n ^ 2) := by ring
    rw [this, e2, eA, eP, hN2]; ring
  have h_t2 : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      (p * inv n * (n * inv (p ^ 2 + 1)) * (n * inv (p ^ 3)) * (m * inv n) *
        ((p ^ 2 + 1) * inv n) * (m * inv n) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 =
      m ^ 4 * (p ^ 4 + 1) := by
    have : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        (p * inv n * (n * inv (p ^ 2 + 1)) * (n * inv (p ^ 3)) * (m * inv n) *
          ((p ^ 2 + 1) * inv n) * (m * inv n) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 =
        (2 * inv 2) * ((p ^ 2 + 1) * inv (p ^ 2 + 1)) ^ 2 * (p ^ 4 * inv p ^ 4) *
          (n ^ 2 * inv n ^ 2) ^ 2 * m ^ 4 * (p ^ 4 + 1) := by
      rw [← Ring.inverse_pow p 3]; ring
    rw [this, e2, eA, hP4, hN2]; ring
  have h_t3 : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      ((inv p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
      m ^ 2 * p ^ 4 * (p ^ 2 + 1) * (p ^ 2 - n ^ 2) := by
    have : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        ((inv p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
        (2 * inv 2) * ((p ^ 4 + 1) * inv (p ^ 4 + 1)) * m ^ 2 * p ^ 4 * (p ^ 2 + 1) *
          (p ^ 2 * (p * inv p) * (n ^ 2 * inv n ^ 2) - n ^ 2) := by ring
    rw [this, e2, eB, eP, hN2]; ring
  have h_t4 : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      (inv p * inv n * (n * p * inv m) * (n * inv (p ^ 3)) * (m * inv n) *
        (m * (inv p * inv n)) * (m * inv n) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
      m ^ 4 * (p ^ 2 + 1) := by
    have : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        (inv p * inv n * (n * p * inv m) * (n * inv (p ^ 3)) * (m * inv n) *
          (m * (inv p * inv n)) * (m * inv n) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
        (2 * inv 2) * ((p ^ 4 + 1) * inv (p ^ 4 + 1)) * (m * inv m) *
          (p ^ 3 * inv p ^ 3) * (p * inv p) * (p * inv p) * (n ^ 2 * inv n ^ 2) ^ 2 *
          m ^ 4 * (p ^ 2 + 1) := by
      rw [← Ring.inverse_pow p 3]; ring
    rw [this, e2, eB, eM, hP3, eP, hN2]; ring
  have hl : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      ((p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 2 + 1) * inv p * n) +
          p * inv n * (n * inv (p ^ 2 + 1)) * (n * inv (p ^ 3)) * (m * inv n) *
            ((p ^ 2 + 1) * inv n) * (m * inv n) * (inv (p ^ 2 + 1) * inv p * n) +
        ((inv p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 4 + 1) * n * p) +
          inv p * inv n * (n * p * inv m) * (n * inv (p ^ 3)) * (m * inv n) *
            (m * (inv p * inv n)) * (m * inv n) * (inv (p ^ 4 + 1) * n * p))) * inv 2 =
      m ^ 2 * p ^ 2 * (p ^ 4 + 1) * (p ^ 4 - n ^ 2) +
        m ^ 4 * (p ^ 4 + 1) +
        m ^ 2 * p ^ 4 * (p ^ 2 + 1) * (p ^ 2 - n ^ 2) +
        m ^ 4 * (p ^ 2 + 1) := by
    calc _ =
        (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          ((p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 +
        (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          (p * inv n * (n * inv (p ^ 2 + 1)) * (n * inv (p ^ 3)) * (m * inv n) *
            ((p ^ 2 + 1) * inv n) * (m * inv n) * (inv (p ^ 2 + 1) * inv p * n)) * inv 2 +
        (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          ((inv p * inv n * (p ^ 3 * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 +
        (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          (inv p * inv n * (n * p * inv m) * (n * inv (p ^ 3)) * (m * inv n) *
            (m * (inv p * inv n)) * (m * inv n) * (inv (p ^ 4 + 1) * n * p)) * inv 2 := by ring
      _ = _ := by rw [h_t1, h_t2, h_t3, h_t4]
  have hr : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) * (inv p ^ 3 * inv n) =
      2 * m ^ 2 * (p ^ 2 + 1) * (p ^ 4 + 1) := by
    have : (2 * n * m ^ 2 * p ^ 3 * (p ^ 2 + 1) * (p ^ 4 + 1)) * (inv p ^ 3 * inv n) =
        (n * inv n) * (p ^ 3 * inv p ^ 3) * (2 * m ^ 2 * (p ^ 2 + 1) * (p ^ 4 + 1)) := by ring
    rw [this, eN, hP3, one_mul, one_mul]
  rw [← mul_assoc]
  rw [← Ring.inverse_pow p 3] at hl
  rw [hl, hr, show m ^ 4 = m ^ 2 * m ^ 2 by ring, hn2, hm2]
  ring

/-- Leg weight of `v H_f`, (v, f) = (1, (0, 1, 2)). -/
theorem leg_1_0_1_2 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m) +
      legCot (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)) * inv 2 =
      inv (n * p ^ 3) :=
  leg_0_0_1_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (1, (0, 1, 3)). -/
theorem leg_1_0_1_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (legCot (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1)) +
      legCot (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))) * inv 2 =
      p * inv n :=
  leg_0_0_1_2 p n m hp hn hm h1 h2K hn2

/-- Leg weight of `v H_f`, (v, f) = (0, (0, 2, 3)). -/
theorem leg_0_0_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m) +
      legCot (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)) * inv 2 =
      p ^ 5 * inv n := by
  have hS1 : inv (p * inv n + inv (n * p)) = inv (p ^ 2 + 1) * n * p := by
    rw [add_comm]; exact inv_sum_2 p n hp hn h1
  have hS2 : inv (p ^ 3 * inv n + inv (n * p)) = inv (p ^ 4 + 1) * n * p := by
    rw [add_comm]; exact inv_sum_3 p n hp hn h2
  have hsum1 : IsUnit (p * inv n + inv (n * p)) := by
    have eP := Ring.mul_inverse_cancel _ hp
    have : p * inv n + inv (n * p) = (p ^ 2 + 1) * inv n * inv p := by
      rw [Ring.mul_inverse_rev]; linear_combination (-p * inv n) * eP
    rw [this]; exact (h1.mul hn.ringInverse).mul hp.ringInverse
  have hsum2 : IsUnit (p ^ 3 * inv n + inv (n * p)) := by
    have eP := Ring.mul_inverse_cancel _ hp
    have : p ^ 3 * inv n + inv (n * p) = (p ^ 4 + 1) * inv n * inv p := by
      rw [Ring.mul_inverse_rev]; linear_combination (-p ^ 3 * inv n) * eP
    rw [this]; exact (h2.mul hn.ringInverse).mul hp.ringInverse
  rw [legCot_reduce _ _ _ _ _ _ _ _ (hn.mul hp).ringInverse (isUnit_of_mul_inv (hn.mul hp) hm)
        (isUnit_of_mul_inv hn h1) (isUnit_of_mul_inv (hn.mul hp) hm) hsum1,
      legCot_reduce _ _ _ _ _ _ _ _ (hn.mul hp).ringInverse (isUnit_of_mul_inv (hn.mul hp) hm)
        (isUnit_of_mul_inv hn hm) (isUnit_of_mul_inv (hn.mul hp) hm) hsum2]
  rw [hS1, hS2, inv_inv_of_isUnit _ (hn.mul hp), inv_of_mul_inv _ _ hn h1,
      inv_of_mul_inv _ _ hn hm, inv_of_mul_inv _ _ (hn.mul hp) hm,
      Ring.mul_inverse_rev (a := n) (b := p)]
  have eA := Ring.mul_inverse_cancel _ h1
  have eB := Ring.mul_inverse_cancel _ h2
  have eM := Ring.mul_inverse_cancel _ hm
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  have hden : IsUnit (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) :=
    ((((h2K.mul hn).mul (hm.pow 2)).mul hp).mul h1).mul h2
  refine hden.mul_left_cancel ?_
  have hc1 : (inv (p ^ 2 + 1) * (p ^ 2 + 1)) = 1 := by rw [mul_comm]; exact eA
  have hc2 : (inv (p ^ 4 + 1) * (p ^ 4 + 1)) = 1 := by rw [mul_comm]; exact eB
  have hcM : (inv m * m) = 1 := by rw [mul_comm]; exact eM
  have hcN : (inv n * n) = 1 := by rw [mul_comm]; exact eN
  have hcP : (inv p * p) = 1 := by rw [mul_comm]; exact eP
  have hc2K : (inv (2 : K) * 2) = 1 := by rw [mul_comm]; exact e2
  have hl : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
      ((p * inv n * (inv p * inv n) - 1) * (inv (p ^ 2 + 1) * n * p) +
          p * inv n * (n * inv (p ^ 2 + 1)) * (n * p) * (m * inv (n * p)) *
            ((p ^ 2 + 1) * inv n) * (m * inv (n * p)) * (inv (p ^ 2 + 1) * n * p) +
        ((p ^ 3 * inv n * (inv p * inv n) - 1) * (inv (p ^ 4 + 1) * n * p) +
          p ^ 3 * inv n * (n * inv m) * (n * p) * (m * inv (n * p)) * (m * inv n) *
            (m * inv (n * p)) * (inv (p ^ 4 + 1) * n * p))) * inv 2 =
      m ^ 2 * p ^ 2 * (p ^ 4 + 1) * (1 - n ^ 2) +
        m ^ 4 * p ^ 2 * (p ^ 4 + 1) +
        m ^ 2 * p ^ 2 * (p ^ 2 + 1) * (p ^ 2 - n ^ 2) +
        m ^ 4 * p ^ 4 * (p ^ 2 + 1) := by
    have hM2 : m ^ 2 * inv m ^ 2 = 1 := by rw [← mul_pow, eM, one_pow]
    have hN2 : n ^ 2 * inv n ^ 2 = 1 := by rw [← mul_pow, eN, one_pow]
    have hP2 : p ^ 2 * inv p ^ 2 = 1 := by rw [← mul_pow, eP, one_pow]
    have h_t1 : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        ((p * inv n * (inv p * inv n) - 1) * (inv (p ^ 2 + 1) * n * p)) * inv 2 =
        m ^ 2 * p ^ 2 * (p ^ 4 + 1) * (1 - n ^ 2) := by
      have : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          ((p * inv n * (inv p * inv n) - 1) * (inv (p ^ 2 + 1) * n * p)) * inv 2 =
          (2 * inv 2) * ((p ^ 2 + 1) * inv (p ^ 2 + 1)) * m ^ 2 * p ^ 2 * (p ^ 4 + 1) *
            ((p * inv p) * (n ^ 2 * inv n ^ 2) - n ^ 2) := by ring
      rw [this, e2, eA, eP, hN2]; ring
    have h_t2 : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        (p * inv n * (n * inv (p ^ 2 + 1)) * (n * p) * (m * inv (n * p)) *
          ((p ^ 2 + 1) * inv n) * (m * inv (n * p)) * (inv (p ^ 2 + 1) * n * p)) * inv 2 =
        m ^ 4 * p ^ 2 * (p ^ 4 + 1) := by
      have : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          (p * inv n * (n * inv (p ^ 2 + 1)) * (n * p) * (m * inv (n * p)) *
            ((p ^ 2 + 1) * inv n) * (m * inv (n * p)) * (inv (p ^ 2 + 1) * n * p)) * inv 2 =
          (2 * inv 2) * ((p ^ 2 + 1) * inv (p ^ 2 + 1)) ^ 2 * (n ^ 2 * inv n ^ 2) ^ 2 *
            (p ^ 2 * inv p ^ 2) * m ^ 4 * p ^ 2 * (p ^ 4 + 1) := by
        rw [Ring.mul_inverse_rev]; ring
      rw [this, e2, eA, hN2, hP2]; ring
    have h_t3 : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        ((p ^ 3 * inv n * (inv p * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
        m ^ 2 * p ^ 2 * (p ^ 2 + 1) * (p ^ 2 - n ^ 2) := by
      have : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          ((p ^ 3 * inv n * (inv p * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
          (2 * inv 2) * ((p ^ 4 + 1) * inv (p ^ 4 + 1)) * m ^ 2 * p ^ 2 * (p ^ 2 + 1) *
            (p ^ 2 * (p * inv p) * (n ^ 2 * inv n ^ 2) - n ^ 2) := by ring
      rw [this, e2, eB, eP, hN2]; ring
    have h_t4 : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
        (p ^ 3 * inv n * (n * inv m) * (n * p) * (m * inv (n * p)) * (m * inv n) *
          (m * inv (n * p)) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
        m ^ 4 * p ^ 4 * (p ^ 2 + 1) := by
      have : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          (p ^ 3 * inv n * (n * inv m) * (n * p) * (m * inv (n * p)) * (m * inv n) *
            (m * inv (n * p)) * (inv (p ^ 4 + 1) * n * p)) * inv 2 =
          (2 * inv 2) * ((p ^ 4 + 1) * inv (p ^ 4 + 1)) * (m * inv m) *
            (n ^ 2 * inv n ^ 2) ^ 2 * (p ^ 2 * inv p ^ 2) * m ^ 4 * p ^ 4 * (p ^ 2 + 1) := by
        rw [Ring.mul_inverse_rev]; ring
      rw [this, e2, eB, eM, hN2, hP2]; ring
    calc (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
          ((p * inv n * (inv p * inv n) - 1) * (inv (p ^ 2 + 1) * n * p) +
              p * inv n * (n * inv (p ^ 2 + 1)) * (n * p) * (m * inv (n * p)) *
                ((p ^ 2 + 1) * inv n) * (m * inv (n * p)) * (inv (p ^ 2 + 1) * n * p) +
            ((p ^ 3 * inv n * (inv p * inv n) - 1) * (inv (p ^ 4 + 1) * n * p) +
              p ^ 3 * inv n * (n * inv m) * (n * p) * (m * inv (n * p)) * (m * inv n) *
                (m * inv (n * p)) * (inv (p ^ 4 + 1) * n * p))) * inv 2
        = (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
            ((p * inv n * (inv p * inv n) - 1) * (inv (p ^ 2 + 1) * n * p)) * inv 2 +
          (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
            (p * inv n * (n * inv (p ^ 2 + 1)) * (n * p) * (m * inv (n * p)) *
              ((p ^ 2 + 1) * inv n) * (m * inv (n * p)) * (inv (p ^ 2 + 1) * n * p)) * inv 2 +
          (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
            ((p ^ 3 * inv n * (inv p * inv n) - 1) * (inv (p ^ 4 + 1) * n * p)) * inv 2 +
          (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) *
            (p ^ 3 * inv n * (n * inv m) * (n * p) * (m * inv (n * p)) * (m * inv n) *
              (m * inv (n * p)) * (inv (p ^ 4 + 1) * n * p)) * inv 2 := by ring
      _ = _ := by rw [h_t1, h_t2, h_t3, h_t4]
  have hr : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) * (p ^ 5 * inv n) =
      2 * m ^ 2 * p ^ 6 * (p ^ 2 + 1) * (p ^ 4 + 1) := by
    have : (2 * n * m ^ 2 * p * (p ^ 2 + 1) * (p ^ 4 + 1)) * (p ^ 5 * inv n) =
        (n * inv n) * (2 * m ^ 2 * p ^ 6 * (p ^ 2 + 1) * (p ^ 4 + 1)) := by ring
    rw [this, eN, one_mul]
  rw [← mul_assoc]
  rw [Ring.mul_inverse_rev (a := n) (b := p)] at hl
  rw [hl, hr]
  linear_combination (-m ^ 2 * p ^ 2 * (p ^ 4 + p ^ 2 + 2)) * hn2 +
    (m ^ 2 * p ^ 2 * (p ^ 4 + p ^ 2 * (p ^ 2 + 1) + 1)) * hm2

/-- Leg weight of `v H_f`, (v, f) = (2, (0, 1, 2)). -/
theorem leg_2_0_1_2 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m) +
      legCot (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)) * inv 2 =
      p ^ 5 * inv n :=
  leg_0_0_2_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (2, (0, 2, 3)). -/
theorem leg_2_0_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (legCot (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1)) +
      legCot (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))) * inv 2 =
      p * inv n := by
  rw [add_comm]; exact leg_0_0_1_2 p n m hp hn hm h1 h2K hn2

/-- Leg weight of `v H_f`, (v, f) = (1, (1, 2, 3)). -/
theorem leg_1_1_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m) +
      legCot (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)) * inv 2 =
      p ^ 5 * inv n := by
  rw [add_comm]; exact leg_0_0_2_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (2, (1, 2, 3)). -/
theorem leg_2_1_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m) +
      legCot (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)) * inv 2 =
      inv (n * p ^ 3) := by
  rw [add_comm]; exact leg_0_0_1_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (3, (0, 1, 3)). -/
theorem leg_3_0_1_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m) +
      legCot (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)) * inv 2 =
      p ^ 5 * inv n :=
  leg_1_1_2_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (3, (0, 2, 3)). -/
theorem leg_3_0_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) (hm2 : m ^ 2 = (p ^ 2 + 1) * (p ^ 4 + 1)) :
    (legCot (p ^ 3 * inv n) (n * inv m) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p ^ 3 * inv n) (n * inv m) +
      legCot (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))
        (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)) * inv 2 =
      inv (n * p ^ 3) :=
  leg_2_1_2_3 p n m hp hn hm h1 h2 h2K hn2 hm2

/-- Leg weight of `v H_f`, (v, f) = (3, (1, 2, 3)). -/
theorem leg_3_1_2_3 (p n m : K) (hp : IsUnit p) (hn : IsUnit n) (hm : IsUnit m)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K))
    (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (legCot (p * inv n) (n * inv (p ^ 2 + 1)) (inv (n * p)) (n * p * inv m)
        (inv (n * p)) (n * p * inv m) (p * inv n) (n * inv (p ^ 2 + 1)) +
      legCot (p * inv n) (n * inv (p ^ 2 + 1)) (p ^ 3 * inv n) (n * inv m)
        (p ^ 3 * inv n) (n * inv m) (p * inv n) (n * inv (p ^ 2 + 1))) * inv 2 =
      p * inv n :=
  leg_2_0_2_3 p n m hp hn hm h1 h2K hn2

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (0, 1, 3)); it replaces the old edge (2, 3). -/
theorem centre_012_013 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (p ^ 3 * inv n) (p * inv n) + apexCot (p * inv n) (p ^ 3 * inv n)) * inv 2 =
      inv (n * p) := by
  have hS1 := inv_sum_1 p n hp hn h1
  have hS2 : inv (p * inv n + p ^ 3 * inv n) = inv (p ^ 2 + 1) * inv p * n := by
    rw [add_comm]; exact hS1
  unfold apexCot
  rw [hS1, hS2, Ring.mul_inverse_rev (a := n) (b := p)]
  have eA := Ring.mul_inverse_cancel _ h1
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  grind

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (0, 2, 3)); it replaces the old edge (1, 3). -/
theorem centre_012_023 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (inv (n * p)) (p * inv n) + apexCot (p * inv n) (inv (n * p))) * inv 2 =
      p ^ 3 * inv n := by
  have hS1 := inv_sum_2 p n hp hn h1
  have hS2 : inv (p * inv n + inv (n * p)) = inv (p ^ 2 + 1) * n * p := by
    rw [add_comm]; exact hS1
  unfold apexCot
  rw [hS1, hS2, Ring.mul_inverse_rev (a := n) (b := p)]
  have eA := Ring.mul_inverse_cancel _ h1
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  grind

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 2), (1, 2, 3)); it replaces the old edge (0, 3). -/
theorem centre_012_123 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (inv (n * p)) (p ^ 3 * inv n) + apexCot (p ^ 3 * inv n) (inv (n * p))) * inv 2 =
      p * inv n := by
  have hS1 := inv_sum_3 p n hp hn h2
  have hS2 : inv (p ^ 3 * inv n + inv (n * p)) = inv (p ^ 4 + 1) * n * p := by
    rw [add_comm]; exact hS1
  unfold apexCot
  rw [hS1, hS2, Ring.mul_inverse_rev (a := n) (b := p)]
  have eB := Ring.mul_inverse_cancel _ h2
  have eN := Ring.mul_inverse_cancel _ hn
  have eP := Ring.mul_inverse_cancel _ hp
  have e2 := Ring.mul_inverse_cancel _ h2K
  grind

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 3), (0, 2, 3)); it replaces the old edge (1, 2). -/
theorem centre_013_023 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h2 : IsUnit (p ^ 4 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (inv (n * p)) (p ^ 3 * inv n) + apexCot (p ^ 3 * inv n) (inv (n * p))) * inv 2 =
      p * inv n :=
  centre_012_123 p n hp hn h2 h2K hn2

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 1, 3), (1, 2, 3)); it replaces the old edge (0, 2). -/
theorem centre_013_123 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (inv (n * p)) (p * inv n) + apexCot (p * inv n) (inv (n * p))) * inv 2 =
      p ^ 3 * inv n :=
  centre_012_023 p n hp hn h1 h2K hn2

/-- Centre–centre weight of `H_f H_g`, (f, g) = ((0, 2, 3), (1, 2, 3)); it replaces the old edge (0, 1). -/
theorem centre_023_123 (p n : K) (hp : IsUnit p) (hn : IsUnit n)
    (h1 : IsUnit (p ^ 2 + 1)) (h2K : IsUnit (2 : K)) (hn2 : n ^ 2 = p ^ 4 + p ^ 2 + 1) :
    (apexCot (p ^ 3 * inv n) (p * inv n) + apexCot (p * inv n) (p ^ 3 * inv n)) * inv 2 =
      inv (n * p) :=
  centre_012_013 p n hp hn h1 h2K hn2

end Ring

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private lemma ringInverse_pos {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  have e := Ring.mul_inverse_cancel a hu
  by_contra h
  push Not at h
  have : a * Ring.inverse a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos ha.le h
  linarith

/-- Every weight of the flipped mesh is `r⁻¹` times a positive monomial, so all eighteen are positive for every
`q = p² > 0` (with `p`, `n` units): the five values that occur are `p · n⁻¹`, `p³ · n⁻¹`, `(n · p)⁻¹`,
`p⁵ · n⁻¹` and `(n · p³)⁻¹`. -/
theorem all_weights_pos (p n : K) (hp : 0 < p) (hn : 0 < n) (hpu : IsUnit p) (hnu : IsUnit n) :
    0 < p * Ring.inverse n ∧ 0 < p ^ 3 * Ring.inverse n ∧ 0 < Ring.inverse (n * p) ∧
      0 < p ^ 5 * Ring.inverse n ∧ 0 < Ring.inverse (n * p ^ 3) := by
  have hni : 0 < Ring.inverse n := ringInverse_pos hn hnu
  exact ⟨mul_pos hp hni, mul_pos (pow_pos hp 3) hni,
    ringInverse_pos (mul_pos hn hp) (hnu.mul hpu),
    mul_pos (pow_pos hp 5) hni,
    ringInverse_pos (mul_pos hn (pow_pos hp 3)) (hnu.mul (hpu.pow 3))⟩

end Ordered

end MathlibExt.Electrical.FacetSqrt3Flip
