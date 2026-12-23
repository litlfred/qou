import BraidKnotOctonion.AJFiveTwoAnnihilation

/-!
# QOU.BraidKnot.AJSixOne — the `6₁` coloured Jones recursion, for every invertible `q`

Bean `qou-s8gi`. The companion of `AJFiveTwoAnnihilation`, for the twist knot `K₋₂ = 6₁`.

## The tower

Masbaum's cyclotomic expansion of the twist knot `K_p` ([masbaum2003], Thm 3.2) is
`J_N(K_p) = ∑_n q^n f_n(q) (q^{1+N};q)_n (q^{1−N};q)_n`. For `p = −2` the coefficient is the
one of `5₂` at `q⁻¹`, up to a unit:

    f_n(q) = (−1)^n q^{−n(n+3)/2} u_n(q⁻¹),     u_n(q) = ∑_{k ≤ n} q^{k²+k} [n,k]_q

(checked as an identity of rational functions for `n ≤ 5` in
`computations/probes/six_one_recursion/`). Here the tower is **defined** by the right-hand
side: `sixOneH p n = q^n f_n(q) = (−1)^n p^{C(n+1,2)} u_n(p)` with `p = q⁻¹`, and
`coloredJones61 q p N = ∑_{n<N} sixOneH p n · (q^{1+N};q)_n (q^{1−N};q)_n`.

## Results

* `sixOneH_rec` — the order-2 recursion of the inner sum, from `masbaumU_rec` at `q⁻¹`.
* `sixOneCoeff`, `sixOneRhs` — an explicit order-4 inhomogeneous recursion with integer
  coefficients, of degree at most `15` in `m = q^N`.
* `coloredJones61_recursion` — the tower satisfies it for every colour `N`, over **every
  commutative ring** and every invertible `q`, roots of unity included. The proof is a telescope
  `∑ₙ (G(n+1) − G(n))`: `certW_step` is the certificate step, `key_identity` the polynomial
  identity that matches it with the colour sum.
* `sixOne_specializes` — at `q = 1`, `m = M²` the homogeneous part is
  `−(M − 1)⁴(M + 1)⁴(M² + 1)³` times the polynomial `aPolySixOne`. The probe recomputes the
  A-polynomial of `6₁` from the `SL₂(ℂ)` representations of the knot group and gets the same
  polynomial.
* `sixOneCoeff_four_ne_zero` — over an infinite domain the leading coefficient is not
  identically zero, so the recursion has order exactly `4` as an operator.

## What this does *not* do

It does not prove that no recursion of smaller order exists. That the tower is the coloured Jones
polynomial of the diagram of `6₁` is `eval_cj_sixOne` in `QOU/MassTheory/TwistKnotColouredJonesExamples`.

## Base ring (§7c)

`{R : Type*} [CommRing R]` with `p` a given inverse of `q` (`q * p = 1`); no field, no division.

-- Ref: [masbaum2003] Masbaum, Skein-theoretical derivation of some formulas of Habiro, Algebr. Geom. Topol. 3 (2003) 537-556.
-- Ref: [garoufalidis-sun2010] Garoufalidis, Sun, The non-commutative A-polynomial of twist knots, J. Knot Theory Ramifications 19 (2010) 1571-1595.
-/

namespace QOU.BraidKnot.AJSixOne

open Finset
open QOU.BraidKnot.AJFiveTwo

variable {R : Type*} [CommRing R]

/-! ## The tower -/

/-- `h_n = (−1)^n p^{C(n+1,2)} u_n(p)`, the `6₁` cyclotomic coefficient (`p = q⁻¹`). -/
def sixOneH (p : R) (n : ℕ) : R :=
  (-1) ^ n * p ^ ((n + 1).choose 2) * masbaumU p n

/-- The recursion for `h`. -/
theorem sixOneH_rec (p : R) (n : ℕ) :
    sixOneH p (n + 2)
      = -((1 + p - p ^ (n + 2) + p ^ (2 * n + 4)) * p ^ (n + 2)) * sixOneH p (n + 1)
        - p * (1 - p ^ (n + 1)) * p ^ (2 * n + 3) * sixOneH p n := by
  have h1 : (n + 1 + 1).choose 2 = (n + 1).choose 2 + (n + 1) := by
    rw [Nat.choose_succ_succ' (n + 1) 1, Nat.choose_one_right, add_comm]
  have h2 : (n + 2 + 1).choose 2 = (n + 1).choose 2 + (2 * n + 3) := by
    rw [Nat.choose_succ_succ' (n + 2) 1, Nat.choose_one_right, show n + 2 = n + 1 + 1 from rfl, h1]
    ring
  unfold sixOneH
  rw [masbaumU_rec, h1, h2]
  ring

theorem sixOneH_zero (p : R) : sixOneH p 0 = 1 := by
  simp [sixOneH, masbaumU, twistS]

theorem sixOneH_one (p : R) : sixOneH p 1 = -(p * (1 + p ^ 2)) := by
  simp [sixOneH, masbaumU, twistS, Finset.sum_range_succ,
    QOU.QBeta.HabiroTailStar.gaussBinom_self]

/-- The colour product `(xq;q)_n (yq;q)_n`; used with `y = x⁻¹`. -/
def colourR (q x y : R) (n : ℕ) : R :=
  ∏ j ∈ range n, ((1 - x * q ^ (j + 1)) * (1 - y * q ^ (j + 1)))

theorem colourR_succ (q x y : R) (n : ℕ) :
    colourR q x y (n + 1) = colourR q x y n * ((1 - x * q ^ (n + 1)) * (1 - y * q ^ (n + 1))) := by
  unfold colourR; rw [Finset.prod_range_succ]

/-- `colourR q (q^M) (q^{−M}) n = 0` once `n ≥ M ≥ 1`. -/
theorem colourR_pow_eq_zero {q p : R} (hq : q * p = 1) {M n : ℕ} (hM : 1 ≤ M) (hn : M ≤ n) :
    colourR q (q ^ M) (p ^ M) n = 0 := by
  unfold colourR
  refine Finset.prod_eq_zero (i := M - 1) (Finset.mem_range.mpr (by omega)) ?_
  have h1 : M - 1 + 1 = M := by omega
  rw [h1, ← mul_pow p q, mul_comm p q, hq, one_pow, sub_self, mul_zero]

/-- **The coloured Jones tower of `6₁`** (Masbaum's cyclotomic form, `J_1 = 1`), `p = q⁻¹`. -/
def coloredJones61 (q p : R) (N : ℕ) : R :=
  ∑ n ∈ range N, sixOneH p n * colourR q (q ^ N) (p ^ N) n

/-! ## The recursion -/

/-- The irreducible factor of the `1`-th coefficient. -/
def sixOneG1 (q m : R) : R :=
  q ^ 9 * m ^ 6 - q ^ 8 * m ^ 5 - q ^ 8 * m ^ 4 + q ^ 7 * m ^ 4 + q ^ 7 * m ^ 3 + q ^ 6 * m ^
    4 - q ^ 6 * m ^ 3 - q ^ 6 * m ^ 2 - q ^ 5 * m ^ 3 - q ^ 5 * m ^ 2 - q ^ 4 * m ^ 4 + q ^ 3 *
    m ^ 3 + q ^ 3 * m ^ 2 - q ^ 3 * m - q ^ 2 * m ^ 2 - 2 * q ^ 2 * m - q * m ^ 2 + q + 1

/-- The irreducible factor of the `2`-th coefficient. -/
def sixOneG2 (q m : R) : R :=
  q ^ 16 * m ^ 8 - q ^ 15 * m ^ 7 - 2 * q ^ 14 * m ^ 7 - q ^ 14 * m ^ 6 + q ^ 13 * m ^ 6 + q ^
    13 * m ^ 5 + q ^ 12 * m ^ 6 + 2 * q ^ 12 * m ^ 5 - q ^ 11 * m ^ 6 - q ^ 11 * m ^ 5 - q ^ 10
    * m ^ 6 - 2 * q ^ 10 * m ^ 5 + q ^ 9 * m ^ 5 + 3 * q ^ 9 * m ^ 4 + q ^ 9 * m ^ 3 + 2 * q ^ 8
    * m ^ 5 + 3 * q ^ 8 * m ^ 4 + 2 * q ^ 8 * m ^ 3 - q ^ 7 * m ^ 3 - q ^ 6 * m ^ 4 - 2 * q ^ 6
    * m ^ 3 - q ^ 6 * m ^ 2 + q ^ 5 * m ^ 4 + q ^ 5 * m ^ 3 + q ^ 5 * m ^ 2 + 2 * q ^ 4 * m ^ 3
    + q ^ 4 * m ^ 2 - q ^ 3 * m ^ 2 - q ^ 3 * m - q ^ 2 * m ^ 2 - 2 * q ^ 2 * m + 1

/-- The irreducible factor of the `3`-th coefficient. -/
def sixOneG3 (q m : R) : R :=
  q ^ 16 * m ^ 6 + q ^ 15 * m ^ 6 - q ^ 14 * m ^ 5 - 2 * q ^ 13 * m ^ 5 - q ^ 13 * m ^ 4 - q ^
    12 * m ^ 4 + q ^ 10 * m ^ 4 + q ^ 10 * m ^ 3 - q ^ 9 * m ^ 4 - q ^ 9 * m ^ 3 - q ^ 8 * m ^ 4
    - q ^ 8 * m ^ 3 - q ^ 7 * m ^ 2 + q ^ 6 * m ^ 3 + q ^ 6 * m ^ 2 + q ^ 5 * m ^ 2 - q ^ 3 * m
    ^ 2 - q ^ 3 * m + 1

/-- Coefficients of the `6₁` recursion (`j, q, m = q^N`). -/
def sixOneCoeff : ℕ → R → R → R
  | 0, q, m => -q ^ 8 * m ^ 4 * (m - 1) * (q ^ 3 * m - 1) * (q ^ 3 * m + 1) * (q ^ 5 * m ^ 2 - 1) * (q ^
      7 * m ^ 2 - 1)
  | 1, q, m => q ^ 5 * m ^ 2 * (q * m - 1) ^ 2 * (q * m + 1) * (q ^ 3 * m - 1) * (q ^ 3 * m + 1) * (q ^ 7
      * m ^ 2 - 1)
      * sixOneG1 q m
  | 2, q, m => -q * (q * m ^ 2 - 1) * (q ^ 2 * m - 1) ^ 2 * (q ^ 2 * m + 1) * (q ^ 7 * m ^ 2 - 1)
      * sixOneG2 q m
  | 3, q, m => (q * m - 1) * (q * m + 1) * (q * m ^ 2 - 1) * (q ^ 3 * m - 1) ^ 2 * (q ^ 3 * m + 1)
      * sixOneG3 q m
  | 4, q, m => -q ^ 12 * m ^ 4 * (q * m - 1) * (q * m + 1) * (q * m ^ 2 - 1) * (q ^ 3 * m ^ 2 - 1) * (q ^
      4 * m - 1)
  | _ + 5, _, _ => 0

/-- The factor of the inhomogeneous part and of the certificate. -/
def certF (q x : R) : R :=
  (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 2 * x + 1) * (q ^ 3 * x + 1)
    * (q ^ 3 * x ^ 2 - 1) * (q ^ 5 * x ^ 2 - 1) * (q ^ 7 * x ^ 2 - 1)

/-- Inhomogeneous part of the `6₁` recursion. -/
def sixOneRhs (q m : R) : R := -(q ^ 6 * m ^ 2 * certF q m)

/-- Over an infinite domain the leading coefficient is not identically zero in `m`. (Over a small
finite field it can vanish at every `m`, though the recursion below still holds.) -/
theorem sixOneCoeff_four_ne_zero [IsDomain R] [Infinite R] {q p : R} (hq : q * p = 1) :
    ∃ m : R, sixOneCoeff 4 q m ≠ 0 := by
  by_contra h
  simp only [not_exists, not_not] at h
  have hq0 : q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  open Polynomial in
  have hp : (-C (q ^ 12) * X ^ 4 * (C q * X - 1) * (C q * X + 1) * (C q * X ^ 2 - 1)
      * (C (q ^ 3) * X ^ 2 - 1) * (C (q ^ 4) * X - 1) : R[X]) = 0 := by
    refine Polynomial.funext fun m => ?_
    have hm := h m
    simp only [sixOneCoeff] at hm
    simp only [eval_mul, eval_neg, eval_sub, eval_add, eval_pow, eval_C, eval_X, eval_one,
      eval_zero]
    linear_combination hm
  have key : ∀ P : Polynomial R, P.eval 0 ≠ 0 → P ≠ 0 := fun P h0 hP => h0 (by simp [hP])
  refine absurd hp (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero
    (mul_ne_zero ?_ (pow_ne_zero _ Polynomial.X_ne_zero)) ?_) ?_) ?_) ?_) ?_)
  · simpa using hq0
  all_goals exact key _ (by simp)

