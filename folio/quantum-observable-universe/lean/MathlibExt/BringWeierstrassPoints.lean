import MathlibExt.BringCyclicFixedPoints

/-!
# The 60 Weierstrass points of Bring's curve, as points of contact of order 4

Bring's curve is `Σ xₖ = Σ xₖ² = Σ xₖ³ = 0` in `ℙ⁴`. It is a canonical curve of genus 4 in
`ℙ³ = {Σ xₖ = 0}`, so its Weierstrass points are the points where some plane has contact of order
at least 4 with the curve. This file finds all of them. `K` is an integral domain in which `30` is
not zero.

* `isHyperflex_iff`: a plane has contact of order 4 at `[p]` exactly when two coordinates of `p`
  are equal;
* `exists_doublePoint`: then `p` is a permutation of `[c : c : α : β : γ]`, with `α, β, γ` the
  roots of `X³ + 2cX² + 3c²X + 4c³`;
* `hyperflexes`: there are exactly 60 such points, and `S₅` permutes them transitively.

## Why

Suppose that the coordinates `pₖ` are different. They are the roots of a polynomial
`Q = X⁵ + eX + f`, and a tangent vector is `x₁ = (a pₖ + b) / Q'(pₖ)` (`kernel`). A linear form
`Σ lₖ xₖ` is a polynomial `g(pₖ)` of degree at most 4 in the coordinate. If it vanishes at `p` and
on the tangent, `g` has degree at most 2. The conditions of order 2 and 3 are two linear equations
for the coefficients of `X` and `X²` in `g`. Sums over the roots of `Q` are residues, so the
determinant can be computed: it is `75 (5fa - 4eb)⁵ / D²` (`det_ne_zero`), where
`D = 3125 f⁴ + 256 e⁵` is the discriminant of `Q` and `5fa ≠ 4eb` says that `x₁` is not a multiple
of `p`. So `g` is constant, and the linear form is a multiple of `Σ xₖ`, which is zero on the
curve (`constant_of_contact`).

If `p₀ = p₁ = c`, the curve near `p` is symmetric under the exchange of `x₀` and `x₁`, and the
plane `Σ (pₖ - c)² xₖ = 0` has contact of order 4 (`isHyperflex_doublePoint`).

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §3.1.
-- Ref: [edge1978] Edge, Bring's curve, J. London Math. Soc. 18 (1978) 539–545.
-/

set_option autoImplicit false

namespace BringWeierstrassPoints

open Equiv Finset BringCyclicFixedPoints

variable {K : Type*} [CommRing K]

/-- `p + t x₁ + t² x₂ + t³ x₃` satisfies the equations of Bring's curve modulo `t⁴`. The equations
are the coefficients of `t`, `t²`, `t³` in `Σ x`, `½ Σ x²`, `⅓ Σ x³`. -/
structure IsArc (p x₁ x₂ x₃ : Fin 5 → K) : Prop where
  base : OnBring p
  a1 : ∑ k, x₁ k = 0
  a2 : ∑ k, x₂ k = 0
  a3 : ∑ k, x₃ k = 0
  b1 : ∑ k, p k * x₁ k = 0
  b2 : ∑ k, (2 * (p k * x₂ k) + x₁ k ^ 2) = 0
  b3 : ∑ k, (p k * x₃ k + x₁ k * x₂ k) = 0
  c1 : ∑ k, p k ^ 2 * x₁ k = 0
  c2 : ∑ k, (p k ^ 2 * x₂ k + p k * x₁ k ^ 2) = 0
  c3 : ∑ k, (3 * (p k ^ 2 * x₃ k) + 6 * (p k * x₁ k * x₂ k) + x₁ k ^ 3) = 0

/-! ## Points with five different coordinates -/

/-- The equation `X⁵ + eX + f` of the coordinates of a point of Bring's curve. -/
theorem quintic [IsDomain K] (h30 : (30 : K) ≠ 0) {p : Fin 5 → K} (h : OnBring p) :
    ∃ e f : K, (∀ x y, x ^ 5 + e * x * y ^ 4 + f * y ^ 5 = (x - y * p 0) * (x - y * p 1) *
      (x - y * p 2) * (x - y * p 3) * (x - y * p 4)) ∧ ∑ k, p k ^ 4 = -4 * e ∧
          (Function.Injective p → ∀ k, 5 * p k ^ 4 + e ≠ 0) := by
  obtain ⟨s1, s2, s3⟩ := h
  have h2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h3 : (3 : K) ≠ 0 := fun h => h30 (by linear_combination 10 * h)
  rw [Fin.sum_univ_five] at s1 s2 s3
  have e2 : p 0 * p 1 + p 0 * p 2 + p 0 * p 3 + p 0 * p 4 + p 1 * p 2 + p 1 * p 3 + p 1 * p 4 +
      p 2 * p 3 + p 2 * p 4 + p 3 * p 4 = 0 := by
    apply mul_left_cancel₀ h2
    linear_combination (p 0 + p 1 + p 2 + p 3 + p 4) * s1 - s2
  have e3 : p 0 * p 1 * p 2 + p 0 * p 1 * p 3 + p 0 * p 1 * p 4 + p 0 * p 2 * p 3 +
      p 0 * p 2 * p 4 + p 0 * p 3 * p 4 + p 1 * p 2 * p 3 + p 1 * p 2 * p 4 + p 1 * p 3 * p 4 +
      p 2 * p 3 * p 4 = 0 := by
    apply mul_left_cancel₀ h3
    linear_combination s3 + (p 0 + p 1 + p 2 + p 3 + p 4) * e2 -
      (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2 + p 4 ^ 2) * s1
  have key : ∀ x y, x ^ 5 + (p 0 * p 1 * p 2 * p 3 + p 0 * p 1 * p 2 * p 4 +
      p 0 * p 1 * p 3 * p 4 + p 0 * p 2 * p 3 * p 4 + p 1 * p 2 * p 3 * p 4) * x * y ^ 4 +
      -(p 0 * p 1 * p 2 * p 3 * p 4) * y ^ 5 =
      (x - y * p 0) * (x - y * p 1) * (x - y * p 2) * (x - y * p 3) * (x - y * p 4) :=
    fun x y => by linear_combination x ^ 4 * y * s1 - x ^ 3 * y ^ 2 * e2 + x ^ 2 * y ^ 3 * e3
  refine ⟨_, _, key, ?_, fun hp => ?_⟩
  · rw [Fin.sum_univ_five]
    linear_combination (p 0 ^ 3 + p 1 ^ 3 + p 2 ^ 3 + p 3 ^ 3 + p 4 ^ 3) * s1 -
      (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2 + p 4 ^ 2) * e2 + (p 0 + p 1 + p 2 + p 3 + p 4) * e3
  have d : ∀ {i j}, i ≠ j → p i - p j ≠ 0 := fun h => sub_ne_zero.2 (hp.ne h)
  have prod : ∀ {a b c d : K}, a ≠ 0 → b ≠ 0 → c ≠ 0 → d ≠ 0 → a * b * c * d ≠ 0 :=
    fun ha hb hc hd => mul_ne_zero (mul_ne_zero (mul_ne_zero ha hb) hc) hd
  intro k h
  fin_cases k <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at h
  · refine prod (d (i := 0) (j := 1) (by decide)) (d (i := 0) (j := 2) (by decide))
      (d (i := 0) (j := 3) (by decide)) (d (i := 0) (j := 4) (by decide)) ?_
    linear_combination h - 4 * p 0 ^ 3 * s1 + 3 * p 0 ^ 2 * e2 - 2 * p 0 * e3
  · refine prod (d (i := 1) (j := 0) (by decide)) (d (i := 1) (j := 2) (by decide))
      (d (i := 1) (j := 3) (by decide)) (d (i := 1) (j := 4) (by decide)) ?_
    linear_combination h - 4 * p 1 ^ 3 * s1 + 3 * p 1 ^ 2 * e2 - 2 * p 1 * e3
  · refine prod (d (i := 2) (j := 0) (by decide)) (d (i := 2) (j := 1) (by decide))
      (d (i := 2) (j := 3) (by decide)) (d (i := 2) (j := 4) (by decide)) ?_
    linear_combination h - 4 * p 2 ^ 3 * s1 + 3 * p 2 ^ 2 * e2 - 2 * p 2 * e3
  · refine prod (d (i := 3) (j := 0) (by decide)) (d (i := 3) (j := 1) (by decide))
      (d (i := 3) (j := 2) (by decide)) (d (i := 3) (j := 4) (by decide)) ?_
    linear_combination h - 4 * p 3 ^ 3 * s1 + 3 * p 3 ^ 2 * e2 - 2 * p 3 * e3
  · refine prod (d (i := 4) (j := 0) (by decide)) (d (i := 4) (j := 1) (by decide))
      (d (i := 4) (j := 2) (by decide)) (d (i := 4) (j := 3) (by decide)) ?_
    linear_combination h - 4 * p 4 ^ 3 * s1 + 3 * p 4 ^ 2 * e2 - 2 * p 4 * e3

