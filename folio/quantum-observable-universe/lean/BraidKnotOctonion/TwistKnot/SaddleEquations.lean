import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Tactic

/-!
# The saddle equations of a twist knot and its A-polynomial

Let `K_p` be the twist knot with `p` full twists. Masbaum's formula writes the coloured Jones
polynomial `J_{K_p}(n)` as a sum over `k` and `l` of a term `F(n, k, l)`. The ratios of this term
under a unit step in `n`, `k` and `l` are rational functions `f₀`, `f₁`, `f₂` of `q`, `q^n`,
`q^k`, `q^l`. Takata puts `q = 1`, `q^n = m²`, `q^k = x`, `q^l = y` in the three equations
`f₀ = l`, `f₁ = 1`, `f₂ = 1`, eliminates `x` and `y`, and finds the A-polynomial `A_{K_p}(l, m)`,
in the form given by Hoste and Shanahan.

Everything here holds over any commutative ring in which `m`, `x`, `y` and the three
denominators are units.

* `rileyH p s x`: the polynomial `h_p` of the source, for every integer `p`, as a polynomial in
  `s = m² + m⁻²` and `x`. It is `S_p(T) + (s - x - T) S_{p-1}(T)` with the Chebyshev polynomials
  `S_p` and `T = (1 - x) s + x² + 1`.
* `hosteShanahan l m p`: the polynomial `A_{K_p}(l, m)`, by the recursion of Hoste and Shanahan
  with their initial values.
* `takata_theorem_2_2`: Theorem 2.2 of Takata.

## The idea

At `q = 1` the first equation is linear in `x`. The second says that `y + y⁻¹ = T`. The third is
`y^{2p+1} + 1 = x y (y^{2p-1} + 1)`, and both brackets are `y + 1` times a power of `y` times a
difference of two consecutive Chebyshev polynomials in `y + y⁻¹`. So the third equation is
`(y + 1)(1 - x) y^p h_p = 0`. The three-term recursion of `S_p(T)` becomes the recursion of Hoste
and Shanahan once `x` is replaced by its value.

The file `BraidKnotOctonion/TwistKnot/Representation.lean` proves, from the group of the knot,
that this polynomial cuts out the pairs (longitude, meridian) of eigenvalues.
-/

namespace QOU.BraidKnot.TwistKnot

open Polynomial Polynomial.Chebyshev

variable {R : Type*} [CommRing R]

/-- The value `S_p(t)` of the rescaled Chebyshev polynomial of the second kind, for `p : ℤ`. -/
noncomputable def chebS (p : ℤ) (t : R) : R := (Polynomial.Chebyshev.S R p).eval t

theorem chebS_add_one (p : ℤ) (t : R) : chebS (p + 1) t = t * chebS p t - chebS (p - 1) t := by
  simp [chebS, S_add_one]

@[simp] theorem chebS_zero (t : R) : chebS 0 t = 1 := by simp [chebS]
@[simp] theorem chebS_neg_one (t : R) : chebS (-1) t = 0 := by simp [chebS]
@[simp] theorem chebS_one (t : R) : chebS 1 t = t := by simp [chebS]

theorem chebS_sq (p : ℤ) (t : R) :
    chebS (p - 1) t ^ 2 + chebS p t ^ 2 - t * chebS (p - 1) t * chebS p t = 1 := by
  have h := congrArg (Polynomial.eval t) (S_sq_add_S_sq R (p - 1))
  simpa [chebS] using h

