import BraidKnotOctonion.AJFigureEight
import MathlibExt.UnitSpecialization
import QCalculus.HabiroTailStar

/-!
# QOU.BraidKnot.AJFiveTwo — the `5₂` coloured Jones recursion, proved at every `q ≠ 0`

The `4₁` file `AJFigureEightAnnihilation` proves an order-2 inhomogeneous
q-difference equation for the coloured Jones tower of the figure-eight knot by a
division-free q-Zeilberger telescope. This file does the same for `5₂`, the twist
knot `K₂` of `QOU.MassTheory.TwistKnotNahm`, whose cyclotomic expansion is a
genuine **double** sum.

## The tower

Masbaum's cyclotomic expansion of the twist knot `K_p` (Ref: [masbaum2003], Thm 3.2)
reads `J_N(K_p) = ∑_n q^n f_n(q) (q^{1+N};q)_n (q^{1−N};q)_n` with
`f_n = ∑_k (−1)^k q^{p·k(k+1)+C(k,2)} (1 − q^{2k+1}) (q)_n / ((q)_{n+k+1} (q)_{n−k})`
(the summand `masbaumTerm`). For `p = 2` the inner sum is the Rogers–Szegő–type
polynomial

    f_n(q) = ∑_{k=0}^{n} q^{k²+k} [n, k]_q