/-- The discriminant `3125 f⁴ + 256 e⁵` is not zero when the coordinates are different. -/
theorem disc_ne_zero [IsDomain K] (h30 : (30 : K) ≠ 0) {p : Fin 5 → K} {e f : K}
    (hQ : ∀ x y, x ^ 5 + e * x * y ^ 4 + f * y ^ 5 = (x - y * p 0) * (x - y * p 1) *
      (x - y * p 2) * (x - y * p 3) * (x - y * p 4))
    (hq : ∀ k, 5 * p k ^ 4 + e ≠ 0) : 3125 * f ^ 4 + 256 * e ^ 5 ≠ 0 := by
  have h2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have h5 : (5 : K) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have h4 : (4 : K) ≠ 0 := fun h => mul_ne_zero h2 h2 (by linear_combination h)
  intro hD
  rcases eq_or_ne e 0 with he | he
  · have hf : f = 0 := by
      have : (5 : K) ^ 5 * f ^ 4 = 0 := by rw [he] at hD; linear_combination hD
      exact pow_eq_zero_iff (by norm_num) |>.1
        ((mul_eq_zero.1 this).resolve_left (pow_ne_zero _ h5))
    have h0 := hQ (p 0) 1
    rw [he, hf] at h0
    have : p 0 = 0 := pow_eq_zero_iff (n := 5) (by norm_num) |>.1 (by linear_combination h0)
    exact hq 0 (by rw [this, he]; ring)
  · have h4e : 4 * e ≠ 0 := mul_ne_zero h4 he
    -- the double root would be `-5f / 4e`
    have hx : (-(5 * f) - 4 * e * p 0) * (-(5 * f) - 4 * e * p 1) * (-(5 * f) - 4 * e * p 2) *
        (-(5 * f) - 4 * e * p 3) * (-(5 * f) - 4 * e * p 4) = 0 := by
      rw [← hQ]
      linear_combination -f * hD
    simp only [mul_eq_zero, sub_eq_zero] at hx
    have fin : ∀ k, -(5 * f) = 4 * e * p k → False := fun k hk => by
      refine hq k ((mul_eq_zero.1 (?_ : (4 * e) ^ 4 * (5 * p k ^ 4 + e) = 0)).resolve_left
        (pow_ne_zero 4 h4e))
      have : (4 * e * p k) ^ 4 = (5 * f) ^ 4 := by rw [← hk]; ring
      linear_combination 5 * this + hD
    rcases hx with (((hx | hx) | hx) | hx) | hx <;> exact fin _ hx

/-- `Σ zⱼ (Q(X) - Q(p_k)) / (X - p_k)` at `X = p_j`. -/
theorem kernel [IsDomain K] {p : Fin 5 → K} {e f : K} (hp : Function.Injective p)
    (hQ : ∀ k, p k ^ 5 + e * p k + f = 0) (z : Fin 5 → K) (k : Fin 5) :
    z k * (5 * p k ^ 4 + e) = (∑ j, p j ^ 4 * z j) + (∑ j, p j ^ 3 * z j) * p k +
      (∑ j, p j ^ 2 * z j) * p k ^ 2 + (∑ j, p j * z j) * p k ^ 3 +
        (∑ j, z j) * (p k ^ 4 + e) := by
  have h : ∀ j, j ≠ k → z j * (p j ^ 4 + p j ^ 3 * p k + p j ^ 2 * p k ^ 2 + p j * p k ^ 3 +
      p k ^ 4 + e) = 0 := fun j hj => by
    have : (p j - p k) * (p j ^ 4 + p j ^ 3 * p k + p j ^ 2 * p k ^ 2 + p j * p k ^ 3 +
        p k ^ 4 + e) = 0 := by linear_combination hQ j - hQ k
    rw [(mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (hp.ne hj)), mul_zero]
  have s := Finset.sum_eq_single k (fun j _ => h j) (fun h => absurd (mem_univ k) h)
  simp only [Finset.sum_mul, ← Finset.sum_add_distrib]
  rw [show z k * (5 * p k ^ 4 + e) = z k * (p k ^ 4 + p k ^ 3 * p k + p k ^ 2 * p k ^ 2 +
    p k * p k ^ 3 + p k ^ 4 + e) by ring, ← s]
  exact sum_congr rfl fun j _ => by ring