/-- `y^{p+1} + y^{-p} = (y + 1) (S_p - S_{p-1})(y + y⁻¹)` for a unit `y` and every integer `p`. -/
theorem zpow_add_zpow_neg (y : Rˣ) (p : ℤ) :
    ((y ^ (p + 1) : Rˣ) : R) + ((y ^ (-p) : Rˣ) : R)
      = (y + 1) * (chebS p ((y : R) + ↑y⁻¹) - chebS (p - 1) ((y : R) + ↑y⁻¹)) := by
  have key : ∀ n : ℤ,
      ((y ^ (n + 1 + 1) : Rˣ) : R) + ((y ^ (-(n + 1)) : Rˣ) : R)
        = ((y : R) + ↑y⁻¹) * (((y ^ (n + 1) : Rˣ) : R) + ((y ^ (-n) : Rˣ) : R))
          - (((y ^ n : Rˣ) : R) + ((y ^ (-(n - 1)) : Rˣ) : R)) := by
    intro n
    have e1 : (y ^ (n + 1 + 1) : Rˣ) = y ^ n * y * y := by rw [zpow_add_one, zpow_add_one]
    have e2 : (y ^ (n + 1) : Rˣ) = y ^ n * y := zpow_add_one y n
    have e3 : (y ^ (-(n + 1)) : Rˣ) = y ^ (-n) * y⁻¹ := by
      rw [neg_add, ← sub_eq_add_neg, zpow_sub_one]
    have e4 : (y ^ (-(n - 1)) : Rˣ) = y ^ (-n) * y := by
      rw [show -(n - 1) = -n + 1 by ring, zpow_add_one]
    rw [e1, e2, e3, e4]
    push_cast
    linear_combination (-((y ^ n : Rˣ) : R)) * y.mul_inv
  have step : ∀ n : ℤ, chebS (n + 1) ((y : R) + ↑y⁻¹) - chebS (n + 1 - 1) ((y : R) + ↑y⁻¹)
      = ((y : R) + ↑y⁻¹) * (chebS n ((y : R) + ↑y⁻¹) - chebS (n - 1) ((y : R) + ↑y⁻¹))
        - (chebS (n - 1) ((y : R) + ↑y⁻¹) - chebS (n - 1 - 1) ((y : R) + ↑y⁻¹)) := by
    intro n
    have h1 := chebS_add_one n ((y : R) + ↑y⁻¹)
    have h2 := chebS_add_one (n - 1) ((y : R) + ↑y⁻¹)
    rw [sub_add_cancel] at h2
    rw [add_sub_cancel_right]
    linear_combination h1 - h2
  have both : ∀ n : ℤ,
      (((y ^ (n + 1) : Rˣ) : R) + ((y ^ (-n) : Rˣ) : R)
        = (y + 1) * (chebS n ((y : R) + ↑y⁻¹) - chebS (n - 1) ((y : R) + ↑y⁻¹))) ∧
      (((y ^ n : Rˣ) : R) + ((y ^ (-(n - 1)) : Rˣ) : R)
        = (y + 1) * (chebS (n - 1) ((y : R) + ↑y⁻¹) - chebS (n - 1 - 1) ((y : R) + ↑y⁻¹))) := by
    intro n
    induction n using Int.induction_on with
    | zero =>
      have h2 := chebS_add_one (-1) ((y : R) + ↑y⁻¹)
      norm_num at h2 ⊢
      have h3 : chebS (-2) ((y : R) + ↑y⁻¹) = -1 := by linear_combination h2
      rw [h3]; ring
    | succ i ih =>
      refine ⟨?_, ?_⟩
      · rw [key, step, ih.1, ih.2]; ring
      · simpa using ih.1
    | pred i ih =>
      refine ⟨?_, ?_⟩
      · simpa using ih.2
      · have k := key (-(i : ℤ) - 1)
        have s := step (-(i : ℤ) - 1)
        rw [sub_add_cancel] at k s
        have a := ih.1
        have b := ih.2
        linear_combination k + ((y : R) + ↑y⁻¹) * b - a - (y + 1) * s
  exact (both p).1

/-- The trace `T = (1 - x) s + x² + 1` that `y + y⁻¹` is equal to, with `s = m² + m⁻²`. -/
def saddleT (s x : R) : R := (1 - x) * s + x ^ 2 + 1

/-- The polynomial `h_p` of the source, in `s = m² + m⁻²` and `x`, for every integer `p`. -/
noncomputable def rileyH (p : ℤ) (s x : R) : R :=
  chebS p (saddleT s x) + (s - x - saddleT s x) * chebS (p - 1) (saddleT s x)

@[simp] theorem rileyH_zero (s x : R) : rileyH 0 s x = 1 := by simp [rileyH]

/-- `h₁ = b / m²` with `b = m⁴ - x m² + 1`. -/
@[simp] theorem rileyH_one (s x : R) : rileyH 1 s x = s - x := by simp [rileyH]

/-- The three-term recursion `h_{p+1} = (a / m²) h_p - h_{p-1}`. -/
theorem rileyH_add_one (p : ℤ) (s x : R) :
    rileyH (p + 1) s x = saddleT s x * rileyH p s x - rileyH (p - 1) s x := by
  have h1 := chebS_add_one p (saddleT s x)
  have h2 := chebS_add_one (p - 1) (saddleT s x)
  rw [sub_add_cancel] at h2
  simp only [rileyH, add_sub_cancel_right]
  linear_combination h1 + (s - x - saddleT s x) * h2