/-- The A-polynomial of `6₁` (that it is one is checked in the probe, not proved here). -/
def aPolySixOne (L M : R) : R :=
  L ^ 4*M ^ 8 - 2*L ^ 3*M ^ 12 + 3*L ^ 3*M ^ 10 + 3*L ^ 3*M ^ 8 + L ^ 3*M ^ 2 - L ^ 3 + L ^
    2*M ^ 16 - 3*L ^ 2*M ^ 14 - L ^ 2*M ^ 12 + 3*L ^ 2*M ^ 10 + 6*L ^ 2*M ^ 8 + 3*L ^ 2*M ^ 6 -
    L ^ 2*M ^ 4 - 3*L ^ 2*M ^ 2 + L ^ 2 - L*M ^ 16 + L*M ^ 14 + 3*L*M ^ 8 + 3*L*M ^ 6 - 2*L*M ^
    4 + M ^ 8

/-- **AJ at `q = 1`**: the homogeneous part specialises to `aPolySixOne`
times `−(M − 1)⁴(M + 1)⁴(M² + 1)³`. -/
theorem sixOne_specializes (L M : R) :
    sixOneCoeff 4 1 (M ^ 2) * L ^ 4 + sixOneCoeff 3 1 (M ^ 2) * L ^ 3
      + sixOneCoeff 2 1 (M ^ 2) * L ^ 2 + sixOneCoeff 1 1 (M ^ 2) * L + sixOneCoeff 0 1 (M ^ 2)
      = -((M - 1) ^ 4 * (M + 1) ^ 4 * (M ^ 2 + 1) ^ 3) * aPolySixOne L M := by
  simp only [sixOneCoeff, sixOneG1, sixOneG2, sixOneG3, aPolySixOne]
  ring

/-! ## The certificate -/