/-- The sums `Σ pʲ w²` and `Σ pʲ w³`, `w = R / (5p⁴ + e)`, over the roots of `X⁵ + eX + f`. -/
theorem residue_sums {p : Fin 5 → K} (hB : OnBring p) {e f : K} (s4 : ∑ k, p k ^ 4 = -4 * e)
    (hQ : ∀ k, p k ^ 5 + e * p k + f = 0) {w : Fin 5 → K} {R : K}
    (hw : ∀ k, (5 * p k ^ 4 + e) * w k = R) :
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, w k ^ 2 = R ^ 2 * (320 * e ^ 3) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k * w k ^ 2 = R ^ 2 * (-400 * e ^ 2 * f) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k ^ 2 * w k ^ 2 = R ^ 2 * (500 * e * f ^ 2) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k ^ 3 * w k ^ 2 = R ^ 2 * (-625 * f ^ 3) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k ^ 4 * w k ^ 2 = R ^ 2 * (-64 * e ^ 4) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k ^ 5 * w k ^ 2 = R ^ 2 * (80 * e ^ 3 * f) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * ∑ k, w k ^ 3 =
      (3125 * f ^ 4 + 256 * e ^ 5) * (R ^ 3 * (240 * e ^ 2)) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * ∑ k, p k * w k ^ 3 =
      (3125 * f ^ 4 + 256 * e ^ 5) * (R ^ 3 * (-200 * e * f)) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * ∑ k, p k ^ 2 * w k ^ 3 =
      (3125 * f ^ 4 + 256 * e ^ 5) * (R ^ 3 * (125 * f ^ 2)) ∧
    (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * ∑ k, p k ^ 3 * w k ^ 3 = 0 := by
  obtain ⟨s1, s2, s3⟩ := hB
  have s0 : ∑ k : Fin 5, p k ^ 0 = 5 := by simp
  have s1' : ∑ k, p k ^ 1 = 0 := by simpa using s1
  have step : ∀ n, ∑ k, p k ^ (n + 5) = -e * ∑ k, p k ^ (n + 1) - f * ∑ k, p k ^ n := fun n => by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl fun k _ => by linear_combination p k ^ n * hQ k
  have w2 : ∀ k, (3125 * f ^ 4 + 256 * e ^ 5) * w k ^ 2 = R ^ 2 *
      (256 * e ^ 3 + 125 * f ^ 2 * p k ^ 2 - 200 * e * f * p k ^ 3 + 240 * e ^ 2 * p k ^ 4) :=
    fun k => by
      have h := hw k
      have h2 : ((5 * p k ^ 4 + e) * w k) ^ 2 = R ^ 2 := by rw [h]
      linear_combination w k ^ 2 * (-2800*e ^ 3*p k ^ 3 + 3000*e ^ 2*f*p k ^ 2 -
          6000*e ^ 2*p k ^ 7 - 3125*e*f ^ 2*p k + 5000*e*f*p k ^ 6 + 3125*f ^ 3 -
          3125*f ^ 2*p k ^ 5) * hQ k - (256 * e ^ 3 + 125 * f ^ 2 * p k ^ 2 -
        200 * e * f * p k ^ 3 + 240 * e ^ 2 * p k ^ 4) * h2 * (-1)
  have w3 : ∀ k, (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * w k ^ 3 = R ^ 3 *
      (32 * e ^ 2 * (2048 * e ^ 5 + 9375 * f ^ 4) - 100000 * e ^ 3 * f ^ 3 * p k +
        80000 * e ^ 4 * f ^ 2 * p k ^ 2 - 25 * f * (2816 * e ^ 5 + 3125 * f ^ 4) * p k ^ 3 +
        20 * e * (3328 * e ^ 5 + 9375 * f ^ 4) * p k ^ 4) :=
    fun k => by
      have h := hw k
      have h3 : ((5 * p k ^ 4 + e) * w k) ^ 3 = R ^ 3 := by rw [h]
      linear_combination w k ^ 3 * (1300000*e ^ 5*f ^ 3 + 5000000*e ^ 4*f ^ 3*p k ^ 4 -
          10000000*e ^ 4*f ^ 2*p k ^ 9 + 12500000*e ^ 3*f ^ 3*p k ^ 8 + 9765625*f ^ 7 +
          p k ^ 11*(-8320000*e ^ 6 - 23437500*e*f ^ 4) + p k ^ 10*(8800000*e ^ 5*f +
          9765625*f ^ 5) + p k ^ 7*(-4864000*e ^ 7 - 28125000*e ^ 2*f ^ 4)
          + p k ^ 6*(4800000*e ^ 6*f + 19531250*e*f ^ 5) + p k ^ 5*(-4800000*e ^ 5*f ^ 2 -
          9765625*f ^ 6) + p k ^ 3*(-1049600*e ^ 8 - 9687500*e ^ 3*f ^ 4)
          + p k ^ 2*(1120000*e ^ 7*f + 9765625*e ^ 2*f ^ 5) + p k*(-1200000*e ^ 6*f ^ 2 -
          9765625*e*f ^ 6)) * hQ k + (32 * e ^ 2 * (2048 * e ^ 5 + 9375 * f ^ 4) -
        100000 * e ^ 3 * f ^ 3 * p k + 80000 * e ^ 4 * f ^ 2 * p k ^ 2 -
        25 * f * (2816 * e ^ 5 + 3125 * f ^ 4) * p k ^ 3 +
        20 * e * (3328 * e ^ 5 + 9375 * f ^ 4) * p k ^ 4) * h3
  have s5 := step 0
  have s6 := step 1
  have s7 := step 2
  have s8 := step 3
  have s9 := step 4
  norm_num only at s5 s6 s7 s8 s9
  rw [s1', s0] at s5
  rw [s2, s1'] at s6
  rw [s3, s2] at s7
  rw [s4, s3] at s8
  rw [s5, s4] at s9
  have t2 : ∀ n, (3125 * f ^ 4 + 256 * e ^ 5) * ∑ k, p k ^ n * w k ^ 2 = R ^ 2 *
      (256 * e ^ 3 * ∑ k, p k ^ n + 125 * f ^ 2 * ∑ k, p k ^ (n + 2) -
        200 * e * f * ∑ k, p k ^ (n + 3) + 240 * e ^ 2 * ∑ k, p k ^ (n + 4)) := fun n => by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun k _ => by linear_combination p k ^ n * w2 k
  have t3 : ∀ n, (3125 * f ^ 4 + 256 * e ^ 5) ^ 2 * ∑ k, p k ^ n * w k ^ 3 = R ^ 3 *
      (32 * e ^ 2 * (2048 * e ^ 5 + 9375 * f ^ 4) * ∑ k, p k ^ n -
        100000 * e ^ 3 * f ^ 3 * ∑ k, p k ^ (n + 1) + 80000 * e ^ 4 * f ^ 2 * ∑ k, p k ^ (n + 2) -
        25 * f * (2816 * e ^ 5 + 3125 * f ^ 4) * ∑ k, p k ^ (n + 3) +
        20 * e * (3328 * e ^ 5 + 9375 * f ^ 4) * ∑ k, p k ^ (n + 4)) := fun n => by
    simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    exact sum_congr rfl fun k _ => by linear_combination p k ^ n * w3 k
  have a0 := t2 0
  have a1 := t2 1
  have a2 := t2 2
  have a3 := t2 3
  have a4 := t2 4
  have a5 := t2 5
  have b0 := t3 0
  have b1 := t3 1
  have b2 := t3 2
  have b3 := t3 3
  norm_num only at a0 a1 a2 a3 a4 a5 b0 b1 b2 b3
  rw [s0, s2, s3, s4] at a0
  rw [s1', s3, s4, s5] at a1
  rw [s2, s4, s5, s6] at a2
  rw [s3, s5, s6, s7] at a3
  rw [s4, s6, s7, s8] at a4
  rw [s5, s7, s8, s9] at a5
  rw [s0, s1', s2, s3, s4] at b0
  rw [s1', s2, s3, s4, s5] at b1
  rw [s2, s3, s4, s5, s6] at b2
  rw [s3, s4, s5, s6, s7] at b3
  simp only [pow_zero, one_mul, pow_one] at a0 a1 b0 b1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [a0]; ring
  · rw [a1]; ring
  · rw [a2]; ring
  · rw [a3]; ring
  · rw [a4]; ring
  · rw [a5]; ring
  · rw [b0]; ring
  · rw [b1]; ring
  · rw [b2]; ring
  · rw [b3]; ring

/-- The determinant of the two conditions that contact of order 4 puts on a quadric in the
coordinate: it is `75 (5fa - 4eb)⁵ / D²`. -/
theorem det_ne_zero [IsDomain K] {a b c d e f D M N U V T : K} (c75 : (75 : K) ≠ 0)
    (hDdef : D = 3125 * f ^ 4 + 256 * e ^ 5) (hD : D ≠ 0) (hu : 5 * f * a - 4 * e * b ≠ 0)
    (eM : D * M = -10 * e * (5 * f * a - 4 * e * b) ^ 2)
    (eN : D * N = 25 * f * (5 * f * a - 4 * e * b) ^ 2)
    (eU : D * U = b * d * (320 * e ^ 3) + (a * d + b * c) * (-400 * e ^ 2 * f) +
      (a * c + b * N) * (500 * e * f ^ 2) + (a * N + b * M) * (-625 * f ^ 3) +
      a * M * (-64 * e ^ 4))
    (eV : D * V = b * d * (-400 * e ^ 2 * f) + (a * d + b * c) * (500 * e * f ^ 2) +
      (a * c + b * N) * (-625 * f ^ 3) + (a * N + b * M) * (-64 * e ^ 4) +
      a * M * (80 * e ^ 3 * f))
    (eT : D * T = 15 * b * (5 * f * a - 4 * e * b) ^ 2) :
    M * (6 * V + T) - 3 * N * U ≠ 0 := by
  have eU' : D ^ 2 * U = D * (b * d * (320 * e ^ 3) + (a * d + b * c) * (-400 * e ^ 2 * f) +
      a * c * (500 * e * f ^ 2)) + (5 * f * a - 4 * e * b) ^ 2 *
      (25 * f * (b * (500 * e * f ^ 2) + a * (-625 * f ^ 3)) -
        10 * e * (b * (-625 * f ^ 3) + a * (-64 * e ^ 4))) := by
    linear_combination D * eU + (b * (500 * e * f ^ 2) + a * (-625 * f ^ 3)) * eN +
      (b * (-625 * f ^ 3) + a * (-64 * e ^ 4)) * eM
  have eV' : D ^ 2 * V = D * (b * d * (-400 * e ^ 2 * f) + (a * d + b * c) * (500 * e * f ^ 2) +
      a * c * (-625 * f ^ 3)) + (5 * f * a - 4 * e * b) ^ 2 *
      (25 * f * (b * (-625 * f ^ 3) + a * (-64 * e ^ 4)) -
        10 * e * (b * (-64 * e ^ 4) + a * (80 * e ^ 3 * f))) := by
    linear_combination D * eV + (b * (-625 * f ^ 3) + a * (-64 * e ^ 4)) * eN +
      (b * (-64 * e ^ 4) + a * (80 * e ^ 3 * f)) * eM
  have key : D ^ 3 * (M * (6 * V + T) - 3 * N * U) = 75 * D * (5 * f * a - 4 * e * b) ^ 5 := by
    have : D ^ 3 * (M * (6 * V + T) - 3 * N * U) =
        (D * M) * (6 * (D ^ 2 * V) + D * (D * T)) - 3 * (D * N) * (D ^ 2 * U) := by ring
    rw [this, eU', eV', eT, eM, eN, hDdef]
    ring
  intro h0
  rw [h0, mul_zero] at key
  exact mul_ne_zero (mul_ne_zero c75 hD) (pow_ne_zero 5 hu) key.symm

/-- **At a point with five different coordinates no plane has contact of order 4.** A linear form
that vanishes to order 4 along an arc through such a point is a multiple of `Σ xₖ`, which is zero
on the whole curve. -/
theorem constant_of_contact [IsDomain K] (h30 : (30 : K) ≠ 0) {p x₁ x₂ x₃ : Fin 5 → K}
    (h : IsArc p x₁ x₂ x₃) (hp : Function.Injective p) 
    (hind : ∀ s t : K, (∀ k, s * p k + t * x₁ k = 0) → t = 0)
    {l : Fin 5 → K} (h0 : ∑ k, l k * p k = 0) (h1 : ∑ k, l k * x₁ k = 0)
    (h2 : ∑ k, l k * x₂ k = 0) (h3 : ∑ k, l k * x₃ k = 0) : ∃ m, ∀ k, l k = m := by
  obtain ⟨e, f, hpoly, s4, hq⟩ := quintic h30 h.base
  replace hq := hq hp
  have hD := disc_ne_zero h30 hpoly hq
  have hQ : ∀ k, p k ^ 5 + e * p k + f = 0 := fun k => by
    have := hpoly (p k) 1
    simp only [one_pow, mul_one, one_mul] at this
    rw [this]; fin_cases k <;> simp
  obtain ⟨s1, s2, s3⟩ := h.base
  have c2 : (2 : K) ≠ 0 := fun h => h30 (by linear_combination 15 * h)
  have c3 : (3 : K) ≠ 0 := fun h => h30 (by linear_combination 10 * h)
  have c5 : (5 : K) ≠ 0 := fun h => h30 (by linear_combination 6 * h)
  have c4 : (4 : K) ≠ 0 := fun h => mul_ne_zero c2 c2 (by linear_combination h)
  -- `w k` is `R / (5 p_k⁴ + e)`, with a common numerator `R` instead of a quotient
  obtain ⟨R, w, hR, hw⟩ : ∃ (R : K) (w : Fin 5 → K), R ≠ 0 ∧
      ∀ k, (5 * p k ^ 4 + e) * w k = R :=
    ⟨∏ k, (5 * p k ^ 4 + e), fun k => ∏ j ∈ univ.erase k, (5 * p j ^ 4 + e),
      prod_ne_zero_iff.2 fun k _ => hq k, fun k =>
        mul_prod_erase univ (fun j => 5 * p j ^ 4 + e) (mem_univ k)⟩
  obtain ⟨a, ha⟩ : ∃ a, a = ∑ k, p k ^ 3 * x₁ k := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, b = ∑ k, p k ^ 4 * x₁ k := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, c = ∑ k, p k ^ 3 * x₂ k := ⟨_, rfl⟩
  obtain ⟨d, hd⟩ : ∃ d, d = ∑ k, p k ^ 4 * x₂ k := ⟨_, rfl⟩
  obtain ⟨M, hM⟩ : ∃ M, M = ∑ k, p k * x₂ k := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N, N = ∑ k, p k ^ 2 * x₂ k := ⟨_, rfl⟩
  have kx1 : ∀ k, R * x₁ k = (a * p k + b) * w k := fun k => by
    have := kernel hp hQ x₁ k
    rw [h.a1, h.b1, h.c1, ← ha, ← hb] at this
    linear_combination w k * this - x₁ k * hw k
  have kx2 : ∀ k, R * x₂ k = (d + c * p k + N * p k ^ 2 + M * p k ^ 3) * w k := fun k => by
    have := kernel hp hQ x₂ k
    rw [h.a2, ← hc, ← hd, ← hM, ← hN] at this
    linear_combination w k * this - x₂ k * hw k
  -- the two tangent directions `p` and `x₁` are independent
  have hu : 5 * f * a - 4 * e * b ≠ 0 := by
    intro hu
    have hf : 5 * f = 0 := hind b _ fun k => by
      refine (mul_eq_zero.1 (?_ : R * _ = 0)).resolve_left hR
      linear_combination 5 * f * kx1 k - b * p k * hw k + w k * p k * hu + 5 * b * w k * hQ k
    have he : 4 * e = 0 := hind a _ fun k => by
      refine (mul_eq_zero.1 (?_ : R * _ = 0)).resolve_left hR
      linear_combination 4 * e * kx1 k - a * p k * hw k - w k * hu + 5 * a * w k * hQ k
    have he' := (mul_eq_zero.1 he).resolve_left c4
    have hf' := (mul_eq_zero.1 hf).resolve_left c5
    exact hD (by rw [he', hf']; ring)
  -- the linear form is a polynomial in the coordinate, of degree at most 2
  obtain ⟨g, hg⟩ : ∃ g : ℕ → K, ∀ k, R * l k = g 0 + g 1 * p k + g 2 * p k ^ 2 +
      g 3 * p k ^ 3 + g 4 * p k ^ 4 := by
    refine ⟨fun n => match n with
      | 0 => (∑ j, p j ^ 4 * (l j * w j)) + (∑ j, l j * w j) * e
      | 1 => ∑ j, p j ^ 3 * (l j * w j)
      | 2 => ∑ j, p j ^ 2 * (l j * w j)
      | 3 => ∑ j, p j * (l j * w j)
      | _ => ∑ j, l j * w j, fun k => ?_⟩
    have := kernel hp hQ (fun k => l k * w k) k
    simp only [mul_assoc] at this ⊢
    linear_combination this - l k * hw k
  have s5 : ∑ k, p k ^ 5 = -5 * f := by
    have : ∑ k, (p k ^ 5 + e * p k + f) = 0 := sum_eq_zero fun k _ => hQ k
    rw [sum_add_distrib, sum_add_distrib, ← mul_sum, s1] at this
    simp at this
    linear_combination this
  have ex : ∀ z : Fin 5 → K, R * ∑ k, l k * z k = g 0 * ∑ k, z k + g 1 * ∑ k, p k * z k +
      g 2 * ∑ k, p k ^ 2 * z k + g 3 * ∑ k, p k ^ 3 * z k + g 4 * ∑ k, p k ^ 4 * z k := fun z => by
    simp only [mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun k _ => by linear_combination z k * hg k
  have g34 : g 3 = 0 ∧ g 4 = 0 := by
    have r0 := ex p
    have r1 := ex x₁
    simp only [← pow_succ, ← sq, Nat.reduceAdd] at r0
    rw [h0, s1, s2, s3, s4, s5, mul_zero] at r0
    rw [h1, h.a1, h.b1, h.c1, ← ha, ← hb, mul_zero] at r1
    constructor
    · refine (mul_eq_zero.1 (?_ : (5 * f * a - 4 * e * b) * g 3 = 0)).resolve_left hu
      linear_combination -b * r0 - 5 * f * r1
    · refine (mul_eq_zero.1 (?_ : (5 * f * a - 4 * e * b) * g 4 = 0)).resolve_left hu
      linear_combination a * r0 + 4 * e * r1
  -- the products of `x₁` and `x₂`, summed over the roots
  obtain ⟨N0, N1, N2, N3, N4, N5, C0, C1, C2, C3⟩ := residue_sums h.base s4 hQ hw
  set D := 3125 * f ^ 4 + 256 * e ^ 5 with hDdef
  have hR2 : R ^ 2 ≠ 0 := pow_ne_zero 2 hR
  have eM : D * M = -10 * e * (5 * f * a - 4 * e * b) ^ 2 := by
    have : R ^ 2 * ∑ k, x₁ k ^ 2 = a ^ 2 * ∑ k, p k ^ 2 * w k ^ 2 +
        2 * a * b * ∑ k, p k * w k ^ 2 + b ^ 2 * ∑ k, w k ^ 2 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun k _ => by rw [← mul_pow, kx1]; ring
    have h' := h.b2
    rw [sum_add_distrib, ← mul_sum, ← hM] at h'
    apply mul_left_cancel₀ (mul_ne_zero c2 hR2)
    linear_combination R ^ 2 * D * h' - D * this - a ^ 2 * N2 - 2 * a * b * N1 - b ^ 2 * N0
  have eN : D * N = 25 * f * (5 * f * a - 4 * e * b) ^ 2 := by
    have : R ^ 2 * ∑ k, p k * x₁ k ^ 2 = a ^ 2 * ∑ k, p k ^ 3 * w k ^ 2 +
        2 * a * b * ∑ k, p k ^ 2 * w k ^ 2 + b ^ 2 * ∑ k, p k * w k ^ 2 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun k _ => by
        linear_combination p k * (R * x₁ k + (a * p k + b) * w k) * kx1 k
    have h' := h.c2
    rw [sum_add_distrib, ← hN] at h'
    apply mul_left_cancel₀ hR2
    linear_combination R ^ 2 * D * h' - D * this - a ^ 2 * N3 - 2 * a * b * N2 - b ^ 2 * N1
  have eU : D * ∑ k, x₁ k * x₂ k = b * d * (320 * e ^ 3) +
      (a * d + b * c) * (-400 * e ^ 2 * f) + (a * c + b * N) * (500 * e * f ^ 2) +
      (a * N + b * M) * (-625 * f ^ 3) + a * M * (-64 * e ^ 4) := by
    have : R ^ 2 * ∑ k, x₁ k * x₂ k = b * d * ∑ k, w k ^ 2 +
        (a * d + b * c) * ∑ k, p k * w k ^ 2 +
        (a * c + b * N) * ∑ k, p k ^ 2 * w k ^ 2 + (a * N + b * M) * ∑ k, p k ^ 3 * w k ^ 2 +
        a * M * ∑ k, p k ^ 4 * w k ^ 2 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun k _ => by
        linear_combination R * x₂ k * kx1 k + (a * p k + b) * w k * kx2 k
    apply mul_left_cancel₀ hR2
    linear_combination D * this + b * d * N0 + (a * d + b * c) * N1 + (a * c + b * N) * N2 +
      (a * N + b * M) * N3 + a * M * N4
  have eV : D * ∑ k, p k * x₁ k * x₂ k = b * d * (-400 * e ^ 2 * f) +
      (a * d + b * c) * (500 * e * f ^ 2) + (a * c + b * N) * (-625 * f ^ 3) +
      (a * N + b * M) * (-64 * e ^ 4) + a * M * (80 * e ^ 3 * f) := by
    have : R ^ 2 * ∑ k, p k * x₁ k * x₂ k = b * d * ∑ k, p k * w k ^ 2 +
        (a * d + b * c) * ∑ k, p k ^ 2 * w k ^ 2 +
        (a * c + b * N) * ∑ k, p k ^ 3 * w k ^ 2 + (a * N + b * M) * ∑ k, p k ^ 4 * w k ^ 2 +
        a * M * ∑ k, p k ^ 5 * w k ^ 2 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun k _ => by
        linear_combination p k * (R * x₂ k * kx1 k + (a * p k + b) * w k * kx2 k)
    apply mul_left_cancel₀ hR2
    linear_combination D * this + b * d * N1 + (a * d + b * c) * N2 + (a * c + b * N) * N3 +
      (a * N + b * M) * N4 + a * M * N5
  have eT : D * ∑ k, x₁ k ^ 3 = 15 * b * (5 * f * a - 4 * e * b) ^ 2 := by
    have : R ^ 3 * ∑ k, x₁ k ^ 3 = a ^ 3 * ∑ k, p k ^ 3 * w k ^ 3 +
        3 * a ^ 2 * b * ∑ k, p k ^ 2 * w k ^ 3 + 3 * a * b ^ 2 * ∑ k, p k * w k ^ 3 +
        b ^ 3 * ∑ k, w k ^ 3 := by
      simp only [mul_sum, ← sum_add_distrib]
      exact sum_congr rfl fun k _ => by rw [← mul_pow, kx1]; ring
    apply mul_left_cancel₀ (mul_ne_zero hD (pow_ne_zero 3 hR))
    linear_combination D ^ 2 * this + a ^ 3 * C3 + 3 * a ^ 2 * b * C2 + 3 * a * b ^ 2 * C1 +
      b ^ 3 * C0
  -- the determinant of the last two conditions
  have r2 := ex x₂
  rw [h2, h.a2, ← hM, ← hN, g34.1, g34.2, mul_zero] at r2
  have r3 := ex x₃
  rw [h3, h.a3, g34.1, g34.2, mul_zero] at r3
  have b3 := h.b3
  have c3' := h.c3
  rw [sum_add_distrib] at b3
  rw [sum_add_distrib, sum_add_distrib, ← mul_sum, ← mul_sum] at c3'
  generalize ∑ k, x₁ k * x₂ k = U at eU b3
  generalize ∑ k, p k * x₁ k * x₂ k = V at eV c3'
  generalize ∑ k, x₁ k ^ 3 = T at eT c3'
  have c75 : (75 : K) ≠ 0 := fun h => mul_ne_zero c3 (mul_ne_zero c5 c5) (by
    linear_combination h)
  have hdet := det_ne_zero c75 hDdef hD hu eM eN eU eV eT
  have g1 : g 1 = 0 := by
    refine (mul_eq_zero.1 (?_ : (M * (6 * V + T) - 3 * N * U) * g 1 = 0)).resolve_left hdet
    linear_combination -(6 * V + T) * r2 - 3 * N * r3 - 3 * N * g 1 * b3 - N * g 2 * c3'
  have g2 : g 2 = 0 := by
    refine (mul_eq_zero.1 (?_ : (M * (6 * V + T) - 3 * N * U) * g 2 = 0)).resolve_left hdet
    linear_combination 3 * U * r2 + 3 * M * r3 + 3 * M * g 1 * b3 + M * g 2 * c3'
  refine ⟨l 0, fun k => mul_left_cancel₀ hR ?_⟩
  rw [hg, hg, g1, g2, g34.1, g34.2]; ring

/-! ## Points with two equal coordinates -/

/-! ## Points with two equal coordinates -/

/-- `p` is a point of contact of order 4: there is an arc through `p` on the curve, with a tangent
direction, and a plane `Σ lₖ xₖ = 0` (other than a multiple of `Σ xₖ = 0`, which contains the
curve) that vanishes on it modulo `t⁴`. -/
def IsHyperflex (p : Fin 5 → K) : Prop :=
  ∃ x₁ x₂ x₃ : Fin 5 → K, IsArc p x₁ x₂ x₃ ∧
    (∀ s t : K, (∀ k, s * p k + t * x₁ k = 0) → t = 0) ∧
    ∃ l : Fin 5 → K, (¬ ∃ m, ∀ k, l k = m) ∧ ∑ k, l k * p k = 0 ∧ ∑ k, l k * x₁ k = 0 ∧
      ∑ k, l k * x₂ k = 0 ∧ ∑ k, l k * x₃ k = 0

theorem IsArc.comp {p x₁ x₂ x₃ : Fin 5 → K} (h : IsArc p x₁ x₂ x₃) (τ : Perm (Fin 5)) :
    IsArc (fun k => p (τ k)) (fun k => x₁ (τ k)) (fun k => x₂ (τ k)) (fun k => x₃ (τ k)) where
  base := h.base.comp τ
  a1 := (Equiv.sum_comp τ x₁).trans h.a1
  a2 := (Equiv.sum_comp τ x₂).trans h.a2
  a3 := (Equiv.sum_comp τ x₃).trans h.a3
  b1 := (Equiv.sum_comp τ fun k => p k * x₁ k).trans h.b1
  b2 := (Equiv.sum_comp τ fun k => 2 * (p k * x₂ k) + x₁ k ^ 2).trans h.b2
  b3 := (Equiv.sum_comp τ fun k => p k * x₃ k + x₁ k * x₂ k).trans h.b3
  c1 := (Equiv.sum_comp τ fun k => p k ^ 2 * x₁ k).trans h.c1
  c2 := (Equiv.sum_comp τ fun k => p k ^ 2 * x₂ k + p k * x₁ k ^ 2).trans h.c2
  c3 := (Equiv.sum_comp τ fun k => 3 * (p k ^ 2 * x₃ k) + 6 * (p k * x₁ k * x₂ k) +
    x₁ k ^ 3).trans h.c3

theorem IsHyperflex.comp {p : Fin 5 → K} (h : IsHyperflex p) (τ : Perm (Fin 5)) :
    IsHyperflex fun k => p (τ k) := by
  obtain ⟨x₁, x₂, x₃, ha, hi, l, hl, h0, h1, h2, h3⟩ := h
  refine ⟨_, _, _, ha.comp τ, fun s t hst => hi s t fun k => ?_, fun k => l (τ k), ?_,
    (Equiv.sum_comp τ fun k => l k * p k).trans h0,
    (Equiv.sum_comp τ fun k => l k * x₁ k).trans h1,
    (Equiv.sum_comp τ fun k => l k * x₂ k).trans h2,
    (Equiv.sum_comp τ fun k => l k * x₃ k).trans h3⟩
  · simpa using hst (τ⁻¹ k)
  · rintro ⟨m, hm⟩
    exact hl ⟨m, fun k => by simpa using hm (τ⁻¹ k)⟩

/-- `α`, `β`, `γ` are the roots of `X³ + 2cX² + 3c²X + 4c³`. -/
structure IsRoots (c α β γ : K) : Prop where
  e1 : α + β + γ = -2 * c
  e2 : α * β + α * γ + β * γ = 3 * c ^ 2
  e3 : α * β * γ = -4 * c ^ 3

theorem IsRoots.disc {c α β γ : K} (h : IsRoots c α β γ) :
    ((α - β) * (α - γ) * (β - γ)) ^ 2 = -200 * c ^ 6 := by
  obtain ⟨e1, e2, e3⟩ := h
  have hg : γ = -2 * c - α - β := by linear_combination e1
  subst hg
  grind

theorem IsRoots.eval {c α β γ : K} (h : IsRoots c α β γ) (x : K) :
    (x - α) * (x - β) * (x - γ) = x ^ 3 + 2 * c * x ^ 2 + 3 * c ^ 2 * x + 4 * c ^ 3 := by
  linear_combination -x ^ 2 * h.e1 + x * h.e2 - h.e3

/-- The point `[c : c : α : β : γ]`. -/
def doublePoint (c α β γ : K) : Fin 5 → K := ![c, c, α, β, γ]

theorem onBring_doublePoint {c α β γ : K} (h : IsRoots c α β γ) :
    OnBring (doublePoint c α β γ) := by
  obtain ⟨e1, e2, e3⟩ := h
  have hg : γ = -2 * c - α - β := by linear_combination e1
  subst hg
  refine ⟨?_, ?_, ?_⟩ <;> rw [Fin.sum_univ_five] <;> simp [doublePoint] <;> grind

theorem isHyperflex_doublePoint [IsDomain K] (h10 : (10 : K) ≠ 0) {c α β γ : K}
    (h : IsRoots c α β γ) (hc : c ≠ 0) : IsHyperflex (doublePoint c α β γ) := by
  have c200 : (200 : K) ≠ 0 := fun h0 => mul_ne_zero h10 (mul_ne_zero h10 (fun h2 => h10 (by
    linear_combination 5 * h2) : (2 : K) ≠ 0)) (by linear_combination h0)
  obtain ⟨r, hr⟩ : ∃ r, r = (α - β) * (α - γ) * (β - γ) := ⟨_, rfl⟩
  have hr0 : r ≠ 0 := by
    intro h0
    have := h.disc
    rw [← hr, h0] at this
    exact mul_ne_zero c200 (pow_ne_zero 6 hc) (by linear_combination this)
  have hb := onBring_doublePoint h
  have hl := h.eval c
  have hrr : r ^ 2 = r * ((α - β) * (α - γ) * (β - γ)) := by rw [← hr, sq]
  refine ⟨![r, -r, 0, 0, 0], ![0, 0, r * (β - γ) * (β + γ - 2 * c),
    -(r * (α - γ) * (α + γ - 2 * c)), r * (α - β) * (α + β - 2 * c)], 0,
    ⟨hb, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, fun s t hst => ?_,
    fun k => (doublePoint c α β γ k - c) ^ 2, ?_, ?_, ?_, ?_, ?_⟩
  · simp [Fin.sum_univ_five]
  · simp [Fin.sum_univ_five]; ring
  · simp
  · simp [Fin.sum_univ_five, doublePoint]
  · simp [Fin.sum_univ_five, doublePoint]; linear_combination 2 * hrr
  · simp [Fin.sum_univ_five]
  · simp [Fin.sum_univ_five, doublePoint]
  · simp [Fin.sum_univ_five, doublePoint]; linear_combination 2 * c * hrr
  · simp [Fin.sum_univ_five, doublePoint]; ring
  · have a0 := hst 0
    have a1 := hst 1
    simp [doublePoint] at a0 a1
    have : (2 * r) * t = 0 := by linear_combination a0 - a1
    exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero (fun h2 => h10 (by
      linear_combination 5 * h2)) hr0)
  · rintro ⟨m, hm⟩
    have m0 := hm 0
    have m2 := hm 2
    simp [doublePoint] at m0 m2
    rw [← m0] at m2
    have : α - c = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 m2
    refine mul_ne_zero h10 (pow_ne_zero 3 hc) ?_
    linear_combination -hl - (c - β) * (c - γ) * this
  · obtain ⟨s1, s2, s3⟩ := hb
    rw [Fin.sum_univ_five] at s1 s2 s3 ⊢
    simp [doublePoint] at s1 s2 s3 ⊢
    linear_combination s3 - 2 * c * s2 + c ^ 2 * s1
  · simp [Fin.sum_univ_five, doublePoint]
  · simp [Fin.sum_univ_five, doublePoint]; ring
  · simp

set_option maxRecDepth 100000 in
theorem exists_perm_pair : ∀ i j : Fin 5, i ≠ j → ∃ τ : Perm (Fin 5), τ 0 = i ∧ τ 1 = j := by
  decide

/-- A point of Bring's curve with two equal coordinates is `[c : c : α : β : γ]`, up to the order
of the coordinates. -/
theorem exists_doublePoint [IsDomain K] (h6 : (6 : K) ≠ 0) {p : Fin 5 → K} (hp : p ≠ 0)
    (hB : OnBring p) {i j : Fin 5} (hij : i ≠ j) (h : p i = p j) :
    ∃ (τ : Perm (Fin 5)) (c α β γ : K), c ≠ 0 ∧ IsRoots c α β γ ∧
      ∀ k, p (τ k) = doublePoint c α β γ k := by
  have h2 : (2 : K) ≠ 0 := fun h0 => h6 (by linear_combination 3 * h0)
  have h3 : (3 : K) ≠ 0 := fun h0 => h6 (by linear_combination 2 * h0)
  obtain ⟨τ, h0, h1⟩ := exists_perm_pair i j hij
  obtain ⟨s1, s2, s3⟩ := hB.comp τ
  rw [Fin.sum_univ_five] at s1 s2 s3
  simp only [h0, h1, ← h] at s1 s2 s3
  have e1 : p (τ 2) + p (τ 3) + p (τ 4) = -2 * p i := by linear_combination s1
  have e2 : p (τ 2) * p (τ 3) + p (τ 2) * p (τ 4) + p (τ 3) * p (τ 4) = 3 * p i ^ 2 := by
    apply mul_left_cancel₀ h2
    linear_combination (p (τ 2) + p (τ 3) + p (τ 4) - 2 * p i) * e1 - s2
  have e3 : p (τ 2) * p (τ 3) * p (τ 4) = -4 * p i ^ 3 := by
    apply mul_left_cancel₀ h3
    linear_combination s3 - (p (τ 2) ^ 2 + p (τ 3) ^ 2 + p (τ 4) ^ 2) * e1 +
      (p (τ 2) + p (τ 3) + p (τ 4)) * e2 + 2 * p i * s2 + 3 * p i ^ 2 * e1
  have hR : IsRoots (p i) (p (τ 2)) (p (τ 3)) (p (τ 4)) := ⟨e1, e2, e3⟩
  refine ⟨τ, p i, p (τ 2), p (τ 3), p (τ 4), fun hc => hp (funext fun k => ?_), hR, fun k => ?_⟩
  · have ev : ∀ x, (x - p (τ 2)) * (x - p (τ 3)) * (x - p (τ 4)) = 0 → x = 0 := fun x hx => by
      rw [hR.eval, hc] at hx
      exact pow_eq_zero_iff (n := 3) (by norm_num) |>.1 (by linear_combination hx)
    obtain ⟨m, rfl⟩ := τ.surjective k
    fin_cases m
    · exact h0 ▸ hc
    · exact (h1 ▸ h ▸ hc :)
    · exact ev _ (by simp)
    · exact ev _ (by simp)
    · exact ev _ (by simp)
  · fin_cases k <;> simp [doublePoint, h0, h1, h]

/-! ## The sixty points -/

/-- **The points of contact of order 4 are the points with two equal coordinates.** -/
theorem isHyperflex_iff [IsDomain K] (h30 : (30 : K) ≠ 0) {p : Fin 5 → K} (hp : p ≠ 0)
    (hB : OnBring p) : IsHyperflex p ↔ ∃ i j, i ≠ j ∧ p i = p j := by
  have h6 : (6 : K) ≠ 0 := fun h => h30 (by linear_combination 5 * h)
  have h10 : (10 : K) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  constructor
  · rintro ⟨x₁, x₂, x₃, ha, hi, l, hl, h0, h1, h2, h3⟩
    by_contra hne
    push_neg at hne
    exact hl (constant_of_contact h30 ha (fun i j hij => by_contra fun h => hne i j h hij) hi
      h0 h1 h2 h3)
  · rintro ⟨i, j, hij, h⟩
    obtain ⟨τ, c, α, β, γ, hc, hR, hk⟩ := exists_doublePoint h6 hp hB hij h
    have := (isHyperflex_doublePoint h10 hR hc).comp τ⁻¹
    simp only [← hk, Perm.inv_def, Equiv.apply_symm_apply] at this
    exact this

theorem IsRoots.ne [IsDomain K] (h10 : (10 : K) ≠ 0) {c α β γ : K} (h : IsRoots c α β γ)
    (hc : c ≠ 0) : α ≠ β ∧ α ≠ γ ∧ β ≠ γ := by
  have c200 : (200 : K) ≠ 0 := fun h0 => mul_ne_zero h10 (mul_ne_zero h10 (fun h2 => h10 (by
    linear_combination 5 * h2) : (2 : K) ≠ 0)) (by linear_combination h0)
  have hd : ((α - β) * (α - γ) * (β - γ)) ^ 2 ≠ 0 := by
    rw [h.disc]
    exact fun h0 => mul_ne_zero c200 (pow_ne_zero 6 hc) (by linear_combination -h0)
  refine ⟨fun e => hd ?_, fun e => hd ?_, fun e => hd ?_⟩ <;> rw [e] <;> ring

/-- Two points with a double coordinate differ by a scalar and a permutation. -/
theorem exists_perm_doublePoint [IsDomain K] (h10 : (10 : K) ≠ 0) {α β γ c α' β' γ' : K}
    (h : IsRoots 1 α β γ) (h' : IsRoots c α' β' γ') (hc : c ≠ 0) :
    ∃ σ : Perm (Fin 5), ∀ k, doublePoint c α' β' γ' (σ k) = c * doublePoint 1 α β γ k := by
  obtain ⟨n1, n2, n3⟩ := h.ne h10 one_ne_zero
  have m : ∀ x, x = α ∨ x = β ∨ x = γ → c * x = α' ∨ c * x = β' ∨ c * x = γ' := fun x hx => by
    have e : (c * x - α') * (c * x - β') * (c * x - γ') = 0 := by
      rw [h'.eval]
      have : (x - α) * (x - β) * (x - γ) = 0 := by rcases hx with rfl | rfl | rfl <;> ring
      rw [h.eval] at this
      linear_combination c ^ 3 * this
    rcases mul_eq_zero.1 e with e | e
    · rcases mul_eq_zero.1 e with e | e
      · exact Or.inl (sub_eq_zero.1 e)
      · exact Or.inr (Or.inl (sub_eq_zero.1 e))
    · exact Or.inr (Or.inr (sub_eq_zero.1 e))
  have inj : ∀ {x y}, x ≠ y → c * x ≠ c * y := fun hxy h => hxy (mul_left_cancel₀ hc h)
  have fin : ∀ (σ : Perm (Fin 5)) (i₂ i₃ i₄ : Fin 5),
      σ 0 = 0 ∧ σ 1 = 1 ∧ σ 2 = i₂ ∧ σ 3 = i₃ ∧ σ 4 = i₄ →
      c * α = doublePoint c α' β' γ' i₂ → c * β = doublePoint c α' β' γ' i₃ →
      c * γ = doublePoint c α' β' γ' i₄ →
      ∃ σ : Perm (Fin 5), ∀ k, doublePoint c α' β' γ' (σ k) = c * doublePoint 1 α β γ k :=
    fun σ i₂ i₃ i₄ ⟨s0, s1, t2, t3, t4⟩ s2 s3 s4 => ⟨σ, fun k => by
      fin_cases k
      · simp [s0, doublePoint]
      · simp [s1, doublePoint]
      · exact (congrArg _ t2).trans s2.symm
      · exact (congrArg _ t3).trans s3.symm
      · exact (congrArg _ t4).trans s4.symm⟩
  rcases m α (by simp) with a | a | a <;> rcases m β (by simp) with b | b | b <;>
    rcases m γ (by simp) with g | g | g
  all_goals first
    | exact absurd (a.trans b.symm) (inj n1)
    | exact absurd (a.trans g.symm) (inj n2)
    | exact absurd (b.trans g.symm) (inj n3)
    | exact fin 1 2 3 4 (by decide) a b g
    | exact fin (swap 3 4) 2 4 3 (by decide) a b g
    | exact fin (swap 2 3) 3 2 4 (by decide) a b g
    | exact fin (swap 2 4) 4 3 2 (by decide) a b g
    | exact fin (swap 2 3 * swap 3 4) 3 4 2 (by decide) a b g
    | exact fin (swap 3 4 * swap 2 3) 4 2 3 (by decide) a b g

/-- The four values `1, α, β, γ`. -/
def values (α β γ : K) : Fin 4 → K := ![1, α, β, γ]

/-- The position of each coordinate of `[1 : 1 : α : β : γ]` in the list of values. -/
def slot : Fin 5 → Fin 4 := ![0, 0, 1, 2, 3]

theorem doublePoint_eq (α β γ : K) : doublePoint 1 α β γ = fun k => values α β γ (slot k) := by
  funext k; fin_cases k <;> rfl

theorem values_injective [IsDomain K] (h10 : (10 : K) ≠ 0) {α β γ : K} (h : IsRoots 1 α β γ) :
    Function.Injective (values α β γ) := by
  obtain ⟨n1, n2, n3⟩ := h.ne h10 one_ne_zero
  have hl := h.eval 1
  have hne : ((1 : K) - α) * (1 - β) * (1 - γ) ≠ 0 := by
    rw [hl]; exact fun h0 => h10 (by linear_combination h0)
  have a1 : (1 : K) ≠ α := fun e => hne (by rw [← e]; ring)
  have b1 : (1 : K) ≠ β := fun e => hne (by rw [← e]; ring)
  have g1 : (1 : K) ≠ γ := fun e => hne (by rw [← e]; ring)
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp [values] at hij ⊢ <;> first
    | exact absurd hij a1 | exact absurd hij b1 | exact absurd hij g1
    | exact absurd hij.symm a1 | exact absurd hij.symm b1 | exact absurd hij.symm g1
    | exact absurd hij n1 | exact absurd hij n2 | exact absurd hij n3
    | exact absurd hij.symm n1 | exact absurd hij.symm n2 | exact absurd hij.symm n3

set_option maxRecDepth 100000 in
theorem card_slot : (univ.image fun (τ : Perm (Fin 5)) (k : Fin 5) => slot (τ k)).card = 60 := by
  decide +kernel

theorem slot_pair : ∀ i j : Fin 5, i ≠ j → slot i = slot j → slot i = 0 := by decide

/-- **Bring's curve has exactly 60 points of contact of order 4, and `S₅` permutes them
transitively** (Braden and Disney-Hogg, Proposition 3.3). With `α`, `β`, `γ` the roots of
`X³ + 2X² + 3X + 4`, they are the points `[1 : 1 : α : β : γ]` and their permutations. The 60
vectors obtained by permuting the coordinates represent 60 different points, because no two of
them are proportional.

A point of a curve of genus `g` is a Weierstrass point when a holomorphic differential vanishes
there to order at least `g`. On a canonical curve the differentials are the linear forms, so for
Bring's curve, of genus 4 in `ℙ³ = {Σ xₖ = 0}`, these are the points of contact of order 4.

That these are the Weierstrass points of the function field of the curve, defined by orders of
poles, is `RiemannRoch.IsBring.weierstrass_points` in `QOU.MathlibExt.BringGenus`. -/
theorem hyperflexes [IsDomain K] (h30 : (30 : K) ≠ 0) {α β γ : K} (h : IsRoots 1 α β γ) :
    (∀ p : Fin 5 → K, p ≠ 0 → OnBring p → (IsHyperflex p ↔ ∃ (c : K) (τ : Perm (Fin 5)),
      c ≠ 0 ∧ ∀ k, p (τ k) = c * doublePoint 1 α β γ k)) ∧
    (∀ τ : Perm (Fin 5), OnBring fun k => doublePoint 1 α β γ (τ k)) ∧
    (Set.range fun (τ : Perm (Fin 5)) (k : Fin 5) => doublePoint 1 α β γ (τ k)).ncard = 60 ∧
    ∀ (c : K) (τ τ' : Perm (Fin 5)),
      (∀ k, doublePoint 1 α β γ (τ' k) = c * doublePoint 1 α β γ (τ k)) → c = 1 := by
  have h6 : (6 : K) ≠ 0 := fun h => h30 (by linear_combination 5 * h)
  have h10 : (10 : K) ≠ 0 := fun h => h30 (by linear_combination 3 * h)
  have hv := values_injective h10 h
  refine ⟨fun p hp hB => ?_, fun τ => (onBring_doublePoint h).comp τ, ?_, fun c τ τ' hc => ?_⟩
  · rw [isHyperflex_iff h30 hp hB]
    constructor
    · rintro ⟨i, j, hij, e⟩
      obtain ⟨τ, c, α', β', γ', hc, hR, hk⟩ := exists_doublePoint h6 hp hB hij e
      obtain ⟨σ, hσ⟩ := exists_perm_doublePoint h10 h hR hc
      exact ⟨c, τ * σ, hc, fun k => by rw [Perm.mul_apply, hk, hσ]⟩
    · rintro ⟨c, τ, -, hk⟩
      exact ⟨τ 0, τ 1, τ.injective.ne (by decide), by rw [hk, hk]; rfl⟩
  · have e : (Set.range fun (τ : Perm (Fin 5)) (k : Fin 5) => doublePoint 1 α β γ (τ k)) =
        (fun f : Fin 5 → Fin 4 => fun k => values α β γ (f k)) ''
          ((univ.image fun (τ : Perm (Fin 5)) (k : Fin 5) => slot (τ k) :
            Finset (Fin 5 → Fin 4)) : Set (Fin 5 → Fin 4)) := by
      rw [doublePoint_eq, coe_image, coe_univ, Set.image_univ, ← Set.range_comp]
      rfl
    rw [e, Set.ncard_image_of_injective _ fun f g hfg => funext fun k => hv (congrFun hfg k),
      Set.ncard_coe_finset, card_slot]
  · rw [doublePoint_eq] at hc
    have a := hc (τ'⁻¹ 0)
    have b := hc (τ'⁻¹ 1)
    simp only [Perm.inv_def, Equiv.apply_symm_apply] at a b
    have c0 : c ≠ 0 := by
      rintro rfl; rw [zero_mul] at a; exact one_ne_zero (a : (1 : K) = 0)
    have s := slot_pair _ _ (τ.injective.ne (τ'⁻¹.injective.ne (by decide : (0 : Fin 5) ≠ 1)))
      (hv (mul_left_cancel₀ c0 (a.symm.trans b)))
    simp only [Perm.inv_def] at s
    rw [s] at a
    have a' : (1 : K) = c * 1 := a
    rw [a', mul_one]

end BringWeierstrassPoints