/-- `h_{-1} = T - s + x`. -/
@[simp] theorem rileyH_neg_one (s x : R) : rileyH (-1) s x = saddleT s x - s + x := by
  have h := rileyH_add_one 0 s x
  simp only [zero_add, zero_sub, rileyH_zero, rileyH_one] at h
  linear_combination h

/-- The coefficient `c` in the recursion of Hoste and Shanahan. -/
def hsC (l m : R) : R :=
  -l + l ^ 2 + 2 * l * m ^ 2 + m ^ 4 + 2 * l * m ^ 4 + l ^ 2 * m ^ 4 + 2 * l * m ^ 6 + m ^ 8
    - l * m ^ 8

/-- The coefficient `d` in the recursion of Hoste and Shanahan. -/
def hsD (l m : R) : R := m ^ 4 * (l + m ^ 2) ^ 4

/-- `A_{K_p}(l, m)` for `p ≥ 0`. -/
def hsPos (l m : R) : ℕ → R
  | 0 => 1
  | 1 => l + m ^ 6
  | 2 => -l ^ 2 + l ^ 3 + 2 * l ^ 2 * m ^ 2 + l * m ^ 4 + 2 * l ^ 2 * m ^ 4 - l * m ^ 6
      - l ^ 2 * m ^ 8 + 2 * l * m ^ 10 + l ^ 2 * m ^ 10 + 2 * l * m ^ 12 + m ^ 14 - l * m ^ 14
  | n + 3 => hsC l m * hsPos l m (n + 2) - hsD l m * hsPos l m (n + 1)

/-- `A_{K_{-p}}(l, m)` for `p ≥ 0`. -/
def hsNeg (l m : R) : ℕ → R
  | 0 => 1
  | 1 => -l + l * m ^ 2 + m ^ 4 + 2 * l * m ^ 4 + l ^ 2 * m ^ 4 + l * m ^ 6 - l * m ^ 8
  | n + 2 => hsC l m * hsNeg l m (n + 1) - hsD l m * hsNeg l m n

/-- The polynomial `A_{K_p}(l, m)` of the twist knot `K_p`, by the recursion of Hoste and
Shanahan, which starts from the values at `p = -1, 0, 1, 2`. -/
def hosteShanahan (l m : R) : ℤ → R
  | Int.ofNat n => hsPos l m n
  | Int.negSucc n => hsNeg l m (n + 1)