/-- The part of the certificate multiplying `hₙ`. `X` stands for `q^n`, `X'` for its inverse. -/
def certA (q x X X' : R) : R :=
  q ^ 3 * x * X' - (q ^ 4 * x ^ 2 + q ^ 4 * x + 1)
    + q * X * (q ^ 4 * x ^ 2 + q ^ 4 * x + q ^ 3 * x + x + 1)
    - q * (q + 1) * X ^ 2 * (q ^ 4 * x ^ 2 - q ^ 2 * x + q * x + 1)
    + q ^ 2 * (q + 1) * x * X ^ 3

/-- The coefficient of `hₙ` in the telescoped certificate (`X = q^n`), times `q³x`. The
coefficient of `h_{n+1}` is zero. -/
def certB (q x X : R) : R :=
  -X ^ 4 * q ^ 5 * x ^ 2 + X ^ 3 * q ^ 8 * x ^ 3 + X ^ 3 * q ^ 7 * x ^ 3 - X ^ 3 * q ^ 6 * x ^
    2 - X ^ 3 * q ^ 5 * x ^ 2 + X ^ 3 * q ^ 4 * x ^ 2 + X ^ 3 * q ^ 4 * x + X ^ 3 * q ^ 3 * x -
    X ^ 2 * q ^ 10 * x ^ 4 + X ^ 2 * q ^ 9 * x ^ 3 + X ^ 2 * q ^ 8 * x ^ 3 - X ^ 2 * q ^ 7 * x ^
    3 - 2 * X ^ 2 * q ^ 7 * x ^ 2 - X ^ 2 * q ^ 6 * x ^ 3 - 2 * X ^ 2 * q ^ 6 * x ^ 2 + X ^ 2 *
    q ^ 5 * x + X ^ 2 * q ^ 4 * x - X ^ 2 * q ^ 3 * x - X ^ 2 * q ^ 2 * x - X ^ 2 * q ^ 2 + X *
    q ^ 9 * x ^ 4 + X * q ^ 9 * x ^ 3 - X * q ^ 8 * x ^ 2 - X * q ^ 7 * x ^ 2 + X * q ^ 6 * x ^
    2 + 2 * X * q ^ 5 * x ^ 2 + X * q ^ 5 * x + X * q - q ^ 8 * x ^ 3 - q ^ 4 * x

/-- **One step of the certificate**, for every `n`: `X = q^n`, `s = q^{−n−1}`, and `h2` is
`q³ q^{2n+2} h_{n+2}`. -/
theorem certW_step {q x X s : R} (hs : q * X * s = 1) (h0 h1 h2 : R)
    (h : h2 = -(q ^ 2 * (q * X) + q * (q * X) - q + s) * h1 - q * (1 - s) * h0) :
    (q ^ 3 * x - X) * (1 - x * (q * X)) * (certA q x (q * X) s * h1
        + (q * x * (q * X) - 1) * (q * X - q ^ 3 * x) * h2)
      - q ^ 3 * x * (certA q x X (q * s) * h0
        + q ^ 3 * X ^ 2 * (q * x * X - 1) * (X - q ^ 3 * x) * h1) = certB q x X * h0 := by
  subst h
  simp only [certA, certB]
  linear_combination (X ^ 3 * q ^ 4 * x ^ 2 - X ^ 2 * q ^ 7 * x ^ 3 - X ^ 2 * q ^ 6 * x ^ 3 - X ^ 2 * q ^ 3 * x -
    X ^ 2 * q ^ 2 * x + X * q ^ 9 * x ^ 4 + X * q ^ 6 * x ^ 2 + 2 * X * q ^ 5 * x ^ 2 + X * q ^
    4 * x ^ 2 + X * q - q ^ 8 * x ^ 3 - q ^ 7 * x ^ 3 - q ^ 4 * x - q ^ 3 * x) * h0 * hs
    + (-X ^ 3 * q ^ 3 * x ^ 2 + X ^ 2 * q ^ 6 * x ^ 3 + X ^ 2 * q ^ 5 * x ^ 3 + X ^ 2 * q ^ 2 * x +
    X ^ 2 * q * x - X * q ^ 8 * x ^ 4 - X * q ^ 5 * x ^ 2 - 2 * X * q ^ 4 * x ^ 2 - X + q ^ 7 *
    x ^ 3 + q ^ 3 * x) * h1 * hs

/-- The product part `R_n = ∏_{j<n} (1 − y q^{j−3})(1 − x q^{j+1})`. -/
def certR (q p x y : R) (n : ℕ) : R :=
  ∏ j ∈ range n, ((1 - y * q ^ j * p ^ 3) * (1 - x * q ^ (j + 1)))

theorem certR_succ (q p x y : R) (n : ℕ) : certR q p x y (n + 1)
    = certR q p x y n * ((1 - y * q ^ n * p ^ 3) * (1 - x * q ^ (n + 1))) := by
  unfold certR; rw [Finset.prod_range_succ]

/-- The telescoping certificate `G(n)`. -/
def certG (q p x y : R) (n : ℕ) : R :=
  q ^ 2 * certF q x * x * certR q p x y n
    * (certA q x (q ^ n) (p ^ n) * sixOneH p n
      + q ^ 3 * (q ^ n) ^ 2 * (q * x * q ^ n - 1) * (q ^ n - q ^ 3 * x) * sixOneH p (n + 1))

/-- `G` vanishes at the top of the tower: `R_{N+4}(q^N)` contains `1 − q^{−N} q^{N}`. -/
theorem certG_top {q p : R} (hq : q * p = 1) (N : ℕ) :
    certG q p (q ^ N) (p ^ N) (N + 4) = 0 := by
  have hR : certR q p (q ^ N) (p ^ N) (N + 4) = 0 := by
    unfold certR
    refine Finset.prod_eq_zero (i := N + 3) (Finset.mem_range.mpr (by omega)) ?_
    have : p ^ N * q ^ (N + 3) * p ^ 3 = 1 := by
      rw [show p ^ N * q ^ (N + 3) * p ^ 3 = (q * p) ^ (N + 3) by ring, hq, one_pow]
    rw [this, sub_self, zero_mul]
  simp [certG, hR]

/-- `G(0) = −rhs`. -/
theorem certG_zero {q p : R} (hq : q * p = 1) (x y : R) : certG q p x y 0 = -sixOneRhs q x := by
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [certG, certR, Finset.range_zero, Finset.prod_empty, pow_zero, zero_add,
    sixOneH_zero, sixOneH_one, certA, sixOneRhs]
  generalize certF q x = F
  linear_combination (-(q ^ 2 * F * x * (q * x - 1) * (1 - q ^ 3 * x))) * (q ^ 2 * hq + e3)

/-- The five colour shifts weighted by the recursion. -/
def colourSum (q p x y : R) (n : ℕ) : R :=
  sixOneCoeff 0 q x * colourR q x y n + sixOneCoeff 1 q x * colourR q (q * x) (p * y) n
    + sixOneCoeff 2 q x * colourR q (q ^ 2 * x) (p ^ 2 * y) n
    + sixOneCoeff 3 q x * colourR q (q ^ 3 * x) (p ^ 3 * y) n
    + sixOneCoeff 4 q x * colourR q (q ^ 4 * x) (p ^ 4 * y) n

/-- The coefficient of `hₙ` in `G(n+1) − G(n)`. -/
def certRhs (q p x y : R) (n : ℕ) : R :=
  q ^ 2 * certF q x * (certR q p x y n * p ^ 3) * certB q x (q ^ n)

/-- `G(n+1) − G(n)` is a multiple of `hₙ` alone. -/
theorem certG_step {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (n : ℕ) :
    certG q p x y (n + 1) - certG q p x y n = sixOneH p n * certRhs q p x y n := by
  have hn : q ^ n * p ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  have hs : q * q ^ n * p ^ (n + 1) = 1 := by
    rw [← pow_succ', ← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have h2 : q ^ 3 * (q * q ^ n) ^ 2 * sixOneH p (n + 1 + 1)
      = -(q ^ 2 * (q * q ^ n) + q * (q * q ^ n) - q + p ^ (n + 1)) * sixOneH p (n + 1)
        - q * (1 - p ^ (n + 1)) * sixOneH p n := by
    have hZ : (q * q ^ n) ^ 2 * p ^ (2 * n + 2) = 1 := by
      rw [show (q * q ^ n) ^ 2 * p ^ (2 * n + 2) = (q * q ^ n * p ^ (n + 1)) ^ 2 by ring, hs,
        one_pow]
    have k1 : q ^ 3 * (q * q ^ n) ^ 2 * p ^ (n + 2) = q ^ 2 * (q * q ^ n) := by
      rw [show q ^ 3 * (q * q ^ n) ^ 2 * p ^ (n + 2)
        = q ^ 2 * (q * q ^ n) * (q * p) * (q * q ^ n * p ^ (n + 1)) by ring, hq, hs]; ring
    have k2 : q ^ 2 * p = q := by rw [show q ^ 2 * p = q * (q * p) by ring, hq, mul_one]
    have k3 : q ^ 2 * (q * q ^ n) * p ^ (n + 2) = q := by
      rw [show q ^ 2 * (q * q ^ n) * p ^ (n + 2)
        = q * (q * p) * (q * q ^ n * p ^ (n + 1)) by ring, hq, hs]; ring
    have k4 : q ^ 2 * (q * q ^ n) * p ^ (2 * n + 4) = p ^ (n + 1) := by
      rw [show q ^ 2 * (q * q ^ n) * p ^ (2 * n + 4)
        = (q * p) ^ 2 * (q * q ^ n * p ^ (n + 1)) * p ^ (n + 1) by ring, hq, hs]; ring
    have k5 : q ^ 3 * (q * q ^ n) ^ 2 * (p * p ^ (2 * n + 3)) = q := by
      rw [show q ^ 3 * (q * q ^ n) ^ 2 * (p * p ^ (2 * n + 3))
        = q * (q * p) ^ 2 * ((q * q ^ n) ^ 2 * p ^ (2 * n + 2)) by ring, hq, hZ]; ring
    rw [show n + 1 + 1 = n + 2 from rfl, sixOneH_rec]
    linear_combination (-(1 + p - p ^ (n + 2) + p ^ (2 * n + 4)) * sixOneH p (n + 1)) * k1
      - (q * q ^ n) * sixOneH p (n + 1) * k2 + sixOneH p (n + 1) * k3
      - sixOneH p (n + 1) * k4 - (1 - p ^ (n + 1)) * sixOneH p n * k5
  have hW := certW_step (x := x) hs (sixOneH p n) (sixOneH p (n + 1)) _ h2
  have hn' : p ^ n = q * p ^ (n + 1) := by
    rw [show q * p ^ (n + 1) = (q * p) * p ^ n by ring, hq, one_mul]
  have hr : (1 - y * q ^ n * p ^ 3) * x = (q ^ 3 * x - q ^ n) * p ^ 3 := by
    linear_combination (-(q ^ n * p ^ 3)) * hx - x * e3
  unfold certG certRhs
  rw [certR_succ, hn', pow_succ' q n]
  generalize certF q x = F at *
  generalize certR q p x y n = C at *
  generalize certA q x (q * q ^ n) (p ^ (n + 1)) = a1 at *
  generalize certA q x (q ^ n) (q * p ^ (n + 1)) = a0 at *
  linear_combination (q ^ 2 * F * C * p ^ 3) * hW
    + (q ^ 2 * F * C * (1 - x * (q * q ^ n)) * (a1 * sixOneH p (n + 1)
      + q ^ 3 * (q * q ^ n) ^ 2 * (q * x * (q * q ^ n) - 1) * (q * q ^ n - q ^ 3 * x)
        * sixOneH p (n + 1 + 1))) * hr
    + (q ^ 2 * F * C * x * (a0 * sixOneH p n + q ^ 3 * (q ^ n) ^ 2 * (q * x * q ^ n - 1)
      * (q ^ n - q ^ 3 * x) * sixOneH p (n + 1))) * e3

/-! ## The colour sum -/

/-- The core products shared by all five colour shifts at `n = m + 4`. -/
def coreP (q x : R) (m : ℕ) : R := ∏ j ∈ range m, (1 - x * q ^ (j + 5))
/-- See `coreP`. -/
def coreM (q y : R) (m : ℕ) : R := ∏ j ∈ range m, (1 - y * q ^ (j + 1))

theorem coreP_succ (q x : R) (m : ℕ) :
    coreP q x (m + 1) = coreP q x m * (1 - x * q ^ (m + 5)) := by
  unfold coreP; rw [Finset.prod_range_succ]
theorem coreM_succ (q y : R) (m : ℕ) :
    coreM q y (m + 1) = coreM q y m * (1 - y * q ^ (m + 1)) := by
  unfold coreM; rw [Finset.prod_range_succ]

set_option maxHeartbeats 16000000 in
/-- **The polynomial identity behind the recursion.** The left side is the five weighted colour
shifts at `n = m + 4`, the right side the telescoped certificate, divided by their common
factors; `t = q^m`. -/
theorem key_identity (q x t : R) :
    q ^ 3 * ((-q ^ 14 * x ^ 4 * (-q * t + x) * (-q ^ 2 * t + x) * (-q ^ 3 * t + x) * (q ^ 3 * x - 1) *
      (q ^ 3 * x + 1) * (-q ^ 4 * t + x) * (q ^ 5 * x ^ 2 - 1) * (q ^ 7 * x ^ 2 - 1))
      + (q ^ 11 * x ^ 2 * (-q * t + x) * (q * x - 1) * (q * x + 1) * (-q ^ 2 * t + x) * (-q ^ 3 * t
      + x) * (q ^ 3 * x - 1) * (q ^ 3 * x + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * t * x - 1) * sixOneG1 q x)
      + (-q ^ 6 * (-q * t + x) * (q * x ^ 2 - 1) * (-q ^ 2 * t + x) * (q ^ 2 * x - 1) * (q ^ 2 * x
      + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * t * x - 1) * (q ^ 6 * t * x - 1) * sixOneG2 q x)
      + (q ^ 3 * (-q * t + x) * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x - 1) * (q
      ^ 3 * x + 1) * (q ^ 5 * t * x - 1) * (q ^ 6 * t * x - 1) * (q ^ 7 * t * x - 1) * sixOneG3 q x)
      + (-q ^ 12 * x ^ 4 * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x ^ 2 - 1) * (q ^
      5 * t * x - 1) * (q ^ 6 * t * x - 1) * (q ^ 7 * t * x - 1) * (q ^ 8 * t * x - 1)))
      = (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * q ^ 2 * certF q x
        * certB q x (q ^ 4 * t) := by
  simp only [sixOneG1, sixOneG2, sixOneG3, certF, certB]
  ring

/-- The factor shared by all terms of the bulk identity. -/
def shared (q p x y P M : R) : R :=
  P * M * ((x - 1) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1))
    * (p ^ 6 * y ^ 4)

theorem colour_core0 (q x y : R) (m : ℕ) :
    colourR q x y (m + 4) = (1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4)
      * coreP q x m * coreM q y m * ((1 - y * q ^ (m + 1)) * (1 - y * q ^ (m + 2)) * (1 - y * q ^ (m + 3))
        * (1 - y * q ^ (m + 4))) := by
  induction m with
  | zero => simp only [colourR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero]; ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, colourR_succ, ih, coreP_succ, coreM_succ]
    ring

theorem term_core0 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (t P M : R) :
    sixOneCoeff 0 q x * ((1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4) * P * M
        * ((1 - y * (q * t)) * (1 - y * (q ^ 2 * t)) * (1 - y * (q ^ 3 * t))
          * (1 - y * (q ^ 4 * t))))
      = shared q p x y P M * (-q ^ 14 * x ^ 4 * (-q * t + x) * (-q ^ 2 * t + x) * (-q ^ 3 * t + x) * (q ^ 3 * x - 1) *
      (q ^ 3 * x + 1) * (-q ^ 4 * t + x) * (q ^ 5 * x ^ 2 - 1) * (q ^ 7 * x ^ 2 - 1)) := by
  have e6 : q ^ 6 * p ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  simp only [sixOneCoeff, shared]
  rw [show (1 - x * q) = -(q * x - 1) by ring,
    show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring,
    show (1 - x * q ^ 3) = -(q ^ 3 * x - 1) by ring,
    show (1 - x * q ^ 4) = -(q ^ 4 * x - 1) by ring,
    show (1 - y * (q * t)) = (-q * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 2 * t)) = (-q ^ 2 * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 3 * t)) = (-q ^ 3 * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 4 * t)) = (-q ^ 4 * t + x) * y by linear_combination -hx]
  generalize -q * t + x = c0
  generalize -q ^ 2 * t + x = c1
  generalize -q ^ 3 * t + x = c2
  generalize -q ^ 4 * t + x = c3
  generalize q * x - 1 = c4
  generalize q ^ 2 * x - 1 = c5
  generalize q ^ 3 * x + 1 = c6
  generalize q ^ 3 * x - 1 = c7
  generalize q ^ 4 * x - 1 = c8
  generalize q ^ 5 * x ^ 2 - 1 = c9
  generalize q ^ 7 * x ^ 2 - 1 = c10
  generalize x - 1 = c11
  linear_combination (q ^ 8 * x ^ 4 * p ^ 0 * y ^ 4 * (P * M * c11 * c4 * c5 * c7 * c8 * c7 * c6 * c0 * c1 * c2 * c3 * c9 * c10)) * e6