(checked as an identity of rational functions in `q` for `n ≤ 12` in
`computations/probes/five_two_recursion/`; this is the `p = 2` case of the
q-binomial form of Masbaum's coefficient). Here the tower is **defined** by the
right-hand side, which is a polynomial expression with no denominators at all, so
it is meaningful at roots of unity:

* `twistS q c n = ∑_{k ≤ n} q^{k² + c·k} [n,k]_q`, `masbaumU = twistS · 1`;
* `masbaumH q n = q^n · masbaumU q n`;
* `colourQ q y n = ∏_{j=1}^{n} (1 − y q^j)(1 − y⁻¹ q^j)`;
* `coloredJones52 q N = ∑_{n<N} masbaumH q n · colourQ q (q^N) n`.

At `q = e^{2πi/N}` this is the Kashaev invariant `⟨5₂⟩_N` in the normalisation of
`computations/probes/five_two_exact_jet/kashaev_masbaum.py` (colour factor
`(−1)^n ∏|1 − ζ^j|²`).

## Results

* `masbaumU_rec` — the inner sum satisfies the **division-free** order-2 recursion
  `u_{n+2} = (1 + q − q^{n+2} + q^{2n+4}) u_{n+1} − q (1 − q^{n+1}) u_n`,
  proved from the two Pascal rules alone (valid in every commutative ring).
* `fiveTwoOperator` — an explicit order-3 inhomogeneous operator with integer
  coefficients, `x`-degree `≤ 12`.
* `fiveTwoOperator_annihilates` — it annihilates `coloredJones52` at **every**
  `q ≠ 0` in every field, roots of unity included, for every `N` (including
  `N = 0`). The proof is a telescope `∑ₙ (G(n+1) − G(n))` with the certificate
  `certG q x n = x · R_n(x) · W(x, qⁿ, hₙ, h_{n+1})`, where `R_n` is a product
  of `2n` linear factors and `W` is a Laurent polynomial: the only divisions are
  by powers of `q` and `x`. The rational certificate's poles are cancelled by
  the factor `κ'(x)·∏(x − q^{−c})` built into `W` and `R`, which is why no
  genericity hypothesis appears.
* `fiveTwoOperator_specializes` — at `q = 1`, `x = M²` the homogeneous part is
  `−(M − 1)³(M + 1)³(M² + 1)² · A_{5₂}(L, M)` with
  `A_{5₂}(L,M) = L³ + (M¹⁰ − M⁸ + 2M⁴ + 2M² − 1)L²
    − (M¹⁴ − 2M¹² − 2M¹⁰ + M⁶ − M⁴)L + M¹⁴`, the A-polynomial of `5₂`
  (Cooper–Culler–Gillet–Long–Shalen tables, up to `L ↔ L⁻¹`): the AJ property.

## What this does *not* do

A linear recursion fixes its formal solutions only up to a factor `c(ħ)` that
does not depend on the colour, so it cannot pin the Ohtsuki coefficients `κ_i`
of `⟨5₂⟩_N`; those are the normalisation of the formal solution at `u = 0`. The
recursion is the input for the `u`-dependence; `κ_i` need the saddle-point
(formal Gaussian) expansion. That the tower is the coloured Jones polynomial of the
diagram of `5₂` is `eval_cj_fiveTwo`, with `coloredJones52_eq_sum`, in `QOU/MassTheory/TwistKnotColouredJonesExamples`.

## Base ring (§7c)

`fiveTwoOperator_annihilates` holds at every unit `q` of every commutative ring. The telescope
clears denominators in a field, and the identity moves to the ring by
`LaurentAtUnit.atUnit_eq_of_field`. No `ℝ`, `ℂ`, ordering or limit.

-- Ref: [masbaum2003] Masbaum, Skein-theoretical derivation of some formulas of Habiro, Algebr. Geom. Topol. 3 (2003) 537-556.
-- Ref: [garoufalidis-sun2010] Garoufalidis, Sun, The non-commutative A-polynomial of twist knots, J. Knot Theory Ramifications 19 (2010) 1571-1595.
-/

namespace QOU.BraidKnot.AJFiveTwo

open Finset
open QOU.BraidKnot.AJFigureEight
open QOU.QBeta.HabiroTailStar

set_option linter.unusedSectionVars false

/-! ## The inner sum and its division-free recursion -/

section Inner

variable {R : Type*} [CommRing R]

/-- `twistS q c n = ∑_{k ≤ n} q^{k² + c k} [n,k]_q`. -/
def twistS (q : R) (c n : ℕ) : R :=
  ∑ k ∈ range (n + 1), q ^ (k * k + c * k) * gaussBinom q n k

/-- First Pascal rule, summed: `S_c(n+1) = S_{c+1}(n) + q^{c+1} S_{c+2}(n)`. -/
theorem twistS_succ_A (q : R) (c n : ℕ) :
    twistS q c (n + 1) = twistS q (c + 1) n + q ^ (c + 1) * twistS q (c + 2) n := by
  unfold twistS
  rw [Finset.sum_range_succ' _ (n + 1)]
  have h : ∀ k ∈ range (n + 1), q ^ ((k + 1) * (k + 1) + c * (k + 1)) * gaussBinom q (n + 1) (k + 1)
      = q ^ (c + 1) * (q ^ (k * k + (c + 2) * k) * gaussBinom q n k)
        + q ^ ((k + 1) * (k + 1) + (c + 1) * (k + 1)) * gaussBinom q n (k + 1) := by
    intro k _
    rw [gaussBinom_succ_succ]
    ring
  rw [Finset.sum_congr rfl h, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_range_succ (fun k => q ^ ((k + 1) * (k + 1) + (c + 1) * (k + 1)) *
      gaussBinom q n (k + 1)) n,
    gaussBinom_eq_zero_of_lt q (Nat.lt_succ_self n),
    Finset.sum_range_succ' (fun k => q ^ (k * k + (c + 1) * k) * gaussBinom q n k) n]
  simp
  ring

/-- Dual Pascal rule, summed: `S_c(n+1) = S_c(n) + q^{n+1+c} S_{c+1}(n)`. -/
theorem twistS_succ_B (q : R) (c n : ℕ) :
    twistS q c (n + 1) = twistS q c n + q ^ (n + 1 + c) * twistS q (c + 1) n := by
  unfold twistS
  rw [Finset.sum_range_succ' _ (n + 1)]
  have h0 : ∀ k ∈ range (n + 1), q ^ ((k + 1) * (k + 1) + c * (k + 1)) *
      gaussBinom q (n + 1) (k + 1)
      = q ^ (n + 1 + c) * (q ^ (k * k + (c + 1) * k) * gaussBinom q n k)
        + q ^ ((k + 1) * (k + 1) + c * (k + 1)) * gaussBinom q n (k + 1) := by
    intro k hk
    have hk' : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
    rw [gaussBinom_succ_succ', mul_add, ← mul_assoc, ← pow_add, ← mul_assoc, ← pow_add]
    congr 3
    zify [hk']
    ring
  rw [Finset.sum_congr rfl h0, Finset.sum_add_distrib, ← Finset.mul_sum]
  rw [Finset.sum_range_succ' (fun k => q ^ (k * k + c * k) * gaussBinom q n k) n,
    Finset.sum_range_succ (fun k => q ^ ((k + 1) * (k + 1) + c * (k + 1)) *
      gaussBinom q n (k + 1)) n,
    gaussBinom_eq_zero_of_lt q (Nat.lt_succ_self n)]
  simp
  ring

/-- The `5₂` Masbaum coefficient `u_n = ∑_{k ≤ n} q^{k²+k} [n,k]_q`. -/
def masbaumU (q : R) (n : ℕ) : R := twistS q 1 n

/-- **The inner recursion, division-free.**
`u_{n+2} = (1 + q − q^{n+2} + q^{2n+4}) u_{n+1} − q (1 − q^{n+1}) u_n`. -/
theorem masbaumU_rec (q : R) (n : ℕ) :
    masbaumU q (n + 2) = (1 + q - q ^ (n + 2) + q ^ (2 * n + 4)) * masbaumU q (n + 1)
      - q * (1 - q ^ (n + 1)) * masbaumU q n := by
  unfold masbaumU
  have e1 : twistS q 1 (n + 2) = twistS q 1 (n + 1) + q ^ (n + 3) * twistS q 2 (n + 1) := by
    rw [twistS_succ_B]
  have e2 : twistS q 2 (n + 1) = twistS q 2 n + q ^ (n + 3) * twistS q 3 n := by
    rw [twistS_succ_B]
  have e3 : twistS q 1 (n + 1) = twistS q 2 n + q ^ 2 * twistS q 3 n := by
    rw [twistS_succ_A]
  have e4 : twistS q 1 (n + 1) = twistS q 1 n + q ^ (n + 2) * twistS q 2 n := by
    rw [twistS_succ_B]
  linear_combination e1 + q ^ (n + 3) * e2 - q ^ (2 * n + 4) * e3 - (q - q ^ (n + 2)) * e4

end Inner

/-! ## The tower -/

section Tower

variable {K : Type*} [CommRing K]

/-- `h_n = q^n u_n`, the `5₂` cyclotomic coefficient in Masbaum's normalisation. -/
def masbaumH (q : K) (n : ℕ) : K := q ^ n * masbaumU q n

/-- The recursion for `h`, division-free. -/
theorem masbaumH_rec (q : K) (n : ℕ) :
    masbaumH q (n + 2) = q * (1 + q - q ^ (n + 2) + q ^ (2 * n + 4)) * masbaumH q (n + 1)
      - q ^ 3 * (1 - q ^ (n + 1)) * masbaumH q n := by
  unfold masbaumH; rw [masbaumU_rec]; ring

theorem masbaumH_zero (q : K) : masbaumH q 0 = 1 := by
  simp [masbaumH, masbaumU, twistS]

theorem masbaumH_one (q : K) : masbaumH q 1 = q * (1 + q ^ 2) := by
  simp [masbaumH, masbaumU, twistS, Finset.sum_range_succ, gaussBinom_self]

/-- The colour product `∏_{j=1}^{n} (1 − y q^j)(1 − y⁻¹ q^j) = (yq;q)_n (y⁻¹q;q)_n`. -/
noncomputable def colourQ (q y : K) (n : ℕ) : K :=
  ∏ j ∈ range n, ((1 - y * q ^ (j + 1)) * (1 - Ring.inverse y * q ^ (j + 1)))

theorem colourQ_succ (q y : K) (n : ℕ) :
    colourQ q y (n + 1) = colourQ q y n * ((1 - y * q ^ (n + 1)) * (1 - Ring.inverse y * q ^ (n + 1))) := by
  unfold colourQ; rw [Finset.prod_range_succ]

/-- `colourQ q (q^M) n = 0` once `n ≥ M ≥ 1`: the `j = M` factor is `1 − q^{−M} q^M`. -/
theorem colourQ_pow_eq_zero {q : K} (hq : IsUnit q) {M n : ℕ} (hM : 1 ≤ M) (hn : M ≤ n) :
    colourQ q (q ^ M) n = 0 := by
  unfold colourQ
  refine Finset.prod_eq_zero (i := M - 1) (Finset.mem_range.mpr (by omega)) ?_
  have h1 : M - 1 + 1 = M := by omega
  rw [h1, Ring.inverse_mul_cancel _ (hq.pow M), sub_self, mul_zero]

/-- **The coloured Jones tower of `5₂`** (Masbaum's cyclotomic form, `J_1 = 1`):
`J_N = ∑_{n<N} h_n (q^{N+1};q)_n (q^{1−N};q)_n`. -/
noncomputable def coloredJones52 (q : K) (N : ℕ) : K :=
  ∑ n ∈ range N, masbaumH q n * colourQ q (q ^ N) n

/-- The tower with `q⁻¹ ^ N` in place of `(q ^ N)⁻¹`. -/
theorem coloredJones52_eq_sum (q : K) (N : ℕ) :
    coloredJones52 q N = ∑ n ∈ range N, q ^ n * masbaumU q n
      * ∏ j ∈ range n, ((1 - q ^ N * q ^ (j + 1)) * (1 - Ring.inverse q ^ N * q ^ (j + 1))) := by
  simp only [coloredJones52, masbaumH, colourQ, Ring.inverse_pow]

/-! ## The operator -/

/-- Coefficients of the `5₂` annihilator (`j, q, m = q^N`). -/
def fiveTwoCoeff : ℕ → K → K → K
  | 0, q, m => -m ^ 7 * q ^ 9 * (m - 1) * (m * q ^ 2 - 1) * (m * q ^ 2 + 1) * (m ^ 2 * q ^ 5 - 1)
  | 1, q, m => m ^ 2 * q ^ 5 * (m * q - 1) ^ 2 * (m * q + 1) * (m ^ 2 * q ^ 5 - 1)
      * (m ^ 5 * q ^ 6 - 2 * m ^ 4 * q ^ 5 - m ^ 3 * q ^ 5 - m ^ 3 * q ^ 2 + m ^ 2 * q ^ 4
        - m ^ 2 * q ^ 3 - m ^ 2 * q ^ 2 + m ^ 2 * q + m * q - 1)
  | 2, q, m => -q * (m * q ^ 2 - 1) ^ 2 * (m * q ^ 2 + 1) * (m ^ 2 * q - 1)
      * (m ^ 5 * q ^ 9 - m ^ 4 * q ^ 7 - m ^ 3 * q ^ 7 + m ^ 3 * q ^ 6 + m ^ 3 * q ^ 5
        - m ^ 3 * q ^ 4 + m ^ 2 * q ^ 5 + m ^ 2 * q ^ 2 + 2 * m * q ^ 2 - 1)
  | 3, q, m => -(m * q - 1) * (m * q + 1) * (m * q ^ 3 - 1) * (m ^ 2 * q - 1)
  | _ + 4, _, _ => 0

/-- Inhomogeneous part of the `5₂` annihilator. -/
def fiveTwoRhs (q m : K) : K :=
  -(m ^ 2 * q ^ 4 * (m * q + 1) * (m * q ^ 2 + 1) * (m ^ 2 * q - 1) * (m ^ 2 * q ^ 3 - 1)
    * (m ^ 2 * q ^ 5 - 1))

/-- The explicit order-3 annihilator of the `5₂` tower. -/
def fiveTwoOperator : QDifferenceOperator K where
  order := 3
  coeff := fiveTwoCoeff
  rhs := fiveTwoRhs

/-- The top coefficient is `1` at `m = 0`, so the operator is nontrivial at every `q`. -/
theorem fiveTwoOperator_nontrivial [Nontrivial K] (q : K) : NontrivialAt (fiveTwoOperator (K := K)) q :=
  ⟨0, by simp [fiveTwoOperator, fiveTwoCoeff]⟩

/-- The A-polynomial of `5₂` (CCGLS, up to `L ↔ L⁻¹`). -/
def aPolyFiveTwo (L M : K) : K :=
  L ^ 3 + (M ^ 10 - M ^ 8 + 2 * M ^ 4 + 2 * M ^ 2 - 1) * L ^ 2
    - (M ^ 14 - 2 * M ^ 12 - 2 * M ^ 10 + M ^ 6 - M ^ 4) * L + M ^ 14

/-- **AJ at `q = 1`**: the homogeneous part specialises to the A-polynomial of `5₂`
times `−(M − 1)³(M + 1)³(M² + 1)²`. -/
theorem fiveTwoOperator_specializes (L M : K) :
    fiveTwoCoeff 3 1 (M ^ 2) * L ^ 3 + fiveTwoCoeff 2 1 (M ^ 2) * L ^ 2
      + fiveTwoCoeff 1 1 (M ^ 2) * L + fiveTwoCoeff 0 1 (M ^ 2)
      = -((M - 1) ^ 3 * (M + 1) ^ 3 * (M ^ 2 + 1) ^ 2) * aPolyFiveTwo L M := by
  simp only [fiveTwoCoeff, aPolyFiveTwo]
  ring

end Tower

section Tower

variable {K : Type*} [Field K]

/-! ## The certificate -/

/-- The Laurent-polynomial part of the certificate. `X` stands for `q^n`. -/
def certW (q x X h0 h1 : K) : K :=
  q * ((q * x + 1) * (q * x ^ 2 - 1) * (q ^ 2 * x + 1) * (q ^ 3 * x ^ 2 - 1) * (q ^ 5 * x ^ 2 - 1))
    * ((-X ^ 4 * q ^ 3 * x + X ^ 3 * q ^ 5 * x ^ 2 + X ^ 3 * q ^ 2 * x + X ^ 3 * q ^ 2
        - X ^ 2 * q ^ 4 * x ^ 2 - X ^ 2 * q ^ 4 * x - X ^ 2 * q ^ 2 * x - X ^ 2 * q * x - X ^ 2 * q
        + X * q ^ 4 * x ^ 2 + X * q ^ 3 * x ^ 2 + X * q ^ 3 * x + X * q + X - q ^ 2 * x) * h0 / X ^ 2
      - (q ^ 2 * x - X) * (q * x * X - 1) * h1 / (q * X ^ 2))

/-- The product part `R_n = ∏_{j<n} (1 − x⁻¹ q^{j−2})(1 − x q^{j+1})`. -/
def certR (q x : K) (n : ℕ) : K :=
  ∏ j ∈ range n, ((1 - x⁻¹ * q ^ j / q ^ 2) * (1 - x * q ^ (j + 1)))

theorem certR_succ (q x : K) (n : ℕ) :
    certR q x (n + 1) = certR q x n * ((1 - x⁻¹ * q ^ n / q ^ 2) * (1 - x * q ^ (n + 1))) := by
  unfold certR; rw [Finset.prod_range_succ]

/-- The telescoping certificate `G(n) = x · R_n · W(x, qⁿ, hₙ, h_{n+1})`. -/
def certG (q x : K) (n : ℕ) : K :=
  x * certR q x n * certW q x (q ^ n) (masbaumH q n) (masbaumH q (n + 1))

/-- `G` vanishes at the top of the tower: `R_{N+3}(q^N)` contains `1 − q^{−N} q^{N}`. -/
theorem certG_top {q : K} (hq : q ≠ 0) (N : ℕ) : certG q (q ^ N) (N + 3) = 0 := by
  have hR : certR q (q ^ N) (N + 3) = 0 := by
    unfold certR
    refine Finset.prod_eq_zero (i := N + 2) (Finset.mem_range.mpr (by omega)) ?_
    have : (q ^ N)⁻¹ * q ^ (N + 2) / q ^ 2 = 1 := by
      rw [mul_div_assoc, pow_add, mul_div_cancel_right₀ _ (pow_ne_zero 2 hq),
        inv_mul_cancel₀ (pow_ne_zero N hq)]
    rw [this, sub_self, zero_mul]
  simp [certG, hR]

/-- `G(0) = −rhs`. -/
theorem certG_zero {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) : certG q x 0 = -fiveTwoRhs q x := by
  simp only [certG, certR, Finset.range_zero, Finset.prod_empty, pow_zero, zero_add,
    masbaumH_zero, masbaumH_one, certW, fiveTwoRhs]
  try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
  · linear_combination (-q*x*(q^2 + 1)*(q*x - 1)*(q*x + 1)*(q*x^2 - 1)*(q^2*x - 1)*(q^2*x
      + 1)*(q^3*x^2 - 1)*(q^5*x^2 - 1)) * (mul_inv_cancel₀ hq)

/-! ### Local identity -/

/-- The core products shared by all four colour shifts at `n = m + 3`. -/
def coreP (q x : K) (m : ℕ) : K := ∏ j ∈ range m, (1 - x * q ^ (j + 4))
def coreM (q x : K) (m : ℕ) : K := ∏ j ∈ range m, (1 - x⁻¹ * q ^ (j + 1))

theorem coreP_succ (q x : K) (m : ℕ) : coreP q x (m + 1) = coreP q x m * (1 - x * q ^ (m + 4)) := by
  unfold coreP; rw [Finset.prod_range_succ]
theorem coreM_succ (q x : K) (m : ℕ) : coreM q x (m + 1) = coreM q x m * (1 - x⁻¹ * q ^ (m + 1)) := by
  unfold coreM; rw [Finset.prod_range_succ]

theorem colourQ_core0 (q x : K) (m : ℕ) :
    colourQ q x (m + 3) = (1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3) * coreP q x m
      * coreM q x m * ((1 - x⁻¹ * q ^ (m + 1)) * (1 - x⁻¹ * q ^ (m + 2)) * (1 - x⁻¹ * q ^ (m + 3))) := by
  induction m with
  | zero => simp [colourQ, Ring.inverse_eq_inv', coreP, coreM, Finset.prod_range_succ]; ring
  | succ m ih =>
    rw [show m + 1 + 3 = (m + 3) + 1 by ring, colourQ_succ, Ring.inverse_eq_inv', ih, coreP_succ, coreM_succ]
    ring

theorem colourQ_core1 {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (m : ℕ) :
    colourQ q (q * x) (m + 3) = (1 - x * q ^ 2) * (1 - x * q ^ 3) * (1 - x⁻¹) * coreP q x m
      * coreM q x m * ((1 - x * q ^ (m + 4)) * (1 - x⁻¹ * q ^ (m + 1)) * (1 - x⁻¹ * q ^ (m + 2))) := by
  induction m with
  | zero =>
    simp [colourQ, Ring.inverse_eq_inv', coreP, coreM, Finset.prod_range_succ]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    · linear_combination (-x⁻¹*(q^2*x - 1)*(q^3*x - 1)*(q^4*x - 1)*(q^7*x*q⁻¹^4*x⁻¹^2
        - q^7*q⁻¹^4*x⁻¹ + q^6*x*q⁻¹^4*x⁻¹^2
        + q^6*x*q⁻¹^3*x⁻¹^2 - q^6*q⁻¹^4*x⁻¹ - q^6*q⁻¹^3*x⁻¹ - q^5*x^2*q⁻¹^3*x⁻¹^2
        + q^5*x*q⁻¹^4*x⁻¹^2 + q^5*x*q⁻¹^3*x⁻¹^2 - q^5*q⁻¹^4*x⁻¹ - q^5*q⁻¹^3*x⁻¹
        + q^5*q⁻¹^3 - q^5*q⁻¹^2*x⁻¹^2 - q^4*x^2*q⁻¹^3*x⁻¹^2 + q^4*x*q⁻¹^3*x⁻¹^2 - q^4*q⁻¹^3*x⁻¹
        + q^4*q⁻¹^3 - q^4*q⁻¹*x⁻¹^2 + q^4*q⁻¹*x⁻¹ - q^3*x^2*q⁻¹^3*x⁻¹^2 + q^3*q⁻¹^3
        + q^3*q⁻¹*x⁻¹ - q^3*x⁻¹^2 + q^3*x⁻¹ + q^2*q⁻¹*x⁻¹ + q^2*x⁻¹ - q^2
        + q*x⁻¹ - q - 1)) * (mul_inv_cancel₀ hq)
        + (q^3*q⁻¹^3*x⁻¹*(q*q⁻¹ - 1)*(q^2*x - 1)*(q^3*x - 1)*(q^4*x - 1)*(q^2 + q
        + 1)*(q^2*q⁻¹*x⁻¹ + q*x⁻¹ - x*x⁻¹ - 1)) * (mul_inv_cancel₀ hx)
  | succ m ih =>
    rw [show m + 1 + 3 = (m + 3) + 1 by ring, colourQ_succ, Ring.inverse_eq_inv', ih, coreP_succ, coreM_succ]
    simp only [pow_add, pow_succ, pow_zero, one_mul, div_eq_mul_inv, mul_inv, ← inv_pow]
    clear ih
    generalize coreP q x m = P
    generalize coreM q x m = M
    generalize q ^ m = Q
    · linear_combination (-q^3*P*M*Q*x⁻¹*(q^2*x - 1)*(q^3*x - 1)*(q^4*x*Q - 1)*(q^5*x*Q
        - 1)*(q^4*x*Q^2*q⁻¹*x⁻¹^3 - q^4*Q^2*q⁻¹*x⁻¹^2 - q^3*x^2*Q*q⁻¹*x⁻¹^3
        + q^3*x*Q*q⁻¹*x⁻¹^3 - q^3*Q^2*x⁻¹^3 + q^3*Q^2*x⁻¹^2 - q^3*Q*q⁻¹*x⁻¹^2
        + q^3*Q*q⁻¹*x⁻¹ - q^2*x^2*Q*q⁻¹*x⁻¹^3 + q^2*x*Q*q⁻¹*x⁻¹^3 - q^2*Q*q⁻¹*x⁻¹^2
        + q^2*Q*q⁻¹*x⁻¹ + q^2*Q*x⁻¹^2 - q^2*Q*x⁻¹ + q*x^3*q⁻¹*x⁻¹^3 - q*x^2*q⁻¹*x⁻¹^3
        + q*Q*x⁻¹^2 - q*Q*x⁻¹ + q*q⁻¹*x⁻¹ - q*q⁻¹ - x⁻¹ + 1)) * (mul_inv_cancel₀ hq)
        + (q^4*P*M*Q*q⁻¹*x⁻¹*(q*q⁻¹ - 1)*(q^2*x - 1)*(q^3*x - 1)*(q^4*x*Q - 1)*(q^5*x*Q
        - 1)*(q^3*Q^2*x⁻¹^2 - q^2*x*Q*x⁻¹^2 + q^2*Q*x⁻¹^2 - q^2*Q*x⁻¹ - q*x*Q*x⁻¹^2
        + q*Q*x⁻¹^2 - q*Q*x⁻¹ + x^2*x⁻¹^2 - x*x⁻¹^2 + x*x⁻¹ - x⁻¹ + 1)) * (mul_inv_cancel₀ hx)

theorem colourQ_core2 {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (m : ℕ) :
    colourQ q (q ^ 2 * x) (m + 3) = (1 - x * q ^ 3) * (1 - x⁻¹ / q) * (1 - x⁻¹) * coreP q x m
      * coreM q x m * ((1 - x * q ^ (m + 4)) * (1 - x * q ^ (m + 5)) * (1 - x⁻¹ * q ^ (m + 1))) := by
  induction m with
  | zero =>
    simp [colourQ, Ring.inverse_eq_inv', coreP, coreM, Finset.prod_range_succ]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    · linear_combination (-x⁻¹*(q^3*x - 1)*(q^4*x - 1)*(q^5*x - 1)*(q^10*x*q⁻¹^9*x⁻¹^2
        - q^10*q⁻¹^9*x⁻¹ + q^9*x*q⁻¹^9*x⁻¹^2
        + q^9*x*q⁻¹^8*x⁻¹^2 - q^9*q⁻¹^9*x⁻¹ - q^9*q⁻¹^8*x⁻¹ - q^8*x^2*q⁻¹^7*x⁻¹^2
        + q^8*x*q⁻¹^9*x⁻¹^2 + q^8*x*q⁻¹^8*x⁻¹^2
        + q^8*x*q⁻¹^7*x⁻¹^2 - q^8*q⁻¹^9*x⁻¹ - q^8*q⁻¹^8*x⁻¹ - q^8*q⁻¹^7*x⁻¹
        + q^8*q⁻¹^7 - q^7*x^2*q⁻¹^7*x⁻¹^2 - q^7*x^2*q⁻¹^6*x⁻¹^2 + q^7*x*q⁻¹^8*x⁻¹^2
        + q^7*x*q⁻¹^7*x⁻¹^2 + q^7*x*q⁻¹^6*x⁻¹^2 - q^7*q⁻¹^8*x⁻¹ - q^7*q⁻¹^7*x⁻¹
        + q^7*q⁻¹^7 - q^7*q⁻¹^6*x⁻¹ + q^7*q⁻¹^6 - q^6*x^2*q⁻¹^7*x⁻¹^2 - q^6*x^2*q⁻¹^6*x⁻¹^2
        + q^6*x*q⁻¹^7*x⁻¹^2 - q^6*q⁻¹^7*x⁻¹ + q^6*q⁻¹^7
        + q^6*q⁻¹^6 - q^5*q⁻¹^5*x⁻¹^2 - q^4*q⁻¹^4*x⁻¹^2 + q^4*q⁻¹^3*x⁻¹ - q^3*q⁻¹^3*x⁻¹^2
        + q^3*q⁻¹^3*x⁻¹ + q^3*q⁻¹^2*x⁻¹ + q^2*q⁻¹^3*x⁻¹ - q^2*q⁻¹^2*x⁻¹^2 + q^2*q⁻¹^2*x⁻¹
        + q^2*q⁻¹*x⁻¹ - q^2*q⁻¹ + q*q⁻¹^2*x⁻¹ - q*q⁻¹*x⁻¹^2 + q*q⁻¹*x⁻¹ - q*q⁻¹ + q*x⁻¹ - q
        + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hq)
        + (q^6*q⁻¹^6*x⁻¹*(q*q⁻¹ - 1)*(q^3*x - 1)*(q^4*x - 1)*(q^5*x - 1)*(q^4*q⁻¹^3*x⁻¹
        + q^3*q⁻¹^3*x⁻¹ + q^3*q⁻¹^2*x⁻¹ - q^2*x*q⁻¹*x⁻¹ + q^2*q⁻¹^3*x⁻¹ + q^2*q⁻¹^2*x⁻¹
        + q^2*q⁻¹*x⁻¹ - q^2*q⁻¹ - q*x*q⁻¹*x⁻¹ - q*x*x⁻¹ + q*q⁻¹^2*x⁻¹ + q*q⁻¹*x⁻¹ - q*q⁻¹
        + q*x⁻¹ - q - x*q⁻¹*x⁻¹ - x*x⁻¹ + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hx)
  | succ m ih =>
    rw [show m + 1 + 3 = (m + 3) + 1 by ring, colourQ_succ, Ring.inverse_eq_inv', ih, coreP_succ, coreM_succ]
    simp only [pow_add, pow_succ, pow_zero, one_mul, div_eq_mul_inv, mul_inv, ← inv_pow]
    clear ih
    generalize coreP q x m = P
    generalize coreM q x m = M
    generalize q ^ m = Q
    · linear_combination (q^2*P*M*Q*x⁻¹*(q*q⁻¹
        + 1)*(q^3*x - 1)*(q^4*x*Q - 1)*(q^5*x*Q - 1)*(q^6*x*Q - 1)*(q^4*x^2*Q*q⁻¹^3*x⁻¹^3
        - q^4*x*Q*q⁻¹^4*x⁻¹^3 - q^4*x*Q*q⁻¹^3*x⁻¹^3 + q^4*Q*q⁻¹^4*x⁻¹^2
        + q^4*Q*q⁻¹^3*x⁻¹^2 - q^4*Q*q⁻¹^3*x⁻¹ - q^3*x^3*q⁻¹^3*x⁻¹^3 + q^3*x^2*q⁻¹^4*x⁻¹^3
        + q^3*x^2*q⁻¹^3*x⁻¹^3 - q^3*x*q⁻¹^4*x⁻¹^3
        + q^3*q⁻¹^4*x⁻¹^2 - q^3*q⁻¹^4*x⁻¹ - q^3*q⁻¹^3*x⁻¹ + q^3*q⁻¹^3
        + q*Q*q⁻¹*x⁻¹^3 - q*Q*q⁻¹*x⁻¹^2 - q*Q*x⁻¹^2 + q*Q*x⁻¹ - q⁻¹*x⁻¹^2 + q⁻¹*x⁻¹
        + x⁻¹ - 1)) * (mul_inv_cancel₀ hq) + (-q^5*P*M*Q*q⁻¹^3*x⁻¹*(q*q⁻¹ - 1)*(q*q⁻¹
        + 1)*(q^3*x - 1)*(q^4*x*Q - 1)*(q^5*x*Q - 1)*(q^6*x*Q - 1)*(q*x*Q*x⁻¹^2 - q*Q*q⁻¹*x⁻¹^2
        - q*Q*x⁻¹^2 + q*Q*x⁻¹ - x^2*x⁻¹^2 + x*q⁻¹*x⁻¹^2 + x*x⁻¹^2 - x*x⁻¹ - q⁻¹*x⁻¹^2 + q⁻¹*x⁻¹
        + x⁻¹ - 1)) * (mul_inv_cancel₀ hx)

theorem colourQ_core3 {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (m : ℕ) :
    colourQ q (q ^ 3 * x) (m + 3) = (1 - x⁻¹ / q ^ 2) * (1 - x⁻¹ / q) * (1 - x⁻¹) * coreP q x m
      * coreM q x m * ((1 - x * q ^ (m + 4)) * (1 - x * q ^ (m + 5)) * (1 - x * q ^ (m + 6))) := by
  induction m with
  | zero =>
    simp [colourQ, Ring.inverse_eq_inv', coreP, coreM, Finset.prod_range_succ]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    · linear_combination (-x⁻¹*(q^4*x - 1)*(q^5*x - 1)*(q^6*x - 1)*(q^13*x*q⁻¹^14*x⁻¹^2
        - q^13*q⁻¹^14*x⁻¹ + q^12*x*q⁻¹^14*x⁻¹^2
        + q^12*x*q⁻¹^13*x⁻¹^2 - q^12*q⁻¹^14*x⁻¹ - q^12*q⁻¹^13*x⁻¹ - q^11*x^2*q⁻¹^11*x⁻¹^2
        + q^11*x*q⁻¹^14*x⁻¹^2 + q^11*x*q⁻¹^13*x⁻¹^2
        + q^11*x*q⁻¹^12*x⁻¹^2 - q^11*q⁻¹^14*x⁻¹ - q^11*q⁻¹^13*x⁻¹ - q^11*q⁻¹^12*x⁻¹
        + q^11*q⁻¹^11 - q^10*x^2*q⁻¹^11*x⁻¹^2 - q^10*x^2*q⁻¹^10*x⁻¹^2 + q^10*x*q⁻¹^13*x⁻¹^2
        + q^10*x*q⁻¹^12*x⁻¹^2
        + q^10*x*q⁻¹^11*x⁻¹^2 - q^10*q⁻¹^13*x⁻¹ - q^10*q⁻¹^12*x⁻¹ - q^10*q⁻¹^11*x⁻¹ + q^10*q⁻¹^11
        + q^10*q⁻¹^10 - q^9*x^2*q⁻¹^11*x⁻¹^2 - q^9*x^2*q⁻¹^10*x⁻¹^2 - q^9*x^2*q⁻¹^9*x⁻¹^2
        + q^9*x*q⁻¹^12*x⁻¹^2 + q^9*x*q⁻¹^11*x⁻¹^2
        + q^9*x*q⁻¹^10*x⁻¹^2 - q^9*q⁻¹^12*x⁻¹ - q^9*q⁻¹^11*x⁻¹ + q^9*q⁻¹^11 - q^9*q⁻¹^10*x⁻¹
        + q^9*q⁻¹^10 + q^9*q⁻¹^9 - q^5*q⁻¹^8*x⁻¹^2 - q^4*q⁻¹^7*x⁻¹^2
        + q^4*q⁻¹^5*x⁻¹ - q^3*q⁻¹^6*x⁻¹^2 + q^3*q⁻¹^5*x⁻¹ + q^3*q⁻¹^4*x⁻¹ - q^2*q⁻¹^5*x⁻¹^2
        + q^2*q⁻¹^5*x⁻¹ + q^2*q⁻¹^4*x⁻¹ + q^2*q⁻¹^3*x⁻¹ - q^2*q⁻¹^2 - q*q⁻¹^4*x⁻¹^2 + q*q⁻¹^4*x⁻¹
        + q*q⁻¹^3*x⁻¹ + q*q⁻¹^2*x⁻¹ - q*q⁻¹^2 - q*q⁻¹ - q⁻¹^3*x⁻¹^2 + q⁻¹^3*x⁻¹
        + q⁻¹^2*x⁻¹ - q⁻¹^2 + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hq)
        + (q^9*q⁻¹^9*x⁻¹*(q*q⁻¹ - 1)*(q^4*x - 1)*(q^5*x - 1)*(q^6*x - 1)*(q^4*q⁻¹^5*x⁻¹
        + q^3*q⁻¹^5*x⁻¹ + q^3*q⁻¹^4*x⁻¹ - q^2*x*q⁻¹^2*x⁻¹ + q^2*q⁻¹^5*x⁻¹ + q^2*q⁻¹^4*x⁻¹
        + q^2*q⁻¹^3*x⁻¹ - q^2*q⁻¹^2 - q*x*q⁻¹^2*x⁻¹ - q*x*q⁻¹*x⁻¹ + q*q⁻¹^4*x⁻¹ + q*q⁻¹^3*x⁻¹
        + q*q⁻¹^2*x⁻¹ - q*q⁻¹^2 - q*q⁻¹ - x*q⁻¹^2*x⁻¹ - x*q⁻¹*x⁻¹ - x*x⁻¹ + q⁻¹^3*x⁻¹
        + q⁻¹^2*x⁻¹ - q⁻¹^2 + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hx)
  | succ m ih =>
    rw [show m + 1 + 3 = (m + 3) + 1 by ring, colourQ_succ, Ring.inverse_eq_inv', ih, coreP_succ, coreM_succ]
    simp only [pow_add, pow_succ, pow_zero, one_mul, div_eq_mul_inv, mul_inv, ← inv_pow]
    clear ih
    generalize coreP q x m = P
    generalize coreM q x m = M
    generalize q ^ m = Q
    · linear_combination (-q*P*M*Q*x⁻¹*(q^4*x*Q - 1)*(q^5*x*Q - 1)*(q^6*x*Q - 1)*(q^7*x*Q
        - 1)*(q^2*q⁻¹^2 + q*q⁻¹
        + 1)*(q^6*x^3*q⁻¹^6*x⁻¹^3 - q^6*x^2*q⁻¹^8*x⁻¹^3 - q^6*x^2*q⁻¹^7*x⁻¹^3
        - q^6*x^2*q⁻¹^6*x⁻¹^3 + q^6*x*q⁻¹^9*x⁻¹^3 + q^6*x*q⁻¹^8*x⁻¹^3
        + q^6*x*q⁻¹^7*x⁻¹^3 - q^6*q⁻¹^9*x⁻¹^2 - q^6*q⁻¹^8*x⁻¹^2 + q^6*q⁻¹^8*x⁻¹ - q^6*q⁻¹^7*x⁻¹^2
        + q^6*q⁻¹^7*x⁻¹ + q^6*q⁻¹^6*x⁻¹ - q^6*q⁻¹^6 - q⁻¹^3*x⁻¹^3 + q⁻¹^3*x⁻¹^2
        + q⁻¹^2*x⁻¹^2 - q⁻¹^2*x⁻¹ + q⁻¹*x⁻¹^2 - q⁻¹*x⁻¹ - x⁻¹ + 1)) * (mul_inv_cancel₀ hq)
        + (q^7*P*M*Q*q⁻¹^6*x⁻¹*(q*q⁻¹ - 1)*(q^4*x*Q - 1)*(q^5*x*Q - 1)*(q^6*x*Q - 1)*(q^7*x*Q
        - 1)*(q^2*q⁻¹^2 + q*q⁻¹ + 1)*(x^2*x⁻¹^2 - x*q⁻¹^2*x⁻¹^2 - x*q⁻¹*x⁻¹^2 - x*x⁻¹^2 + x*x⁻¹
        + q⁻¹^3*x⁻¹^2 + q⁻¹^2*x⁻¹^2 - q⁻¹^2*x⁻¹ + q⁻¹*x⁻¹^2 - q⁻¹*x⁻¹ - x⁻¹
        + 1)) * (mul_inv_cancel₀ hx)

theorem certR_core {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (m : ℕ) :
    certR q x (m + 3) = (1 - x⁻¹ / q ^ 2) * (1 - x⁻¹ / q) * (1 - x⁻¹)
      * ((1 - x * q) * (1 - x * q ^ 2) * (1 - x * q ^ 3)) * coreP q x m * coreM q x m := by
  induction m with
  | zero =>
    simp [certR, coreP, coreM, Finset.prod_range_succ]
    try simp only [div_eq_mul_inv, mul_inv, ← inv_pow]
    · linear_combination (-x⁻¹*(q*x - 1)*(q^2*x - 1)*(q^3*x - 1)*(q^8*x*q⁻¹^9*x⁻¹^2
        - q^8*q⁻¹^9*x⁻¹ - q^7*x^2*q⁻¹^7*x⁻¹^2 + q^7*x*q⁻¹^9*x⁻¹^2
        + q^7*x*q⁻¹^8*x⁻¹^2 - q^7*q⁻¹^9*x⁻¹ - q^7*q⁻¹^8*x⁻¹
        + q^7*q⁻¹^7 - q^6*x^2*q⁻¹^7*x⁻¹^2 - q^6*x^2*q⁻¹^6*x⁻¹^2 + q^6*x*q⁻¹^9*x⁻¹^2
        + q^6*x*q⁻¹^8*x⁻¹^2 + q^6*x*q⁻¹^7*x⁻¹^2 - q^6*q⁻¹^9*x⁻¹ - q^6*q⁻¹^8*x⁻¹ - q^6*q⁻¹^7*x⁻¹
        + q^6*q⁻¹^7 + q^6*q⁻¹^6 - q^2*q⁻¹^5*x⁻¹^2 + q^2*q⁻¹^3*x⁻¹ - q*q⁻¹^4*x⁻¹^2 + q*q⁻¹^3*x⁻¹
        + q*q⁻¹^2*x⁻¹ - q*q⁻¹ - q⁻¹^3*x⁻¹^2 + q⁻¹^3*x⁻¹ + q⁻¹^2*x⁻¹
        + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hq)
        + (q^6*q⁻¹^6*x⁻¹*(q*x - 1)*(q*q⁻¹ - 1)*(q^2*x - 1)*(q^3*x - 1)*(q^2*q⁻¹^3*x⁻¹
        - q*x*q⁻¹*x⁻¹ + q*q⁻¹^3*x⁻¹ + q*q⁻¹^2*x⁻¹ - q*q⁻¹ - x*q⁻¹*x⁻¹ - x*x⁻¹ + q⁻¹^3*x⁻¹
        + q⁻¹^2*x⁻¹ + q⁻¹*x⁻¹ - q⁻¹ - 1)) * (mul_inv_cancel₀ hx)
  | succ m ih =>
    rw [show m + 1 + 3 = (m + 3) + 1 by ring, certR_succ, ih, coreP_succ, coreM_succ]
    rw [show x⁻¹ * q ^ (m + 3) / q ^ 2 = x⁻¹ * q ^ (m + 1) by
      rw [mul_div_assoc, show m + 3 = (m + 1) + 2 by ring, pow_add,
        mul_div_cancel_right₀ _ (pow_ne_zero 2 hq)]]
    ring

/-- The four colour shifts weighted by the operator — the summand of the telescope. -/
noncomputable def fiveTwoSummand (q x : K) (n : ℕ) : K :=
  fiveTwoCoeff 0 q x * (masbaumH q n * colourQ q x n)
    + fiveTwoCoeff 1 q x * (masbaumH q n * colourQ q (q * x) n)
    + fiveTwoCoeff 2 q x * (masbaumH q n * colourQ q (q ^ 2 * x) n)
    + fiveTwoCoeff 3 q x * (masbaumH q n * colourQ q (q ^ 3 * x) n)

set_option maxHeartbeats 8000000 in
/-- **Local identity, bulk (`n ≥ 3`).** After the shared core products are factored
out this is one Laurent-polynomial identity in `q, x, qⁿ, hₙ, h_{n+1}`. -/
theorem local_step_bulk {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (m : ℕ) :
    fiveTwoSummand q x (m + 3) = certG q x (m + 3 + 1) - certG q x (m + 3) := by
  unfold fiveTwoSummand certG
  rw [colourQ_core0, colourQ_core1 hq hx, colourQ_core2 hq hx, colourQ_core3 hq hx,
    certR_succ, certR_core hq hx, show m + 3 + 1 + 1 = (m + 3) + 2 by ring, masbaumH_rec q (m + 3)]
  generalize coreP q x m = P
  generalize coreM q x m = M
  generalize masbaumH q (m + 3) = h0
  generalize masbaumH q (m + 3 + 1) = h1
  simp only [fiveTwoCoeff, certW]
  field_simp
  ring

set_option maxHeartbeats 8000000 in
/-- **Local identity, boundary (`n = 0, 1, 2`).** -/
theorem local_step_low {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (n : ℕ) (hn : n < 3) :
    fiveTwoSummand q x n = certG q x (n + 1) - certG q x n := by
  unfold fiveTwoSummand certG
  rw [masbaumH_rec q n]
  generalize masbaumH q n = h0
  generalize masbaumH q (n + 1) = h1
  interval_cases n <;>
  · simp only [colourQ, Ring.inverse_eq_inv', certR, Finset.prod_range_succ, Finset.prod_range_zero, fiveTwoCoeff, certW,
      mul_inv, one_mul, pow_zero, zero_add, mul_one, pow_one]
    field_simp
    ring

theorem local_step {q x : K} (hq : q ≠ 0) (hx : x ≠ 0) (n : ℕ) :
    fiveTwoSummand q x n = certG q x (n + 1) - certG q x n := by
  rcases Nat.lt_or_ge n 3 with h | h
  · exact local_step_low hq hx n h
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' h
    exact local_step_bulk hq hx m

/-! ## The annihilation theorem -/

/-- Past the colour, the tower's terms vanish, so the sum may be extended. -/
theorem coloredJones52_eq_extended {q : K} (hq : q ≠ 0) {M L : ℕ} (hM : 1 ≤ M) (hL : M ≤ L) :
    coloredJones52 q M = ∑ n ∈ range L, masbaumH q n * colourQ q (q ^ M) n := by
  unfold coloredJones52
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hL
  rw [Finset.sum_range_add]
  have : ∀ k ∈ range d, masbaumH q (M + k) * colourQ q (q ^ M) (M + k) = 0 := by
    intro k _
    rw [colourQ_pow_eq_zero hq.isUnit hM (by omega), mul_zero]
  rw [Finset.sum_eq_zero this, add_zero]

/-- **The `5₂` coloured Jones tower satisfies the order-3 recursion at every `q ≠ 0`**,
roots of unity included, for every colour `N ≥ 0`:

    ∑_{j=0}^{3} a_j(q, q^N) · J_{N+j}(q) = rhs(q, q^N). -/
theorem fiveTwoOperator_annihilates_field {q : K} (hq : q ≠ 0) :
    Annihilates (fiveTwoOperator (K := K)) q (coloredJones52 q) := by
  intro N
  show ∑ j ∈ range (3 + 1), fiveTwoCoeff j q (q ^ N) * coloredJones52 q (N + j)
    = fiveTwoRhs q (q ^ N)
  have hx : q ^ N ≠ 0 := pow_ne_zero _ hq
  set x := q ^ N with hxdef
  have h0 : fiveTwoCoeff 0 q x * coloredJones52 q (N + 0)
      = fiveTwoCoeff 0 q x * ∑ n ∈ range (N + 3), masbaumH q n * colourQ q x n := by
    rcases Nat.eq_zero_or_pos N with hN | hN
    · subst hN; simp [hxdef, fiveTwoCoeff]
    · rw [add_zero, coloredJones52_eq_extended hq hN (L := N + 3) (by omega)]
  have hshift : ∀ i : ℕ, 1 ≤ N + i → i ≤ 3 →
      coloredJones52 q (N + i) = ∑ n ∈ range (N + 3), masbaumH q n * colourQ q (q ^ i * x) n := by
    intro i h1 h3
    rw [coloredJones52_eq_extended hq h1 (L := N + 3) (by omega), hxdef, ← pow_add, add_comm i N]
  have h1 := hshift 1 (by omega) (by omega)
  have h2 := hshift 2 (by omega) (by omega)
  have h3 := hshift 3 (by omega) (by omega)
  rw [pow_one] at h1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  rw [h0, h1, h2, h3]
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  have hloc : ∀ n ∈ range (N + 3),
      fiveTwoCoeff 0 q x * (masbaumH q n * colourQ q x n)
        + fiveTwoCoeff 1 q x * (masbaumH q n * colourQ q (q * x) n)
        + fiveTwoCoeff 2 q x * (masbaumH q n * colourQ q (q ^ 2 * x) n)
        + fiveTwoCoeff 3 q x * (masbaumH q n * colourQ q (q ^ 3 * x) n)
      = certG q x (n + 1) - certG q x n := fun n _ => local_step hq hx n
  rw [Finset.sum_congr rfl hloc, Finset.sum_range_sub, hxdef, certG_top hq N,
    certG_zero hq hx]
  ring

end Tower

/-! ## From the field to every commutative ring -/

section Ring

open LaurentPolynomial LaurentAtUnit

variable {A B : Type*} [CommRing A] [CommRing B]

theorem map_masbaumH (f : A →+* B) (q : A) (n : ℕ) : f (masbaumH q n) = masbaumH (f q) n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [masbaumH_zero]
  | one => simp [masbaumH_one]
  | more n h0 h1 => simp only [masbaumH_rec, map_sub, map_mul, map_add, map_pow, map_one, h0, h1]

theorem map_coloredJones52 (f : A →+* B) {q : A} (hq : IsUnit q) (N : ℕ) :
    f (coloredJones52 q N) = coloredJones52 (f q) N := by
  simp only [coloredJones52, colourQ, map_sum, map_mul, map_prod, map_sub, map_one, map_pow,
    map_masbaumH, map_ringInverse_of_isUnit f (hq.pow N)]

theorem map_fiveTwoCoeff (f : A →+* B) (q m : A) (j : ℕ) :
    f (fiveTwoCoeff j q m) = fiveTwoCoeff j (f q) (f m) := by
  match j with
  | 0 | 1 | 2 | 3 =>
    simp only [fiveTwoCoeff, map_mul, map_neg, map_sub, map_add, map_pow, map_one, map_ofNat]
  | _ + 4 => simp only [fiveTwoCoeff, map_zero]

theorem map_fiveTwoRhs (f : A →+* B) (q m : A) : f (fiveTwoRhs q m) = fiveTwoRhs (f q) (f m) := by
  simp only [fiveTwoRhs, map_mul, map_neg, map_sub, map_add, map_pow, map_one]

theorem map_fiveTwo_sum (f : A →+* B) {q : A} (hq : IsUnit q) (N : ℕ) :
    f (∑ j ∈ range (3 + 1), fiveTwoCoeff j q (q ^ N) * coloredJones52 q (N + j))
      = ∑ j ∈ range (3 + 1), fiveTwoCoeff j (f q) (f q ^ N) * coloredJones52 (f q) (N + j) := by
  simp only [map_sum, map_mul, map_fiveTwoCoeff, map_coloredJones52 f hq, map_pow]

/-- **The explicit order-3 operator annihilates the coloured Jones tower of `5₂` at every unit
`q` of every commutative ring**, roots of unity included. -/
theorem fiveTwoOperator_annihilates {q : A} (hq : IsUnit q) :
    Annihilates (fiveTwoOperator (K := A)) q (coloredJones52 q) := by
  obtain ⟨u, rfl⟩ := hq
  intro N
  show ∑ j ∈ range (3 + 1), fiveTwoCoeff j (u : A) ((u : A) ^ N) * coloredJones52 (u : A) (N + j)
    = fiveTwoRhs (u : A) ((u : A) ^ N)
  have key := atUnit_eq_of_field
    (x := ∑ j ∈ range (3 + 1),
      fiveTwoCoeff j (T 1 : ℤ[T;T⁻¹]) (T 1 ^ N) * coloredJones52 (T 1) (N + j))
    (y := fiveTwoRhs (T 1) (T 1 ^ N))
    (by
      rw [map_fiveTwo_sum _ isUnit_T_one, map_fiveTwoRhs, map_pow]
      exact fiveTwoOperator_annihilates_field genericQ_ne_zero N) u
  rwa [map_fiveTwo_sum _ isUnit_T_one, map_fiveTwoRhs, map_pow, atUnit_T] at key

/-- `coloredJones52` is q-holonomic at every unit `q` of a nontrivial commutative ring, with an
explicit witness. -/
theorem coloredJones52_qholonomic [Nontrivial A] {q : A} (hq : IsUnit q) :
    IsQHolonomic q (coloredJones52 q) :=
  ⟨fiveTwoOperator, fiveTwoOperator_nontrivial q, fiveTwoOperator_annihilates hq⟩

end Ring

end QOU.BraidKnot.AJFiveTwo