/-- For `p > 0`: `A_{K_p}(l, m) = (m² + l)^{2p-1} (m²)^p h_p(m, x)` as soon as
`x (m² + l) = l m² + 1`. -/
theorem hsPos_eq (l x : R) (m : Rˣ) (hx : x * (m ^ 2 + l) = l * m ^ 2 + 1) (n : ℕ) :
    hsPos l (m : R) (n + 1)
      = (m ^ 2 + l) ^ (2 * n + 1) * ((m : R) ^ 2) ^ (n + 1)
          * rileyH (n + 1 : ℤ) ((m : R) ^ 2 + (↑m⁻¹ : R) ^ 2) x := by
  have hm : (m : R) ^ 2 * (↑m⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, m.mul_inv, one_pow]
  set M : R := (m : R) ^ 2 with hM
  set N : R := (↑m⁻¹ : R) ^ 2 with hN
  have hc : hsC l (m : R) = (M + l) ^ 2 * M * saddleT (M + N) x := by
    have e : hsC l (m : R) = -l + l ^ 2 + 2 * l * M + M ^ 2 + 2 * l * M ^ 2 + l ^ 2 * M ^ 2
        + 2 * l * M ^ 3 + M ^ 4 - l * M ^ 4 := by rw [hM]; unfold hsC; ring
    rw [e]; unfold saddleT
    linear_combination (-(M + l) ^ 2 * (1 - x)) * hm
      - ((M + l) * (-(M ^ 2) - 1) + M * (x * (M + l) + (l * M + 1))) * hx
  have hd : hsD l (m : R) = M ^ 2 * (M + l) ^ 4 := by rw [hM]; unfold hsD; ring
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 =>
      simp only [hsPos, Nat.cast_zero, zero_add, rileyH_one]
      have e : (m : R) ^ 6 = M ^ 3 := by rw [hM]; ring
      rw [e]
      linear_combination (-(M + l)) * hm + M * hx
    | 1 =>
      have h2 := rileyH_add_one 1 (M + N) x
      norm_num at h2 ⊢
      rw [h2]
      have e : hsPos l (m : R) 2 = -l ^ 2 + l ^ 3 + 2 * l ^ 2 * M + l * M ^ 2 + 2 * l ^ 2 * M ^ 2
          - l * M ^ 3 - l ^ 2 * M ^ 4 + 2 * l * M ^ 5 + l ^ 2 * M ^ 5 + 2 * l * M ^ 6 + M ^ 7
          - l * M ^ 7 := by rw [hM]; simp only [hsPos]; ring
      have e1 : (M + l) * M * (M + N - x) = l + M ^ 3 := by
        linear_combination (M + l) * hm - M * hx
      have e2 : hsC l (m : R) = -l + l ^ 2 + 2 * l * M + M ^ 2 + 2 * l * M ^ 2 + l ^ 2 * M ^ 2
        + 2 * l * M ^ 3 + M ^ 4 - l * M ^ 4 := by rw [hM]; unfold hsC; ring
      rw [e]
      rw [e2] at hc
      linear_combination (l + M ^ 3) * hc - (M + l) ^ 2 * M * saddleT (M + N) x * e1
    | k + 2 =>
      have i1 := ih (k + 1) (by omega)
      have i0 := ih k (by omega)
      have h2 := rileyH_add_one ((k : ℤ) + 1 + 1) (M + N) x
      rw [add_sub_cancel_right] at h2
      push_cast at i1 ⊢
      rw [show (k : ℤ) + 2 + 1 = k + 1 + 1 + 1 by ring, h2]
      rw [show k + 2 + 1 = k + 3 by ring, hsPos, i1, i0, hc, hd]
      ring

/-- For `p ≥ 0`: `A_{K_{-p}}(l, m) = (m² + l)^{2p} (m²)^p h_{-p}(m, x)` as soon as
`x (m² + l) = l m² + 1`. -/
theorem hsNeg_eq (l x : R) (m : Rˣ) (hx : x * (m ^ 2 + l) = l * m ^ 2 + 1) (n : ℕ) :
    hsNeg l (m : R) n
      = (m ^ 2 + l) ^ (2 * n) * ((m : R) ^ 2) ^ n
          * rileyH (-(n : ℤ)) ((m : R) ^ 2 + (↑m⁻¹ : R) ^ 2) x := by
  have hm : (m : R) ^ 2 * (↑m⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, m.mul_inv, one_pow]
  set M : R := (m : R) ^ 2 with hM
  set N : R := (↑m⁻¹ : R) ^ 2 with hN
  have e2 : hsC l (m : R) = -l + l ^ 2 + 2 * l * M + M ^ 2 + 2 * l * M ^ 2 + l ^ 2 * M ^ 2
        + 2 * l * M ^ 3 + M ^ 4 - l * M ^ 4 := by rw [hM]; unfold hsC; ring
  have hc : hsC l (m : R) = (M + l) ^ 2 * M * saddleT (M + N) x := by
    rw [e2]; unfold saddleT
    linear_combination (-(M + l) ^ 2 * (1 - x)) * hm
      - ((M + l) * (-(M ^ 2) - 1) + M * (x * (M + l) + (l * M + 1))) * hx
  have hd : hsD l (m : R) = M ^ 2 * (M + l) ^ 4 := by rw [hM]; unfold hsD; ring
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n with
    | 0 => simp [hsNeg]
    | 1 =>
      have e : hsNeg l (m : R) 1 = -l + l * M + M ^ 2 + 2 * l * M ^ 2 + l ^ 2 * M ^ 2 + l * M ^ 3
          - l * M ^ 4 := by rw [hM]; simp only [hsNeg]; ring
      rw [e]
      rw [e2] at hc
      simp only [Nat.cast_one, rileyH_neg_one, mul_one, pow_one]
      linear_combination hc + (M + l) ^ 2 * hm - (M + l) * M * hx
    | k + 2 =>
      have i1 := ih (k + 1) (by omega)
      have i0 := ih k (by omega)
      have h2 := rileyH_add_one (-(k : ℤ) - 1) (M + N) x
      rw [sub_add_cancel] at h2
      push_cast at i1 ⊢
      rw [show -((k : ℤ) + 2) = -k - 1 - 1 by ring]
      rw [show -((k : ℤ) + 1) = -k - 1 by ring] at i1
      rw [hsNeg, i1, i0, hc, hd]
      linear_combination (-(M + l) ^ (2 * (k + 2)) * M ^ (k + 2)) * h2