theorem colour_core1 {q p : R} (hq : q * p = 1) (x y : R) (m : ℕ) :
    colourR q (q * x) (p * y) (m + 4) = (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4) * (1 - y)
      * coreP q x m * coreM q y m * ((1 - x * q ^ (m + 5)) * (1 - y * q ^ (m + 1)) * (1 - y * q ^ (m + 2))
        * (1 - y * q ^ (m + 3))) := by
  have e1 : q * p = 1 := hq
  induction m with
  | zero =>
    simp only [colourR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero, zero_add,
      one_mul, mul_one, pow_one, Nat.reduceAdd]
    rw [show (1 - q * x * q) = (1 - x * q ^ 2) by ring,
      show (1 - q * x * q ^ 2) = (1 - x * q ^ 3) by ring,
      show (1 - q * x * q ^ 3) = (1 - x * q ^ 4) by ring,
      show (1 - q * x * q ^ 4) = (1 - x * q ^ 5) by ring,
      show (1 - p * y * q) = (1 - y) by
        linear_combination (-(y)) * e1,
      show (1 - p * y * q ^ 2) = (1 - y * q) by
        linear_combination (-(y * q)) * e1,
      show (1 - p * y * q ^ 3) = (1 - y * q ^ 2) by
        linear_combination (-(y * q ^ 2)) * e1,
      show (1 - p * y * q ^ 4) = (1 - y * q ^ 3) by
        linear_combination (-(y * q ^ 3)) * e1]
    generalize 1 - x * q ^ 2 = c0
    generalize 1 - x * q ^ 3 = c1
    generalize 1 - x * q ^ 4 = c2
    generalize 1 - x * q ^ 5 = c3
    generalize 1 - y = c4
    generalize 1 - y * q = c5
    generalize 1 - y * q ^ 2 = c6
    generalize 1 - y * q ^ 3 = c7
    ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, colourR_succ, ih, coreP_succ, coreM_succ]
    simp only [show m + 1 + 5 = m + 6 by ring,
      show m + 1 + 1 = m + 2 by ring,
      show m + 1 + 2 = m + 3 by ring,
      show m + 1 + 3 = m + 4 by ring]
    rw [show (1 - q * x * q ^ (m + 4 + 1)) = (1 - x * q ^ (m + 6)) by ring,
      show (1 - p * y * q ^ (m + 4 + 1)) = (1 - y * q ^ (m + 4)) by
        linear_combination (-(y * q ^ (m + 4))) * e1]
    generalize 1 - x * q ^ (m + 5) = c0
    generalize 1 - x * q ^ (m + 6) = c1
    generalize 1 - y * q ^ (m + 1) = c2
    generalize 1 - y * q ^ (m + 2) = c3
    generalize 1 - y * q ^ (m + 3) = c4
    generalize 1 - y * q ^ (m + 4) = c5
    generalize 1 - x * q ^ 2 = c6
    generalize 1 - x * q ^ 3 = c7
    generalize 1 - x * q ^ 4 = c8
    generalize 1 - y = c9
    ring

theorem term_core1 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (t P M : R) :
    sixOneCoeff 1 q x * ((1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4) * (1 - y) * P * M
        * ((1 - x * (q ^ 5 * t)) * (1 - y * (q * t)) * (1 - y * (q ^ 2 * t))
          * (1 - y * (q ^ 3 * t))))
      = shared q p x y P M * (q ^ 11 * x ^ 2 * (-q * t + x) * (q * x - 1) * (q * x + 1) * (-q ^ 2 * t + x) * (-q ^ 3 * t
      + x) * (q ^ 3 * x - 1) * (q ^ 3 * x + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * t * x - 1) * sixOneG1 q x) := by
  have e6 : q ^ 6 * p ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  have i0 : (1 - y) = (x - 1) * y := by linear_combination -hx
  simp only [sixOneCoeff, shared]
  rw [show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring,
    show (1 - x * q ^ 3) = -(q ^ 3 * x - 1) by ring,
    show (1 - x * q ^ 4) = -(q ^ 4 * x - 1) by ring,
    i0,
    show (1 - x * (q ^ 5 * t)) = -(q ^ 5 * t * x - 1) by ring,
    show (1 - y * (q * t)) = (-q * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 2 * t)) = (-q ^ 2 * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 3 * t)) = (-q ^ 3 * t + x) * y by linear_combination -hx]
  clear i0
  generalize sixOneG1 q x = g
  generalize -q * t + x = c0
  generalize -q ^ 2 * t + x = c1
  generalize -q ^ 3 * t + x = c2
  generalize q * x + 1 = c3
  generalize q * x - 1 = c4
  generalize q ^ 2 * x - 1 = c5
  generalize q ^ 3 * x + 1 = c6
  generalize q ^ 3 * x - 1 = c7
  generalize q ^ 4 * x - 1 = c8
  generalize q ^ 5 * t * x - 1 = c9
  generalize q ^ 7 * x ^ 2 - 1 = c10
  generalize x - 1 = c11
  linear_combination (-q ^ 5 * x ^ 2 * p ^ 0 * y ^ 4 * (P * M * g * c11 * c4 * c5 * c7 * c8 * c4 * c3 * c7 * c6 * c0 * c1 * c2 * c9 * c10)) * e6

theorem colour_core2 {q p : R} (hq : q * p = 1) (x y : R) (m : ℕ) :
    colourR q (q ^ 2 * x) (p ^ 2 * y) (m + 4) = (1 - x * q ^ 3) * (1 - x * q ^ 4) * (1 - y * p) * (1 - y)
      * coreP q x m * coreM q y m * ((1 - x * q ^ (m + 5)) * (1 - x * q ^ (m + 6)) * (1 - y * q ^ (m + 1))
        * (1 - y * q ^ (m + 2))) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  induction m with
  | zero =>
    simp only [colourR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero, zero_add,
      one_mul, mul_one, pow_one, Nat.reduceAdd]
    rw [show (1 - q ^ 2 * x * q) = (1 - x * q ^ 3) by ring,
      show (1 - q ^ 2 * x * q ^ 2) = (1 - x * q ^ 4) by ring,
      show (1 - q ^ 2 * x * q ^ 3) = (1 - x * q ^ 5) by ring,
      show (1 - q ^ 2 * x * q ^ 4) = (1 - x * q ^ 6) by ring,
      show (1 - p ^ 2 * y * q) = (1 - y * p) by
        linear_combination (-(y * p)) * e1,
      show (1 - p ^ 2 * y * q ^ 2) = (1 - y) by
        linear_combination (-(y)) * e2,
      show (1 - p ^ 2 * y * q ^ 3) = (1 - y * q) by
        linear_combination (-(y * q)) * e2,
      show (1 - p ^ 2 * y * q ^ 4) = (1 - y * q ^ 2) by
        linear_combination (-(y * q ^ 2)) * e2]
    generalize 1 - x * q ^ 3 = c0
    generalize 1 - x * q ^ 4 = c1
    generalize 1 - x * q ^ 5 = c2
    generalize 1 - x * q ^ 6 = c3
    generalize 1 - y * p = c4
    generalize 1 - y = c5
    generalize 1 - y * q = c6
    generalize 1 - y * q ^ 2 = c7
    ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, colourR_succ, ih, coreP_succ, coreM_succ]
    simp only [show m + 1 + 5 = m + 6 by ring,
      show m + 1 + 6 = m + 7 by ring,
      show m + 1 + 1 = m + 2 by ring,
      show m + 1 + 2 = m + 3 by ring]
    rw [show (1 - q ^ 2 * x * q ^ (m + 4 + 1)) = (1 - x * q ^ (m + 7)) by ring,
      show (1 - p ^ 2 * y * q ^ (m + 4 + 1)) = (1 - y * q ^ (m + 3)) by
        linear_combination (-(y * q ^ (m + 3))) * e2]
    generalize 1 - x * q ^ (m + 5) = c0
    generalize 1 - x * q ^ (m + 6) = c1
    generalize 1 - x * q ^ (m + 7) = c2
    generalize 1 - y * q ^ (m + 1) = c3
    generalize 1 - y * q ^ (m + 2) = c4
    generalize 1 - y * q ^ (m + 3) = c5
    generalize 1 - x * q ^ 3 = c6
    generalize 1 - x * q ^ 4 = c7
    generalize 1 - y * p = c8
    generalize 1 - y = c9
    ring

theorem term_core2 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (t P M : R) :
    sixOneCoeff 2 q x * ((1 - x * q ^ 3) * (1 - x * q ^ 4) * (1 - y * p) * (1 - y) * P * M
        * ((1 - x * (q ^ 5 * t)) * (1 - x * (q ^ 6 * t)) * (1 - y * (q * t))
          * (1 - y * (q ^ 2 * t))))
      = shared q p x y P M * (-q ^ 6 * (-q * t + x) * (q * x ^ 2 - 1) * (-q ^ 2 * t + x) * (q ^ 2 * x - 1) * (q ^ 2 * x
      + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * t * x - 1) * (q ^ 6 * t * x - 1) * sixOneG2 q x) := by
  have e1 : q * p = 1 := hq
  have e5 : q ^ 5 * p ^ 5 = 1 := by rw [← mul_pow, hq, one_pow]
  have i0 : (1 - y) = (x - 1) * y := by linear_combination -hx
  have i1 : (1 - y * p) = (q * x - 1) * (y * p) := by
    linear_combination (-(x * y)) * e1 - hx
  simp only [sixOneCoeff, shared]
  rw [show (1 - x * q ^ 3) = -(q ^ 3 * x - 1) by ring,
    show (1 - x * q ^ 4) = -(q ^ 4 * x - 1) by ring,
    i0,
    i1,
    show (1 - x * (q ^ 5 * t)) = -(q ^ 5 * t * x - 1) by ring,
    show (1 - x * (q ^ 6 * t)) = -(q ^ 6 * t * x - 1) by ring,
    show (1 - y * (q * t)) = (-q * t + x) * y by linear_combination -hx,
    show (1 - y * (q ^ 2 * t)) = (-q ^ 2 * t + x) * y by linear_combination -hx]
  clear i0 i1
  generalize sixOneG2 q x = g
  generalize -q * t + x = c0
  generalize -q ^ 2 * t + x = c1
  generalize q * x - 1 = c2
  generalize q * x ^ 2 - 1 = c3
  generalize q ^ 2 * x + 1 = c4
  generalize q ^ 2 * x - 1 = c5
  generalize q ^ 3 * x - 1 = c6
  generalize q ^ 4 * x - 1 = c7
  generalize q ^ 5 * t * x - 1 = c8
  generalize q ^ 6 * t * x - 1 = c9
  generalize q ^ 7 * x ^ 2 - 1 = c10
  generalize x - 1 = c11
  linear_combination (q * p ^ 1 * y ^ 4 * (P * M * g * c11 * c2 * c5 * c6 * c7 * c5 * c4 * c0 * c1 * c8 * c9 * c3 * c10)) * e5