/-- **Theorem 2.2 of Takata.** Let `R` be a commutative ring, `p` an integer, and let `m`, `x`,
`y` and the three denominators `1 - x / m²`, `1 - x y`, `1 - x / y` be units of `R`. If
`f₀(1, m², x, y) = l`, `f₁(1, m², x, y) = 1` and `f₂(1, m², x, y) = 1`, that is

* `x (1 - 1 / (x m²)) / (1 - x / m²) = l`,
* `- x m² (1 - 1 / (x m²)) (1 - x / m²) (1 - x) / ((1 - x y) (1 - x / y)) = 1`,
* `- y^{2p+1} (1 - x / y) / (1 - x y) = 1`,

then `x (m² + l) = l m² + 1` and `(y + 1) (1 - x) y^p h_p(m, x) = 0`, where `h_p` is a polynomial
with integer coefficients in `m² + m⁻²` and `x`. With `x = (l m² + 1) / (m² + l)` the A-polynomial
of the twist knot is `(m² + l)^{2p-1} (m²)^p h_p(m, x)` for `p > 0` and
`(m² + l)^{2|p|} (m²)^{|p|} h_p(m, x)` for `p ≤ 0`.

As in the source, the A-polynomial is the one of the recursion of Hoste and Shanahan
(`hosteShanahan`). That it is the polynomial of the eigenvalues of the longitude and the meridian
is proved in `BraidKnotOctonion/TwistKnot/Representation.lean`.

-- Cited result: arxiv-math-0401068v1#theorem:2.2
-/
theorem takata_theorem_2_2 (p : ℤ) (l : R) (m x y D₀ D₁ D₂ : Rˣ)
    (hD₀ : (D₀ : R) = 1 - x * (↑m⁻¹ : R) ^ 2) (hD₁ : (D₁ : R) = 1 - x * y)
    (hD₂ : (D₂ : R) = 1 - x * (↑y⁻¹ : R))
    (f₀ : (x : R) * (1 - ↑x⁻¹ * (↑m⁻¹ : R) ^ 2) * ↑D₀⁻¹ = l)
    (f₁ : -((x : R) * m ^ 2 * (1 - ↑x⁻¹ * (↑m⁻¹ : R) ^ 2) * (1 - x * (↑m⁻¹ : R) ^ 2) * (1 - x))
        * (↑D₁⁻¹ * ↑D₂⁻¹) = 1)
    (f₂ : -(((y ^ (2 * p + 1) : Rˣ) : R) * (1 - x * (↑y⁻¹ : R))) * ↑D₁⁻¹ = 1) :
    (x : R) * (m ^ 2 + l) = l * m ^ 2 + 1 ∧
    ((y : R) + 1) * (1 - x) * ((y ^ p : Rˣ) : R)
        * rileyH p ((m : R) ^ 2 + (↑m⁻¹ : R) ^ 2) x = 0 ∧
    (0 < p → hosteShanahan l (m : R) p
      = (m ^ 2 + l) ^ (2 * p.natAbs - 1) * ((m : R) ^ 2) ^ p.natAbs
          * rileyH p ((m : R) ^ 2 + (↑m⁻¹ : R) ^ 2) x) ∧
    (p ≤ 0 → hosteShanahan l (m : R) p
      = (m ^ 2 + l) ^ (2 * p.natAbs) * ((m : R) ^ 2) ^ p.natAbs
          * rileyH p ((m : R) ^ 2 + (↑m⁻¹ : R) ^ 2) x) := by
  have hm : (m : R) ^ 2 * (↑m⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, m.mul_inv, one_pow]
  have hxi : (x : R) * ↑x⁻¹ = 1 := x.mul_inv
  have hyi : (y : R) * ↑y⁻¹ = 1 := y.mul_inv
  have g₀ : (x : R) * (1 - ↑x⁻¹ * (↑m⁻¹ : R) ^ 2) = l * (1 - x * (↑m⁻¹ : R) ^ 2) := by
    rw [← hD₀, ← f₀, mul_assoc, Units.inv_mul, mul_one]
  have g₁ : -((x : R) * m ^ 2 * (1 - ↑x⁻¹ * (↑m⁻¹ : R) ^ 2) * (1 - x * (↑m⁻¹ : R) ^ 2) * (1 - x))
      = (1 - x * y) * (1 - x * (↑y⁻¹ : R)) := by
    have h := congrArg (· * ((D₁ : R) * D₂)) f₁
    simp only [one_mul] at h
    rw [← hD₁, ← hD₂, ← h]
    linear_combination ((x : R) * m ^ 2 * (1 - ↑x⁻¹ * (↑m⁻¹ : R) ^ 2)
      * (1 - x * (↑m⁻¹ : R) ^ 2) * (1 - x)) * (D₂.mul_inv * D₁ * ↑D₁⁻¹ + D₁.mul_inv)
  have g₂ : -(((y ^ (2 * p + 1) : Rˣ) : R) * (1 - x * (↑y⁻¹ : R))) = 1 - x * y := by
    have h := congrArg (· * (D₁ : R)) f₂
    simp only [one_mul, mul_assoc, Units.inv_mul, mul_one] at h
    rw [← hD₁, ← h]
  have hx : (x : R) * (m ^ 2 + l) = l * m ^ 2 + 1 := by
    linear_combination (m : R) ^ 2 * g₀ + (m : R) ^ 2 * (↑m⁻¹ : R) ^ 2 * hxi + (1 - l * x) * hm
  set M : R := (m : R) ^ 2 with hM
  set N : R := (↑m⁻¹ : R) ^ 2 with hN
  have hT : (y : R) + ↑y⁻¹ = saddleT (M + N) (x : R) := by
    have h : (x : R) * ((y : R) + ↑y⁻¹) = x * saddleT (M + N) (x : R) := by
      unfold saddleT
      linear_combination g₁ + (x : R) ^ 2 * hyi
        - (M * N * (1 - x * N) * (1 - x)) * hxi
        - ((1 - x) * (x ^ 2 + 1 - x * N)) * hm
    exact (Units.mul_right_inj x).1 h
  refine ⟨hx, ?_, ?_, ?_⟩
  · have z1 := zpow_add_zpow_neg y p
    have z2 := zpow_add_zpow_neg y (p - 1)
    rw [hT] at z1 z2
    rw [sub_add_cancel] at z2
    have hs := chebS_add_one (p - 1) (saddleT (M + N) (x : R))
    rw [sub_add_cancel] at hs
    have a1 : (y ^ (2 * p + 1) : Rˣ) = y ^ p * y ^ (p + 1) := by rw [← zpow_add]; ring_nf
    have a2 : (y ^ p * y ^ (-p) : Rˣ) = 1 := by rw [← zpow_add]; simp
    have a3 : (y ^ (p + 1) : Rˣ) = y ^ p * y := zpow_add_one y p
    have a4 : (y ^ (-(p - 1)) : Rˣ) = y ^ (-p) * y := by
      rw [show -(p - 1) = -p + 1 by ring, zpow_add_one]
    have a2' : ((y ^ p : Rˣ) : R) * ((y ^ (-p) : Rˣ) : R) = 1 := by
      rw [← Units.val_mul, a2, Units.val_one]
    rw [a1] at g₂
    rw [a3] at z1 g₂
    rw [a4] at z2
    push_cast at g₂ z1 z2
    unfold rileyH
    unfold saddleT at *
    set P : R := ((y ^ p : Rˣ) : R)
    linear_combination (-P) * z1 + x * P * z2 + (1 - x * y) * a2' - g₂
      + x * P ^ 2 * hyi - x * (y + 1) * P * hs
  · intro hp
    obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = n + 1 := ⟨(p - 1).toNat, by omega⟩
    have := hsPos_eq l (x : R) m hx n
    have e : ((n : ℤ) + 1).natAbs = n + 1 := by omega
    rw [e, show 2 * (n + 1) - 1 = 2 * n + 1 by omega]
    exact this
  · intro hp
    obtain ⟨n, rfl⟩ : ∃ n : ℕ, p = -(n : ℤ) := ⟨(-p).toNat, by omega⟩
    have := hsNeg_eq l (x : R) m hx n
    have e : (-(n : ℤ)).natAbs = n := by omega
    rw [e, ← this]
    cases n with
    | zero => simp [hosteShanahan, hsPos, hsNeg]
    | succ k => rfl

end QOU.BraidKnot.TwistKnot