theorem colour_core3 {q p : R} (hq : q * p = 1) (x y : R) (m : ℕ) :
    colourR q (q ^ 3 * x) (p ^ 3 * y) (m + 4) = (1 - x * q ^ 4) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y)
      * coreP q x m * coreM q y m * ((1 - x * q ^ (m + 5)) * (1 - x * q ^ (m + 6)) * (1 - x * q ^ (m + 7))
        * (1 - y * q ^ (m + 1))) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  induction m with
  | zero =>
    simp only [colourR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero, zero_add,
      one_mul, mul_one, pow_one, Nat.reduceAdd]
    rw [show (1 - q ^ 3 * x * q) = (1 - x * q ^ 4) by ring,
      show (1 - q ^ 3 * x * q ^ 2) = (1 - x * q ^ 5) by ring,
      show (1 - q ^ 3 * x * q ^ 3) = (1 - x * q ^ 6) by ring,
      show (1 - q ^ 3 * x * q ^ 4) = (1 - x * q ^ 7) by ring,
      show (1 - p ^ 3 * y * q) = (1 - y * p ^ 2) by
        linear_combination (-(y * p ^ 2)) * e1,
      show (1 - p ^ 3 * y * q ^ 2) = (1 - y * p) by
        linear_combination (-(y * p)) * e2,
      show (1 - p ^ 3 * y * q ^ 3) = (1 - y) by
        linear_combination (-(y)) * e3,
      show (1 - p ^ 3 * y * q ^ 4) = (1 - y * q) by
        linear_combination (-(y * q)) * e3]
    generalize 1 - x * q ^ 4 = c0
    generalize 1 - x * q ^ 5 = c1
    generalize 1 - x * q ^ 6 = c2
    generalize 1 - x * q ^ 7 = c3
    generalize 1 - y * p ^ 2 = c4
    generalize 1 - y * p = c5
    generalize 1 - y = c6
    generalize 1 - y * q = c7
    ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, colourR_succ, ih, coreP_succ, coreM_succ]
    simp only [show m + 1 + 5 = m + 6 by ring,
      show m + 1 + 6 = m + 7 by ring,
      show m + 1 + 7 = m + 8 by ring,
      show m + 1 + 1 = m + 2 by ring]
    rw [show (1 - q ^ 3 * x * q ^ (m + 4 + 1)) = (1 - x * q ^ (m + 8)) by ring,
      show (1 - p ^ 3 * y * q ^ (m + 4 + 1)) = (1 - y * q ^ (m + 2)) by
        linear_combination (-(y * q ^ (m + 2))) * e3]
    generalize 1 - x * q ^ (m + 5) = c0
    generalize 1 - x * q ^ (m + 6) = c1
    generalize 1 - x * q ^ (m + 7) = c2
    generalize 1 - x * q ^ (m + 8) = c3
    generalize 1 - y * q ^ (m + 1) = c4
    generalize 1 - y * q ^ (m + 2) = c5
    generalize 1 - x * q ^ 4 = c6
    generalize 1 - y * p ^ 2 = c7
    generalize 1 - y * p = c8
    generalize 1 - y = c9
    ring

theorem term_core3 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (t P M : R) :
    sixOneCoeff 3 q x * ((1 - x * q ^ 4) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y) * P * M
        * ((1 - x * (q ^ 5 * t)) * (1 - x * (q ^ 6 * t)) * (1 - x * (q ^ 7 * t))
          * (1 - y * (q * t))))
      = shared q p x y P M * (q ^ 3 * (-q * t + x) * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x - 1) * (q
      ^ 3 * x + 1) * (q ^ 5 * t * x - 1) * (q ^ 6 * t * x - 1) * (q ^ 7 * t * x - 1) * sixOneG3 q x) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have i0 : (1 - y) = (x - 1) * y := by linear_combination -hx
  have i1 : (1 - y * p) = (q * x - 1) * (y * p) := by
    linear_combination (-(x * y)) * e1 - hx
  have i2 : (1 - y * p ^ 2) = (q ^ 2 * x - 1) * (y * p ^ 2) := by
    linear_combination (-(x * y)) * e2 - hx
  simp only [sixOneCoeff, shared]
  rw [show (1 - x * q ^ 4) = -(q ^ 4 * x - 1) by ring,
    i0,
    i1,
    i2,
    show (1 - x * (q ^ 5 * t)) = -(q ^ 5 * t * x - 1) by ring,
    show (1 - x * (q ^ 6 * t)) = -(q ^ 6 * t * x - 1) by ring,
    show (1 - x * (q ^ 7 * t)) = -(q ^ 7 * t * x - 1) by ring,
    show (1 - y * (q * t)) = (-q * t + x) * y by linear_combination -hx]
  clear i0 i1 i2
  generalize sixOneG3 q x = g
  generalize -q * t + x = c0
  generalize q * x + 1 = c1
  generalize q * x - 1 = c2
  generalize q * x ^ 2 - 1 = c3
  generalize q ^ 2 * x - 1 = c4
  generalize q ^ 3 * x + 1 = c5
  generalize q ^ 3 * x - 1 = c6
  generalize q ^ 4 * x - 1 = c7
  generalize q ^ 5 * t * x - 1 = c8
  generalize q ^ 6 * t * x - 1 = c9
  generalize q ^ 7 * t * x - 1 = c10
  generalize x - 1 = c11
  linear_combination (-1 * p ^ 3 * y ^ 4 * (P * M * g * c11 * c2 * c4 * c6 * c7 * c2 * c1 * c6 * c5 * c0 * c8 * c9 * c10 * c3)) * e3

theorem colour_core4 {q p : R} (hq : q * p = 1) (x y : R) (m : ℕ) :
    colourR q (q ^ 4 * x) (p ^ 4 * y) (m + 4) = (1 - y * p ^ 3) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y)
      * coreP q x m * coreM q y m * ((1 - x * q ^ (m + 5)) * (1 - x * q ^ (m + 6)) * (1 - x * q ^ (m + 7))
        * (1 - x * q ^ (m + 8))) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have e4 : q ^ 4 * p ^ 4 = 1 := by rw [← mul_pow, hq, one_pow]
  induction m with
  | zero =>
    simp only [colourR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero, zero_add,
      one_mul, mul_one, pow_one, Nat.reduceAdd]
    rw [show (1 - q ^ 4 * x * q) = (1 - x * q ^ 5) by ring,
      show (1 - q ^ 4 * x * q ^ 2) = (1 - x * q ^ 6) by ring,
      show (1 - q ^ 4 * x * q ^ 3) = (1 - x * q ^ 7) by ring,
      show (1 - q ^ 4 * x * q ^ 4) = (1 - x * q ^ 8) by ring,
      show (1 - p ^ 4 * y * q) = (1 - y * p ^ 3) by
        linear_combination (-(y * p ^ 3)) * e1,
      show (1 - p ^ 4 * y * q ^ 2) = (1 - y * p ^ 2) by
        linear_combination (-(y * p ^ 2)) * e2,
      show (1 - p ^ 4 * y * q ^ 3) = (1 - y * p) by
        linear_combination (-(y * p)) * e3,
      show (1 - p ^ 4 * y * q ^ 4) = (1 - y) by
        linear_combination (-(y)) * e4]
    generalize 1 - x * q ^ 5 = c0
    generalize 1 - x * q ^ 6 = c1
    generalize 1 - x * q ^ 7 = c2
    generalize 1 - x * q ^ 8 = c3
    generalize 1 - y * p ^ 3 = c4
    generalize 1 - y * p ^ 2 = c5
    generalize 1 - y * p = c6
    generalize 1 - y = c7
    ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, colourR_succ, ih, coreP_succ, coreM_succ]
    simp only [show m + 1 + 5 = m + 6 by ring,
      show m + 1 + 6 = m + 7 by ring,
      show m + 1 + 7 = m + 8 by ring,
      show m + 1 + 8 = m + 9 by ring]
    rw [show (1 - q ^ 4 * x * q ^ (m + 4 + 1)) = (1 - x * q ^ (m + 9)) by ring,
      show (1 - p ^ 4 * y * q ^ (m + 4 + 1)) = (1 - y * q ^ (m + 1)) by
        linear_combination (-(y * q ^ (m + 1))) * e4]
    generalize 1 - x * q ^ (m + 5) = c0
    generalize 1 - x * q ^ (m + 6) = c1
    generalize 1 - x * q ^ (m + 7) = c2
    generalize 1 - x * q ^ (m + 8) = c3
    generalize 1 - x * q ^ (m + 9) = c4
    generalize 1 - y * q ^ (m + 1) = c5
    generalize 1 - y * p ^ 3 = c6
    generalize 1 - y * p ^ 2 = c7
    generalize 1 - y * p = c8
    generalize 1 - y = c9
    ring

theorem term_core4 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (t P M : R) :
    sixOneCoeff 4 q x * ((1 - y * p ^ 3) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y) * P * M
        * ((1 - x * (q ^ 5 * t)) * (1 - x * (q ^ 6 * t)) * (1 - x * (q ^ 7 * t))
          * (1 - x * (q ^ 8 * t))))
      = shared q p x y P M * (-q ^ 12 * x ^ 4 * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x ^ 2 - 1) * (q ^
      5 * t * x - 1) * (q ^ 6 * t * x - 1) * (q ^ 7 * t * x - 1) * (q ^ 8 * t * x - 1)) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have i0 : (1 - y) = (x - 1) * y := by linear_combination -hx
  have i1 : (1 - y * p) = (q * x - 1) * (y * p) := by
    linear_combination (-(x * y)) * e1 - hx
  have i2 : (1 - y * p ^ 2) = (q ^ 2 * x - 1) * (y * p ^ 2) := by
    linear_combination (-(x * y)) * e2 - hx
  have i3 : (1 - y * p ^ 3) = (q ^ 3 * x - 1) * (y * p ^ 3) := by
    linear_combination (-(x * y)) * e3 - hx
  simp only [sixOneCoeff, shared]
  rw [i0,
    i1,
    i2,
    i3,
    show (1 - x * (q ^ 5 * t)) = -(q ^ 5 * t * x - 1) by ring,
    show (1 - x * (q ^ 6 * t)) = -(q ^ 6 * t * x - 1) by ring,
    show (1 - x * (q ^ 7 * t)) = -(q ^ 7 * t * x - 1) by ring,
    show (1 - x * (q ^ 8 * t)) = -(q ^ 8 * t * x - 1) by ring]
  clear i0 i1 i2 i3
  generalize q * x + 1 = c0
  generalize q * x - 1 = c1
  generalize q * x ^ 2 - 1 = c2
  generalize q ^ 2 * x - 1 = c3
  generalize q ^ 3 * x - 1 = c4
  generalize q ^ 3 * x ^ 2 - 1 = c5
  generalize q ^ 4 * x - 1 = c6
  generalize q ^ 5 * t * x - 1 = c7
  generalize q ^ 6 * t * x - 1 = c8
  generalize q ^ 7 * t * x - 1 = c9
  generalize q ^ 8 * t * x - 1 = c10
  generalize x - 1 = c11
  ring

theorem certR_core {q p : R} (hq : q * p = 1) (x y : R) (m : ℕ) :
    certR q p x y (m + 4) = (1 - y * p ^ 3) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y)
      * ((1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4))
      * coreP q x m * coreM q y m := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  induction m with
  | zero =>
    simp only [certR, coreP, coreM, Finset.prod_range_succ, Finset.prod_range_zero, zero_add,
      one_mul, mul_one, pow_one, pow_zero, Nat.reduceAdd]
    rw [show (1 - y * q * p ^ 3) = (1 - y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1,
      show (1 - y * q ^ 2 * p ^ 3) = (1 - y * p) by linear_combination (-(y * p)) * e2,
      show (1 - y * q ^ 3 * p ^ 3) = (1 - y) by linear_combination (-y) * e3]
    ring
  | succ m ih =>
    rw [show m + 1 + 4 = (m + 4) + 1 by ring, certR_succ, ih, coreP_succ, coreM_succ,
      show (1 - y * q ^ (m + 4) * p ^ 3) = (1 - y * q ^ (m + 1)) by
        linear_combination (-(y * q ^ (m + 1))) * e3]
    ring

theorem certR_shared {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (P M : R) :
    (1 - y * p ^ 3) * (1 - y * p ^ 2) * (1 - y * p) * (1 - y)
      * ((1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x * q ^ 4)) * P * M
      = shared q p x y P M * ((q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1)) := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have i0 : (1 - y) = (x - 1) * y := by linear_combination -hx
  have i1 : (1 - y * p) = (q * x - 1) * (y * p) := by
    linear_combination (-(x * y)) * e1 - hx
  have i2 : (1 - y * p ^ 2) = (q ^ 2 * x - 1) * (y * p ^ 2) := by
    linear_combination (-(x * y)) * e2 - hx
  have i3 : (1 - y * p ^ 3) = (q ^ 3 * x - 1) * (y * p ^ 3) := by
    linear_combination (-(x * y)) * e3 - hx
  rw [i0, i1, i2, i3]
  unfold shared
  ring

/-- **Colour sum, bulk (`n ≥ 4`).** After the shared core products are factored out this is
`key_identity`. -/
theorem sum_bulk {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (m : ℕ) :
    colourSum q p x y (m + 4) = certRhs q p x y (m + 4) := by
  have hp : ∀ e : ℕ, q ^ (m + e) = q ^ e * q ^ m := fun e => by ring
  have t0 : sixOneCoeff 0 q x * colourR q x y (m + 4)
      = shared q p x y (coreP q x m) (coreM q y m) * (-q ^ 14 * x ^ 4 * (-q * q ^ m + x) * (-q ^ 2 * q ^ m + x) * (-q ^ 3 * q ^ m + x) * (q ^ 3 * x - 1) *
      (q ^ 3 * x + 1) * (-q ^ 4 * q ^ m + x) * (q ^ 5 * x ^ 2 - 1) * (q ^ 7 * x ^ 2 - 1)) := by
    rw [colour_core0 q]; simp only [hp, pow_one]
    exact term_core0 hq hx (q ^ m) (coreP q x m) (coreM q y m)
  have t1 : sixOneCoeff 1 q x * colourR q (q * x) (p * y) (m + 4)
      = shared q p x y (coreP q x m) (coreM q y m) * (q ^ 11 * x ^ 2 * (-q * q ^ m + x) * (q * x - 1) * (q * x + 1) * (-q ^ 2 * q ^ m + x) * (-q ^ 3 * q ^ m
      + x) * (q ^ 3 * x - 1) * (q ^ 3 * x + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * q ^ m * x - 1) * sixOneG1 q x) := by
    rw [colour_core1 hq]; simp only [hp, pow_one]
    exact term_core1 hq hx (q ^ m) (coreP q x m) (coreM q y m)
  have t2 : sixOneCoeff 2 q x * colourR q (q ^ 2 * x) (p ^ 2 * y) (m + 4)
      = shared q p x y (coreP q x m) (coreM q y m) * (-q ^ 6 * (-q * q ^ m + x) * (q * x ^ 2 - 1) * (-q ^ 2 * q ^ m + x) * (q ^ 2 * x - 1) * (q ^ 2 * x
      + 1) * (q ^ 7 * x ^ 2 - 1) * (q ^ 5 * q ^ m * x - 1) * (q ^ 6 * q ^ m * x - 1) * sixOneG2 q x) := by
    rw [colour_core2 hq]; simp only [hp, pow_one]
    exact term_core2 hq hx (q ^ m) (coreP q x m) (coreM q y m)
  have t3 : sixOneCoeff 3 q x * colourR q (q ^ 3 * x) (p ^ 3 * y) (m + 4)
      = shared q p x y (coreP q x m) (coreM q y m) * (q ^ 3 * (-q * q ^ m + x) * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x - 1) * (q
      ^ 3 * x + 1) * (q ^ 5 * q ^ m * x - 1) * (q ^ 6 * q ^ m * x - 1) * (q ^ 7 * q ^ m * x - 1) * sixOneG3 q x) := by
    rw [colour_core3 hq]; simp only [hp, pow_one]
    exact term_core3 hq hx (q ^ m) (coreP q x m) (coreM q y m)
  have t4 : sixOneCoeff 4 q x * colourR q (q ^ 4 * x) (p ^ 4 * y) (m + 4)
      = shared q p x y (coreP q x m) (coreM q y m) * (-q ^ 12 * x ^ 4 * (q * x - 1) * (q * x + 1) * (q * x ^ 2 - 1) * (q ^ 3 * x ^ 2 - 1) * (q ^
      5 * q ^ m * x - 1) * (q ^ 6 * q ^ m * x - 1) * (q ^ 7 * q ^ m * x - 1) * (q ^ 8 * q ^ m * x - 1)) := by
    rw [colour_core4 hq]; simp only [hp]
    exact term_core4 hq hx (q ^ m) (coreP q x m) (coreM q y m)
  have hS := key_identity q x (q ^ m)
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  unfold colourSum certRhs
  rw [t0, t1, t2, t3, t4, certR_core hq, certR_shared hq hx, hp 4, ← mul_add, ← mul_add,
    ← mul_add, ← mul_add]
  generalize shared q p x y (coreP q x m) (coreM q y m) = S at *
  clear t0 t1 t2 t3 t4
  calc _ = S * p ^ 3 * (q ^ 3 * _) := by rw [mul_assoc S, ← mul_assoc (p ^ 3), mul_comm (p ^ 3), e3, one_mul]
    _ = _ := by rw [hS]; ring

/-! ### The boundary terms `n ≤ 3` -/

set_option maxHeartbeats 16000000 in
theorem key_low0 (q x : R) :
    sixOneCoeff 0 q x * ((1) * q ^ 3)
      + sixOneCoeff 1 q x * ((1) * q ^ 3)
      + sixOneCoeff 2 q x * ((1) * q ^ 3)
      + sixOneCoeff 3 q x * ((1) * q ^ 3)
      + sixOneCoeff 4 q x * ((1) * q ^ 3)
      = q ^ 2 * certF q x * (1) * certB q x (q ^ 0) * q ^ 0 := by
  simp only [sixOneCoeff, sixOneG1, sixOneG2, sixOneG3, certF, certB]
  ring

theorem sum_low0 {q p x y : R} (hq : q * p = 1) :
    colourSum q p x y 0 = certRhs q p x y 0 := by
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have c0 : colourR q x y 0 = y ^ 0 * p ^ 3 * ((1) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_zero, one_mul]
    linear_combination (-(y ^ 0 * p ^ 0 * (1))) * e3
  have c1 : colourR q (q * x) (p * y) 0 = y ^ 0 * p ^ 3 * ((1) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_zero, one_mul]
    linear_combination (-(y ^ 0 * p ^ 0 * (1))) * e3
  have c2 : colourR q (q ^ 2 * x) (p ^ 2 * y) 0 = y ^ 0 * p ^ 3 * ((1) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_zero, one_mul]
    linear_combination (-(y ^ 0 * p ^ 0 * (1))) * e3
  have c3 : colourR q (q ^ 3 * x) (p ^ 3 * y) 0 = y ^ 0 * p ^ 3 * ((1) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_zero, one_mul]
    linear_combination (-(y ^ 0 * p ^ 0 * (1))) * e3
  have c4 : colourR q (q ^ 4 * x) (p ^ 4 * y) 0 = y ^ 0 * p ^ 3 * ((1) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_zero, one_mul]
    linear_combination (-(y ^ 0 * p ^ 0 * (1))) * e3
  have cR : certR q p x y 0 * p ^ 3 = y ^ 0 * p ^ 3 * ((1) * q ^ 0) := by
    simp only [certR, Finset.prod_range_zero, one_mul, pow_zero, mul_one]
  have hK := key_low0 q x
  unfold colourSum certRhs
  rw [cR, c0, c1, c2, c3, c4]
  linear_combination (y ^ 0 * p ^ 3) * hK

set_option maxHeartbeats 16000000 in
theorem key_low1 (q x : R) :
    sixOneCoeff 0 q x * ((-(-q + x) * (q * x - 1)) * q ^ 6)
      + sixOneCoeff 1 q x * ((-(x - 1) * (q ^ 2 * x - 1)) * q ^ 6)
      + sixOneCoeff 2 q x * ((-(q * x - 1) * (q ^ 3 * x - 1)) * q ^ 5)
      + sixOneCoeff 3 q x * ((-(q ^ 2 * x - 1) * (q ^ 4 * x - 1)) * q ^ 4)
      + sixOneCoeff 4 q x * ((-(q ^ 3 * x - 1) * (q ^ 5 * x - 1)) * q ^ 3)
      = q ^ 2 * certF q x * (-(q * x - 1) * (q ^ 3 * x - 1)) * certB q x (q ^ 1) * q ^ 0 := by
  simp only [sixOneCoeff, sixOneG1, sixOneG2, sixOneG3, certF, certB]
  ring

theorem sum_low1 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) :
    colourSum q p x y 1 = certRhs q p x y 1 := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have e4 : q ^ 4 * p ^ 4 = 1 := by rw [← mul_pow, hq, one_pow]
  have e5 : q ^ 5 * p ^ 5 = 1 := by rw [← mul_pow, hq, one_pow]
  have e6 : q ^ 6 * p ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  have c0 : colourR q x y 1 = y ^ 1 * p ^ 6 * ((-(-q + x) * (q * x - 1)) * q ^ 6) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one]
    rw [show (1 - x * q) = -(q * x - 1) by ring,
      show (1 - y * q) = (x - q) * y by linear_combination -hx]
    linear_combination (-(y ^ 1 * p ^ 0 * (-(-q + x) * (q * x - 1)))) * e6
  have c1 : colourR q (q * x) (p * y) 1 = y ^ 1 * p ^ 6 * ((-(x - 1) * (q ^ 2 * x - 1)) * q ^ 6) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one]
    rw [show (1 - q * x * q) = -(q ^ 2 * x - 1) by ring,
      show (1 - p * y * q) = (x - 1) * y by linear_combination (-y) * e1 - hx]
    linear_combination (-(y ^ 1 * p ^ 0 * (-(x - 1) * (q ^ 2 * x - 1)))) * e6
  have c2 : colourR q (q ^ 2 * x) (p ^ 2 * y) 1 = y ^ 1 * p ^ 6 * ((-(q * x - 1) * (q ^ 3 * x - 1)) * q ^ 5) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one]
    rw [show (1 - q ^ 2 * x * q) = -(q ^ 3 * x - 1) by ring,
      show (1 - p ^ 2 * y * q) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e1 - x * y * e1 - hx]
    linear_combination (-(y ^ 1 * p ^ 1 * (-(q * x - 1) * (q ^ 3 * x - 1)))) * e5
  have c3 : colourR q (q ^ 3 * x) (p ^ 3 * y) 1 = y ^ 1 * p ^ 6 * ((-(q ^ 2 * x - 1) * (q ^ 4 * x - 1)) * q ^ 4) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one]
    rw [show (1 - q ^ 3 * x * q) = -(q ^ 4 * x - 1) by ring,
      show (1 - p ^ 3 * y * q) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1 - x * y * e2 - hx]
    linear_combination (-(y ^ 1 * p ^ 2 * (-(q ^ 2 * x - 1) * (q ^ 4 * x - 1)))) * e4
  have c4 : colourR q (q ^ 4 * x) (p ^ 4 * y) 1 = y ^ 1 * p ^ 6 * ((-(q ^ 3 * x - 1) * (q ^ 5 * x - 1)) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one]
    rw [show (1 - q ^ 4 * x * q) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 4 * y * q) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination (-(y * p ^ 3)) * e1 - x * y * e3 - hx]
    linear_combination (-(y ^ 1 * p ^ 3 * (-(q ^ 3 * x - 1) * (q ^ 5 * x - 1)))) * e3
  have cR : certR q p x y 1 * p ^ 3 = y ^ 1 * p ^ 6 * ((-(q * x - 1) * (q ^ 3 * x - 1)) * q ^ 0) := by
    simp only [certR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      pow_zero, mul_one]
    rw [show (1 - y * p ^ 3) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination -x * y * e3 - hx,
      show (1 - x * q) = -(q * x - 1) by ring]
    ring
  have hK := key_low1 q x
  unfold colourSum certRhs
  rw [cR, c0, c1, c2, c3, c4]
  linear_combination (y ^ 1 * p ^ 6) * hK

set_option maxHeartbeats 16000000 in
theorem key_low2 (q x : R) :
    sixOneCoeff 0 q x * (((-q + x) * (-q ^ 2 + x) * (q * x - 1) * (q ^ 2 * x - 1)) * q ^ 8)
      + sixOneCoeff 1 q x * (((-q + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1)) * q ^ 8)
      + sixOneCoeff 2 q x * (((x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)) * q ^ 7)
      + sixOneCoeff 3 q x * (((q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)) * q ^ 5)
      + sixOneCoeff 4 q x * (((q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1)) * q ^ 3)
      = q ^ 2 * certF q x * ((q * x - 1) * (q ^ 2 * x - 1) ^ 2 * (q ^ 3 * x - 1)) * certB q x (q ^ 2) * q ^ 0 := by
  simp only [sixOneCoeff, sixOneG1, sixOneG2, sixOneG3, certF, certB]
  ring

theorem sum_low2 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) :
    colourSum q p x y 2 = certRhs q p x y 2 := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have e5 : q ^ 5 * p ^ 5 = 1 := by rw [← mul_pow, hq, one_pow]
  have e7 : q ^ 7 * p ^ 7 = 1 := by rw [← mul_pow, hq, one_pow]
  have e8 : q ^ 8 * p ^ 8 = 1 := by rw [← mul_pow, hq, one_pow]
  have c0 : colourR q x y 2 = y ^ 2 * p ^ 8 * (((-q + x) * (-q ^ 2 + x) * (q * x - 1) * (q ^ 2 * x - 1)) * q ^ 8) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - x * q) = -(q * x - 1) by ring,
      show (1 - y * q) = (x - q) * y by linear_combination -hx,
      show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring,
      show (1 - y * q ^ 2) = (x - q ^ 2) * y by linear_combination -hx]
    linear_combination (-(y ^ 2 * p ^ 0 * ((-q + x) * (-q ^ 2 + x) * (q * x - 1) * (q ^ 2 * x - 1)))) * e8
  have c1 : colourR q (q * x) (p * y) 2 = y ^ 2 * p ^ 8 * (((-q + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1)) * q ^ 8) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q * x * q) = -(q ^ 2 * x - 1) by ring,
      show (1 - p * y * q) = (x - 1) * y by linear_combination (-y) * e1 - hx,
      show (1 - q * x * q ^ 2) = -(q ^ 3 * x - 1) by ring,
      show (1 - p * y * q ^ 2) = (x - q) * y by linear_combination (-(y * q)) * e1 - hx]
    linear_combination (-(y ^ 2 * p ^ 0 * ((-q + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1)))) * e8
  have c2 : colourR q (q ^ 2 * x) (p ^ 2 * y) 2 = y ^ 2 * p ^ 8 * (((x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)) * q ^ 7) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 2 * x * q) = -(q ^ 3 * x - 1) by ring,
      show (1 - p ^ 2 * y * q) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e1 - x * y * e1 - hx,
      show (1 - q ^ 2 * x * q ^ 2) = -(q ^ 4 * x - 1) by ring,
      show (1 - p ^ 2 * y * q ^ 2) = (x - 1) * y by linear_combination (-y) * e2 - hx]
    linear_combination (-(y ^ 2 * p ^ 1 * ((x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)))) * e7
  have c3 : colourR q (q ^ 3 * x) (p ^ 3 * y) 2 = y ^ 2 * p ^ 8 * (((q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)) * q ^ 5) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 3 * x * q) = -(q ^ 4 * x - 1) by ring,
      show (1 - p ^ 3 * y * q) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1 - x * y * e2 - hx,
      show (1 - q ^ 3 * x * q ^ 2) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 3 * y * q ^ 2) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e2 - x * y * e1 - hx]
    linear_combination (-(y ^ 2 * p ^ 3 * ((q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)))) * e5
  have c4 : colourR q (q ^ 4 * x) (p ^ 4 * y) 2 = y ^ 2 * p ^ 8 * (((q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1)) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 4 * x * q) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 4 * y * q) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination (-(y * p ^ 3)) * e1 - x * y * e3 - hx,
      show (1 - q ^ 4 * x * q ^ 2) = -(q ^ 6 * x - 1) by ring,
      show (1 - p ^ 4 * y * q ^ 2) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e2 - x * y * e2 - hx]
    linear_combination (-(y ^ 2 * p ^ 5 * ((q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1)))) * e3
  have cR : certR q p x y 2 * p ^ 3 = y ^ 2 * p ^ 8 * (((q * x - 1) * (q ^ 2 * x - 1) ^ 2 * (q ^ 3 * x - 1)) * q ^ 0) := by
    simp only [certR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd, pow_zero, mul_one]
    rw [show (1 - y * p ^ 3) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination -x * y * e3 - hx,
      show (1 - x * q) = -(q * x - 1) by ring,
      show (1 - y * q * p ^ 3) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1 - x * y * e2 - hx,
      show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring]
    ring
  have hK := key_low2 q x
  unfold colourSum certRhs
  rw [cR, c0, c1, c2, c3, c4]
  linear_combination (y ^ 2 * p ^ 8) * hK

set_option maxHeartbeats 16000000 in
theorem key_low3 (q x : R) :
    sixOneCoeff 0 q x * ((-(-q + x) * (-q ^ 2 + x) * (-q ^ 3 + x) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x -
        1)) * q ^ 9)
      + sixOneCoeff 1 q x * ((-(-q + x) * (-q ^ 2 + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)) * q ^ 9)
      + sixOneCoeff 2 q x * ((-(-q + x) * (x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)) * q ^ 8)
      + sixOneCoeff 3 q x * ((-(x - 1) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 *
        x - 1)) * q ^ 6)
      + sixOneCoeff 4 q x * ((-(q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1) *
        (q ^ 7 * x - 1)) * q ^ 3)
      = q ^ 2 * certF q x * (-(q * x - 1) ^ 2 * (q ^ 2 * x - 1) ^ 2 * (q ^ 3 * x - 1) ^ 2) * certB q x (q ^ 3) * q ^ 0 := by
  simp only [sixOneCoeff, sixOneG1, sixOneG2, sixOneG3, certF, certB]
  ring

theorem sum_low3 {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) :
    colourSum q p x y 3 = certRhs q p x y 3 := by
  have e1 : q * p = 1 := hq
  have e2 : q ^ 2 * p ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
  have e3 : q ^ 3 * p ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
  have e6 : q ^ 6 * p ^ 6 = 1 := by rw [← mul_pow, hq, one_pow]
  have e8 : q ^ 8 * p ^ 8 = 1 := by rw [← mul_pow, hq, one_pow]
  have e9 : q ^ 9 * p ^ 9 = 1 := by rw [← mul_pow, hq, one_pow]
  have c0 : colourR q x y 3 = y ^ 3 * p ^ 9 * ((-(-q + x) * (-q ^ 2 + x) * (-q ^ 3 + x) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x -
        1)) * q ^ 9) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - x * q) = -(q * x - 1) by ring,
      show (1 - y * q) = (x - q) * y by linear_combination -hx,
      show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring,
      show (1 - y * q ^ 2) = (x - q ^ 2) * y by linear_combination -hx,
      show (1 - x * q ^ 3) = -(q ^ 3 * x - 1) by ring,
      show (1 - y * q ^ 3) = (x - q ^ 3) * y by linear_combination -hx]
    linear_combination (-(y ^ 3 * p ^ 0 * (-(-q + x) * (-q ^ 2 + x) * (-q ^ 3 + x) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x -
        1)))) * e9
  have c1 : colourR q (q * x) (p * y) 3 = y ^ 3 * p ^ 9 * ((-(-q + x) * (-q ^ 2 + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)) * q ^ 9) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q * x * q) = -(q ^ 2 * x - 1) by ring,
      show (1 - p * y * q) = (x - 1) * y by linear_combination (-y) * e1 - hx,
      show (1 - q * x * q ^ 2) = -(q ^ 3 * x - 1) by ring,
      show (1 - p * y * q ^ 2) = (x - q) * y by linear_combination (-(y * q)) * e1 - hx,
      show (1 - q * x * q ^ 3) = -(q ^ 4 * x - 1) by ring,
      show (1 - p * y * q ^ 3) = (x - q ^ 2) * y by linear_combination (-(y * q ^ 2)) * e1 - hx]
    linear_combination (-(y ^ 3 * p ^ 0 * (-(-q + x) * (-q ^ 2 + x) * (x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1)))) * e9
  have c2 : colourR q (q ^ 2 * x) (p ^ 2 * y) 3 = y ^ 3 * p ^ 9 * ((-(-q + x) * (x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)) * q ^ 8) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 2 * x * q) = -(q ^ 3 * x - 1) by ring,
      show (1 - p ^ 2 * y * q) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e1 - x * y * e1 - hx,
      show (1 - q ^ 2 * x * q ^ 2) = -(q ^ 4 * x - 1) by ring,
      show (1 - p ^ 2 * y * q ^ 2) = (x - 1) * y by linear_combination (-y) * e2 - hx,
      show (1 - q ^ 2 * x * q ^ 3) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 2 * y * q ^ 3) = (x - q) * y by linear_combination (-(y * q)) * e2 - hx]
    linear_combination (-(y ^ 3 * p ^ 1 * (-(-q + x) * (x - 1) * (q * x - 1) * (q ^ 3 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1)))) * e8
  have c3 : colourR q (q ^ 3 * x) (p ^ 3 * y) 3 = y ^ 3 * p ^ 9 * ((-(x - 1) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 *
        x - 1)) * q ^ 6) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 3 * x * q) = -(q ^ 4 * x - 1) by ring,
      show (1 - p ^ 3 * y * q) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1 - x * y * e2 - hx,
      show (1 - q ^ 3 * x * q ^ 2) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 3 * y * q ^ 2) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e2 - x * y * e1 - hx,
      show (1 - q ^ 3 * x * q ^ 3) = -(q ^ 6 * x - 1) by ring,
      show (1 - p ^ 3 * y * q ^ 3) = (x - 1) * y by linear_combination (-y) * e3 - hx]
    linear_combination (-(y ^ 3 * p ^ 3 * (-(x - 1) * (q * x - 1) * (q ^ 2 * x - 1) * (q ^ 4 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 *
        x - 1)))) * e6
  have c4 : colourR q (q ^ 4 * x) (p ^ 4 * y) 3 = y ^ 3 * p ^ 9 * ((-(q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1) *
        (q ^ 7 * x - 1)) * q ^ 3) := by
    simp only [colourR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd]
    rw [show (1 - q ^ 4 * x * q) = -(q ^ 5 * x - 1) by ring,
      show (1 - p ^ 4 * y * q) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination (-(y * p ^ 3)) * e1 - x * y * e3 - hx,
      show (1 - q ^ 4 * x * q ^ 2) = -(q ^ 6 * x - 1) by ring,
      show (1 - p ^ 4 * y * q ^ 2) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e2 - x * y * e2 - hx,
      show (1 - q ^ 4 * x * q ^ 3) = -(q ^ 7 * x - 1) by ring,
      show (1 - p ^ 4 * y * q ^ 3) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e3 - x * y * e1 - hx]
    linear_combination (-(y ^ 3 * p ^ 6 * (-(q * x - 1) * (q ^ 2 * x - 1) * (q ^ 3 * x - 1) * (q ^ 5 * x - 1) * (q ^ 6 * x - 1) *
        (q ^ 7 * x - 1)))) * e3
  have cR : certR q p x y 3 * p ^ 3 = y ^ 3 * p ^ 9 * ((-(q * x - 1) ^ 2 * (q ^ 2 * x - 1) ^ 2 * (q ^ 3 * x - 1) ^ 2) * q ^ 0) := by
    simp only [certR, Finset.prod_range_succ, Finset.prod_range_zero, zero_add, one_mul, pow_one,
      Nat.reduceAdd, pow_zero, mul_one]
    rw [show (1 - y * p ^ 3) = (q ^ 3 * x - 1) * (y * p ^ 3) by linear_combination -x * y * e3 - hx,
      show (1 - x * q) = -(q * x - 1) by ring,
      show (1 - y * q * p ^ 3) = (q ^ 2 * x - 1) * (y * p ^ 2) by linear_combination (-(y * p ^ 2)) * e1 - x * y * e2 - hx,
      show (1 - x * q ^ 2) = -(q ^ 2 * x - 1) by ring,
      show (1 - y * q ^ 2 * p ^ 3) = (q * x - 1) * (y * p) by linear_combination (-(y * p)) * e2 - x * y * e1 - hx,
      show (1 - x * q ^ 3) = -(q ^ 3 * x - 1) by ring]
    ring
  have hK := key_low3 q x
  unfold colourSum certRhs
  rw [cR, c0, c1, c2, c3, c4]
  linear_combination (y ^ 3 * p ^ 9) * hK

/-- **Local identity**, for every `n`: the weighted colour sum is a telescoping difference. -/
theorem local_step {q p x y : R} (hq : q * p = 1) (hx : x * y = 1) (n : ℕ) :
    sixOneH p n * colourSum q p x y n = certG q p x y (n + 1) - certG q p x y n := by
  rw [certG_step hq hx]
  congr 1
  match n with
  | 0 => exact sum_low0 hq
  | 1 => exact sum_low1 hq hx
  | 2 => exact sum_low2 hq hx
  | 3 => exact sum_low3 hq hx
  | m + 4 => exact sum_bulk hq hx m

/-! ## The recursion theorem -/

/-- Past the colour, the tower's terms vanish, so the sum may be extended. -/
theorem coloredJones61_eq_extended {q p : R} (hq : q * p = 1) {M L : ℕ} (hM : 1 ≤ M)
    (hL : M ≤ L) :
    coloredJones61 q p M = ∑ n ∈ range L, sixOneH p n * colourR q (q ^ M) (p ^ M) n := by
  refine Finset.sum_subset (Finset.range_mono hL) fun n _ hn => ?_
  rw [colourR_pow_eq_zero hq hM (by simpa using hn), mul_zero]

/-- **The `6₁` coloured Jones tower satisfies an explicit order-4 recursion**, over every
commutative ring, for every invertible `q` (`p = q⁻¹`, roots of unity included) and every colour
`N ≥ 0`:

    ∑_{j=0}^{4} a_j(q, q^N) · J_{N+j}(q) = rhs(q, q^N). -/
theorem coloredJones61_recursion {q p : R} (hq : q * p = 1) (N : ℕ) :
    ∑ j ∈ range 5, sixOneCoeff j q (q ^ N) * coloredJones61 q p (N + j)
      = sixOneRhs q (q ^ N) := by
  have hx : q ^ N * p ^ N = 1 := by rw [← mul_pow, hq, one_pow]
  have h0 : sixOneCoeff 0 q (q ^ N) * coloredJones61 q p (N + 0)
      = sixOneCoeff 0 q (q ^ N)
        * ∑ n ∈ range (N + 4), sixOneH p n * colourR q (q ^ N) (p ^ N) n := by
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp [sixOneCoeff]
    · rw [add_zero, coloredJones61_eq_extended hq hN (L := N + 4) (by omega)]
  have hshift : ∀ i : ℕ, 1 ≤ N + i → i ≤ 4 → coloredJones61 q p (N + i)
      = ∑ n ∈ range (N + 4), sixOneH p n * colourR q (q ^ i * q ^ N) (p ^ i * p ^ N) n := by
    intro i h1 h3
    rw [coloredJones61_eq_extended hq h1 (L := N + 4) (by omega), ← pow_add, ← pow_add,
      add_comm i N]
  have h1 := hshift 1 (by omega) (by omega)
  have h2 := hshift 2 (by omega) (by omega)
  have h3 := hshift 3 (by omega) (by omega)
  have h4 := hshift 4 (by omega) (by omega)
  rw [pow_one, pow_one] at h1
  have hsum : ∑ j ∈ range 5, sixOneCoeff j q (q ^ N) * coloredJones61 q p (N + j)
      = ∑ n ∈ range (N + 4), sixOneH p n * colourSum q p (q ^ N) (p ^ N) n := by
    simp only [Finset.sum_range_succ _ 4, Finset.sum_range_succ _ 3, Finset.sum_range_succ _ 2,
      Finset.sum_range_succ _ 1, Finset.sum_range_succ _ 0, Finset.sum_range_zero, zero_add]
    rw [h0, h1, h2, h3, h4]
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun n _ => ?_
    unfold colourSum
    ring
  rw [hsum, Finset.sum_congr rfl fun n _ => local_step hq hx n, Finset.sum_range_sub,
    certG_top hq N, certG_zero hq]
  ring

end QOU.BraidKnot.AJSixOne
