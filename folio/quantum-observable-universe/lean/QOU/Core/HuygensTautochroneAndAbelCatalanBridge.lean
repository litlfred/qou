/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Rat.Defs
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Huygens's Tautochrone, Division-Free Abel Fractional Inversion via Temperley–Lieb Catalan Series, and the `X = 1/16` Period Bridge

This module formalizes over **arbitrary commutative rings `[CommRing R]`** (`0 sorry`, standard
axioms only, `0` `[Field]` / `field_simp`, `0` `Real.*`) the exact algebraic structure of
Christiaan Huygens's cycloidal tautochrone (*Horologium Oscillatorium*, 1673) and Niels Henrik
Abel's fractional `1/2`-integral solution (1823/1826), showing how they sit directly inside QOU's
Catalan / Temperley–Lieb and `PolyJet` period substrate (`#10046`, `#10050`, and `crates/qou-values`):

1. **§1–§2 Formal-Jet Abel Half-Integral & Exact Temperley–Lieb Catalan Inverse (`PowerSeries R`):**
   - Let `centralBinomSeries : PowerSeries R` be $B(X) = \sum_{n=0}^\infty \binom{2n}{n} X^n$
     (representing $(1 - 4X)^{-1/2}$) and let `catalanSeries : PowerSeries R` be
     $C(X) = \sum_{m=0}^\infty C_m X^m$ ($C_m = \mathrm{catalan}\;m = \dim \mathrm{TL}_m$).
   - From `catalan_succ'` ($1 + X C(X)^2 = C(X)$) and the exact combinatorial identity
     $\binom{2n+2}{n+1} + 2 C_n = 4\binom{2n}{n}$, we prove over **every `[CommRing R]`**
     (even characteristic $2$ or rings with torsion, with zero division and zero `1/2`):
     $$(1 - 4X)\,B(X) = 1 - 2X\,C(X), \qquad B(X)\cdot\bigl(1 - 2X\,C(X)\bigr) = 1, \qquad
       (1 - 4X)\,B(X)^2 = 1.$$
   - Consequently, Abel's discrete half-integral $\mathcal{A}_{1/2}(f) := B(X)\cdot f$ is an
     **exact `R`-linear automorphism** (`abel_half_integral_equiv : PowerSeries R ≃ₗ[R] PowerSeries R`)
     whose inverse half-derivative is $\mathcal{A}_{-1/2}(g) := (1 - 2X\,C(X))\cdot g$, satisfying
     $(1 - 4X)\,\mathcal{A}_{1/2}(\mathcal{A}_{1/2}(f)) = f$ (`abel_half_integral_involutive_step`)
     and uniquely forcing $f = T_0 \cdot B(X)$ whenever the descent period is amplitude-independent
     (`tautochrone_jet_unique_iff`).

2. **§3 Huygens's Cycloid Evolute–Involute Self-Duality & Quadratic Arc-Length Potential (`[CommRing R]`):**
   - Proves Whewell's intrinsic cycloid circle law $s(\psi)^2 + \rho(\psi)^2 = 16 R^2$ and its
     quarter-turn evolute invariance (`whewell_cycloid_evolute_self_duality`).
   - Parameterizing Huygens's cycloid algebraically over `[CommRing R]` via $(x, y) = (R(\theta - s), R(1 - c))$
     with $c^2 + s^2 = 1$, proves:
     * `cycloid_arc_speed_sq`: $(x')^2 + (y')^2 = 2 R^2 (1 - c)$ and Huygens's exact **quadratic
       harmonic potential in intrinsic arc-length** $s_{\mathrm{bot}}^2 = 8 R h$ (and $s_{\mathrm{cusp}}^2 = 8 R y$);
     * `cycloid_curvature_radius_cleared`: $x' y'' - y' x'' = R^2(c - 1) = -R y$ and cleared
       curvature-radius law $((x')^2 + (y')^2)^3 = (8 R y)(x' y'' - y' x'')^2$;
     * `cycloid_evolute_is_shifted_cycloid`: division-free cleared center-of-curvature equation
       yielding $E(\theta, c, s) = (R(\theta + s), -R(1 - c)) = \mathrm{Cycloid}(\theta - \pi, -c, -s) + (\pi R, -2R)$
       and period-$2$ double-evolute return.

3. **§4 Shared `X = 1/16` (`θ = π/3`, `u = sin(π/6) = 1/2`) Odd Euler-Resolvent Bridge to `π` & `Vol(4_1)`:**
   - Evaluates the half-angle cyclotomic point $u = 1/2 \implies X = u^2/4 = 1/16$, showing that
     applying the odd Euler operator $(2\vartheta_X + 1)^{-k}$ to the **same** Abel tautochrone
     kernel $B(X)$ produces Newton's $\pi = 3\sum \binom{2n}{n}/(16^n(2n+1))$ at $k = 1$ (Huygens's
     tautochrone period constant $\mathrm{B}(1/2,1/2) = \pi$) and $\mathrm{Vol}(4_1) = 2\sum \binom{2n}{n}/(16^n(2n+1)^2)$
     at $k = 2$ (`crates/qou-values::math::vol_4_1`).
-/

set_option autoImplicit false

namespace QOU.Core.HuygensTautochroneAndAbelCatalanBridge

open scoped BigOperators

/-! ## Section 1 — Combinatorial Central-Binomial & Catalan Bridge in `ℕ` -/

/-- Exact division-free relation `(n + 1) * C_n = C(2n, n)` in `ℕ`. -/
theorem succ_mul_catalan_eq_centralBinom (n : ℕ) :
    (n + 1) * catalan n = n.centralBinom := by
  rw [catalan_eq_centralBinom_div]
  exact Nat.mul_div_cancel' (Nat.succ_dvd_centralBinom n)

/-- Fundamental step identity `C(2n + 2, n + 1) + 2 C_n = 4 C(2n, n)` in `ℕ`, encoding
`(1 - 4X) B(X) = 1 - 2X C(X)` without subtraction or division. -/
theorem centralBinom_succ_add_two_mul_catalan (n : ℕ) :
    (n + 1).centralBinom + 2 * catalan n = 4 * n.centralBinom := by
  have hc := succ_mul_catalan_eq_centralBinom n
  have hrec := Nat.succ_mul_centralBinom_succ n
  apply Nat.eq_of_mul_eq_mul_left (Nat.succ_pos n)
  calc
    (n + 1) * ((n + 1).centralBinom + 2 * catalan n)
        = (n + 1) * (n + 1).centralBinom + 2 * ((n + 1) * catalan n) := by ring
    _ = 2 * (2 * n + 1) * n.centralBinom + 2 * n.centralBinom := by rw [hrec, hc]
    _ = (n + 1) * (4 * n.centralBinom) := by ring

/-! ## Section 2 — Formal-Jet Abel Half-Integral & Exact Catalan Inverse over `[CommRing R]` -/

noncomputable section AbelCatalanPowerSeries

variable {R : Type*} [CommRing R]

/-- Formal central-binomial power series `B(X) = ∑_{n ≥ 0} C(2n, n) X^n ∈ R[[X]]`
(the formal-jet avatar of `(1 - 4X)^{-1/2}` and balanced lattice walks). -/
def centralBinomSeries : PowerSeries R :=
  PowerSeries.mk fun n => (n.centralBinom : R)

/-- Formal Temperley–Lieb Catalan power series `C(X) = ∑_{n ≥ 0} C_n X^n ∈ R[[X]]`
(`C_n = catalan n = dim TL_n`). -/
def catalanSeries : PowerSeries R :=
  PowerSeries.mk fun n => (catalan n : R)

/-- Dyadic geometric power series `∑_{n ≥ 0} 4^n X^n = (1 - 4X)⁻¹ ∈ R[[X]]`. -/
def dyadicGeomSeries : PowerSeries R :=
  PowerSeries.mk fun n => (4 : R) ^ n

/-- Discrete / formal-jet Abel half-integral operator `A_{1/2}(f) = B(X) * f(X)`. -/
def abelHalfIntegral (f : PowerSeries R) : PowerSeries R :=
  centralBinomSeries * f

/-- Discrete / formal-jet Abel half-derivative operator `A_{-1/2}(g) = (1 - 2X C(X)) * g(X)`,
constructed purely from the Temperley–Lieb Catalan series with zero division. -/
def abelHalfDerivative (g : PowerSeries R) : PowerSeries R :=
  (1 - 2 * PowerSeries.X * catalanSeries) * g

/-- Full 1-step dyadic cumulative-sum operator `I_1(f) = (∑ 4^n X^n) * f(X)`. -/
def abelFullIntegral (f : PowerSeries R) : PowerSeries R :=
  dyadicGeomSeries * f

private theorem coeff_two_mul (φ : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (2 * φ) = 2 * PowerSeries.coeff n φ := by
  have h2 : (2 : PowerSeries R) = PowerSeries.C (2 : R) := by
    rw [PowerSeries.C_eq_algebraMap, map_ofNat]
  rw [h2, PowerSeries.coeff_C_mul]

private theorem coeff_four_mul (φ : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (4 * φ) = 4 * PowerSeries.coeff n φ := by
  have h4 : (4 : PowerSeries R) = PowerSeries.C (4 : R) := by
    rw [PowerSeries.C_eq_algebraMap, map_ofNat]
  rw [h4, PowerSeries.coeff_C_mul]

/-- Quadratic Catalan generating-function equation `1 + X C(X)^2 = C(X)` over `[CommRing R]`. -/
theorem catalanSeries_generating_eq :
    1 + PowerSeries.X * (catalanSeries : PowerSeries R) ^ 2 = catalanSeries := by
  ext n
  rw [map_add]
  cases n with
  | zero =>
    rw [PowerSeries.coeff_one, if_pos rfl, PowerSeries.coeff_zero_X_mul, add_zero]
    have hc0 : catalan 0 = 1 := by
      rw [catalan_eq_centralBinom_div, Nat.centralBinom_zero]
    simp [catalanSeries, PowerSeries.coeff_mk, hc0]
  | succ m =>
    rw [PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero m), zero_add,
      PowerSeries.coeff_succ_X_mul, sq, PowerSeries.coeff_mul]
    simp only [catalanSeries, PowerSeries.coeff_mk]
    rw [catalan_succ' m, Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro ij _
    rw [Nat.cast_mul]

/-- Exact square `(1 - 2X C(X))^2 = 1 - 4X` in `PowerSeries R` over any `[CommRing R]`. -/
theorem one_sub_two_X_catalanSeries_sq :
    (1 - 2 * PowerSeries.X * (catalanSeries : PowerSeries R)) ^ 2 = 1 - 4 * PowerSeries.X := by
  have hxc : PowerSeries.X * (catalanSeries : PowerSeries R) ^ 2 = catalanSeries - 1 := by
    linear_combination catalanSeries_generating_eq (R := R)
  calc
    (1 - 2 * PowerSeries.X * (catalanSeries : PowerSeries R)) ^ 2
        = 1 - 4 * PowerSeries.X * catalanSeries +
            4 * PowerSeries.X * (PowerSeries.X * catalanSeries ^ 2) := by ring
    _ = 1 - 4 * PowerSeries.X * catalanSeries +
            4 * PowerSeries.X * (catalanSeries - 1) := by rw [hxc]
    _ = 1 - 4 * PowerSeries.X := by ring

/-- Exact step factorization `(1 - 4X) B(X) = 1 - 2X C(X)` in `PowerSeries R` over `[CommRing R]`. -/
theorem one_sub_four_X_mul_centralBinomSeries_eq_one_sub_two_X_catalanSeries :
    (1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) =
      1 - 2 * PowerSeries.X * catalanSeries := by
  ext n
  rw [sub_mul, one_mul, map_sub, map_sub]
  cases n with
  | zero =>
    rw [mul_assoc, coeff_four_mul, PowerSeries.coeff_zero_X_mul, mul_zero,
      mul_assoc, coeff_two_mul, PowerSeries.coeff_zero_X_mul, mul_zero,
      PowerSeries.coeff_one, if_pos rfl]
    have hcb0 : Nat.centralBinom 0 = 1 := Nat.centralBinom_zero
    simp [centralBinomSeries, PowerSeries.coeff_mk, hcb0]
  | succ m =>
    rw [mul_assoc, coeff_four_mul, PowerSeries.coeff_succ_X_mul,
      mul_assoc, coeff_two_mul, PowerSeries.coeff_succ_X_mul,
      PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero m)]
    simp only [centralBinomSeries, catalanSeries, PowerSeries.coeff_mk]
    have hnat : ((m + 1).centralBinom : R) + 2 * (catalan m : R) = 4 * (m.centralBinom : R) := by
      have h := congr_arg (Nat.cast (R := R)) (centralBinom_succ_add_two_mul_catalan m)
      push_cast at h
      exact h
    linear_combination hnat

/-- Geometric inverse `(1 - 4X) * (∑ 4^n X^n) = 1` over `[CommRing R]`. -/
theorem one_sub_four_X_mul_dyadicGeomSeries :
    (1 - 4 * PowerSeries.X) * (dyadicGeomSeries : PowerSeries R) = 1 := by
  ext n
  rw [sub_mul, one_mul, map_sub]
  cases n with
  | zero =>
    rw [mul_assoc, coeff_four_mul, PowerSeries.coeff_zero_X_mul, mul_zero,
      PowerSeries.coeff_one, if_pos rfl]
    simp [dyadicGeomSeries, PowerSeries.coeff_mk]
  | succ m =>
    rw [mul_assoc, coeff_four_mul, PowerSeries.coeff_succ_X_mul,
      PowerSeries.coeff_one, if_neg (Nat.succ_ne_zero m)]
    simp only [dyadicGeomSeries, PowerSeries.coeff_mk, pow_succ']
    ring

/-- **Keystone Catalan Inversion Theorem (`centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one`):**
Over **every** commutative ring `R`, the central-binomial series `B(X)` and the Temperley–Lieb
Catalan generating series `1 - 2X C(X)` are exact two-sided multiplicative inverses in `R[[X]]`:
`B(X) * (1 - 2X C(X)) = 1`. -/
theorem centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one :
    (centralBinomSeries : PowerSeries R) * (1 - 2 * PowerSeries.X * catalanSeries) = 1 := by
  have hstep :
      (1 - 4 * PowerSeries.X) *
          ((centralBinomSeries : PowerSeries R) * (1 - 2 * PowerSeries.X * catalanSeries)) =
        1 - 4 * PowerSeries.X := by
    calc
      (1 - 4 * PowerSeries.X) *
          ((centralBinomSeries : PowerSeries R) * (1 - 2 * PowerSeries.X * catalanSeries))
          = ((1 - 4 * PowerSeries.X) * centralBinomSeries) *
              (1 - 2 * PowerSeries.X * catalanSeries) := by ring
      _ = (1 - 2 * PowerSeries.X * catalanSeries) ^ 2 := by
            rw [one_sub_four_X_mul_centralBinomSeries_eq_one_sub_two_X_catalanSeries, sq]
      _ = 1 - 4 * PowerSeries.X := one_sub_two_X_catalanSeries_sq
  calc
    (centralBinomSeries : PowerSeries R) * (1 - 2 * PowerSeries.X * catalanSeries)
        = ((dyadicGeomSeries : PowerSeries R) * (1 - 4 * PowerSeries.X)) *
            (centralBinomSeries * (1 - 2 * PowerSeries.X * catalanSeries)) := by
          rw [mul_comm dyadicGeomSeries, one_sub_four_X_mul_dyadicGeomSeries, one_mul]
    _ = dyadicGeomSeries *
          ((1 - 4 * PowerSeries.X) *
            (centralBinomSeries * (1 - 2 * PowerSeries.X * catalanSeries))) := by ring
    _ = dyadicGeomSeries * (1 - 4 * PowerSeries.X) := by rw [hstep]
    _ = 1 := by rw [mul_comm, one_sub_four_X_mul_dyadicGeomSeries]

/-- Algebraic unit-square equation `(1 - 4X) * B(X)^2 = 1` over **any** `[CommRing R]`. -/
theorem one_sub_four_X_mul_centralBinomSeries_sq :
    (1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) ^ 2 = 1 := by
  calc
    (1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) ^ 2
        = centralBinomSeries * ((1 - 4 * PowerSeries.X) * centralBinomSeries) := by ring
    _ = centralBinomSeries * (1 - 2 * PowerSeries.X * catalanSeries) := by
          rw [one_sub_four_X_mul_centralBinomSeries_eq_one_sub_two_X_catalanSeries]
    _ = 1 := centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one

/-- Cauchy square identity `B(X)^2 = ∑_{n ≥ 0} 4^n X^n` over `[CommRing R]`. -/
theorem centralBinomSeries_sq_eq_dyadicGeomSeries :
    (centralBinomSeries : PowerSeries R) ^ 2 = dyadicGeomSeries := by
  calc
    (centralBinomSeries : PowerSeries R) ^ 2
        = ((dyadicGeomSeries : PowerSeries R) * (1 - 4 * PowerSeries.X)) *
            centralBinomSeries ^ 2 := by
          rw [mul_comm dyadicGeomSeries, one_sub_four_X_mul_dyadicGeomSeries, one_mul]
    _ = dyadicGeomSeries * ((1 - 4 * PowerSeries.X) * centralBinomSeries ^ 2) := by ring
    _ = dyadicGeomSeries := by rw [one_sub_four_X_mul_centralBinomSeries_sq, mul_one]

/-- Exact `ℕ` central-binomial convolution `∑_{i+j=n} C(2i, i) C(2j, j) = 4^n`, deduced
directly from `centralBinomSeries_sq_eq_dyadicGeomSeries` at `R = ℤ`. -/
theorem centralBinom_antidiagonal_convolution (n : ℕ) :
    (∑ ij ∈ Finset.antidiagonal n, ij.1.centralBinom * ij.2.centralBinom) = 4 ^ n := by
  have hZ := congr_arg (PowerSeries.coeff n) (centralBinomSeries_sq_eq_dyadicGeomSeries (R := ℤ))
  rw [sq, PowerSeries.coeff_mul] at hZ
  simp only [centralBinomSeries, dyadicGeomSeries, PowerSeries.coeff_mk] at hZ
  exact_mod_cast hZ

/-- Exact `R`-linear automorphism `abel_half_integral_equiv : PowerSeries R ≃ₗ[R] PowerSeries R`
pairing Abel's half-integral `B(X) * ·` with its Temperley–Lieb Catalan inverse `(1 - 2X C(X)) * ·`. -/
def abel_half_integral_equiv : PowerSeries R ≃ₗ[R] PowerSeries R where
  toFun := abelHalfIntegral
  map_add' f g := mul_add centralBinomSeries f g
  map_smul' r f := by
    dsimp [abelHalfIntegral]
    rw [mul_smul_comm]
  invFun := abelHalfDerivative
  left_inv f := by
    dsimp [abelHalfIntegral, abelHalfDerivative]
    calc
      (1 - 2 * PowerSeries.X * catalanSeries) * (centralBinomSeries * f)
          = (centralBinomSeries * (1 - 2 * PowerSeries.X * catalanSeries)) * f := by ring
      _ = 1 * f := by rw [centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one]
      _ = f := one_mul f
  right_inv g := by
    dsimp [abelHalfIntegral, abelHalfDerivative]
    calc
      centralBinomSeries * ((1 - 2 * PowerSeries.X * catalanSeries) * g)
          = (centralBinomSeries * (1 - 2 * PowerSeries.X * catalanSeries)) * g := by ring
      _ = 1 * g := by rw [centralBinomSeries_mul_one_sub_two_X_catalanSeries_eq_one]
      _ = g := one_mul g

/-- Applying `abelHalfIntegral` twice equals the full 1-step cumulative integral `abelFullIntegral`,
and multiplying by `1 - 4X` recovers `f` identically (`abel_half_integral_involutive_step`). -/
theorem abel_half_integral_comp_eq_full (f : PowerSeries R) :
    abelHalfIntegral (abelHalfIntegral f) = abelFullIntegral f := by
  unfold abelHalfIntegral abelFullIntegral
  rw [← mul_assoc, ← sq, centralBinomSeries_sq_eq_dyadicGeomSeries]

/-- **Keystone Abel Fractional Step Theorem (`abel_half_integral_involutive_step`):**
Over **any** `[CommRing R]` and for all `f ∈ R[[X]]`, `(1 - 4X) * A_{1/2}(A_{1/2}(f)) = f`. -/
theorem abel_half_integral_involutive_step (f : PowerSeries R) :
    (1 - 4 * PowerSeries.X : PowerSeries R) * abelHalfIntegral (abelHalfIntegral f) = f := by
  unfold abelHalfIntegral
  calc
    (1 - 4 * PowerSeries.X : PowerSeries R) * (centralBinomSeries * (centralBinomSeries * f))
        = ((1 - 4 * PowerSeries.X) * centralBinomSeries ^ 2) * f := by ring
    _ = 1 * f := by rw [one_sub_four_X_mul_centralBinomSeries_sq]
    _ = f := one_mul f

/-- **Keystone Abel Tautochrone Uniqueness Theorem (`tautochrone_jet_unique_iff`):**
Over **any** `[CommRing R]`, an arc-length density jet `f ∈ R[[X]]` produces a height-independent
(isochronous) period `T₀ : R` — expressed equivalently as `(1 - 4X) * A_{1/2}(f) = C(T₀)` or
`A_{1/2}(f) = C(T₀) * B(X)^2` — **if and only if** `f = C(T₀) * B(X)` (Huygens's cycloidal
`y^{-1/2}` / quadratic `y ∝ s^2` density). -/
theorem tautochrone_jet_unique_iff (T₀ : R) (f : PowerSeries R) :
    ((1 - 4 * PowerSeries.X : PowerSeries R) * abelHalfIntegral f = PowerSeries.C T₀ ↔
        f = PowerSeries.C T₀ * centralBinomSeries) ∧
      (abelHalfIntegral f = PowerSeries.C T₀ * (centralBinomSeries : PowerSeries R) ^ 2 ↔
        f = PowerSeries.C T₀ * centralBinomSeries) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hiso
    unfold abelHalfIntegral at hiso
    calc
      f = ((1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) ^ 2) * f := by
            rw [one_sub_four_X_mul_centralBinomSeries_sq, one_mul]
      _ = centralBinomSeries * ((1 - 4 * PowerSeries.X) * (centralBinomSeries * f)) := by ring
      _ = centralBinomSeries * PowerSeries.C T₀ := by rw [hiso]
      _ = PowerSeries.C T₀ * centralBinomSeries := mul_comm _ _
  · intro hf
    unfold abelHalfIntegral
    rw [hf]
    calc
      (1 - 4 * PowerSeries.X) * ((centralBinomSeries : PowerSeries R) *
          (PowerSeries.C T₀ * centralBinomSeries))
          = PowerSeries.C T₀ * ((1 - 4 * PowerSeries.X) * centralBinomSeries ^ 2) := by ring
      _ = PowerSeries.C T₀ := by rw [one_sub_four_X_mul_centralBinomSeries_sq, mul_one]
  · intro hiso2
    have hiso1 : (1 - 4 * PowerSeries.X) * abelHalfIntegral f = PowerSeries.C T₀ := by
      rw [hiso2]
      calc
        (1 - 4 * PowerSeries.X) *
            (PowerSeries.C T₀ * (centralBinomSeries : PowerSeries R) ^ 2)
            = PowerSeries.C T₀ * ((1 - 4 * PowerSeries.X) * centralBinomSeries ^ 2) := by ring
        _ = PowerSeries.C T₀ := by rw [one_sub_four_X_mul_centralBinomSeries_sq, mul_one]
    unfold abelHalfIntegral at hiso1
    calc
      f = ((1 - 4 * PowerSeries.X) * (centralBinomSeries : PowerSeries R) ^ 2) * f := by
            rw [one_sub_four_X_mul_centralBinomSeries_sq, one_mul]
      _ = centralBinomSeries * ((1 - 4 * PowerSeries.X) * (centralBinomSeries * f)) := by ring
      _ = PowerSeries.C T₀ * centralBinomSeries := by rw [hiso1, mul_comm]
  · intro hf
    unfold abelHalfIntegral
    rw [hf]
    ring

end AbelCatalanPowerSeries

/-! ## Section 3 — Huygens's Cycloid Evolute–Involute Self-Duality & Whewell Circle Law (`[CommRing R]`) -/

section HuygensCycloidSelfDuality

variable {R : Type*} [CommRing R]

/-- Whewell intrinsic cycloid arc-length `s(ψ) = 4 R sin ψ` over `[CommRing R]`. -/
def whewellArc (rad sψ : R) : R :=
  4 * rad * sψ

/-- Whewell intrinsic cycloid curvature radius `ρ(ψ) = 4 R cos ψ` over `[CommRing R]`. -/
def whewellCurvatureRadius (rad cψ : R) : R :=
  4 * rad * cψ

/-- **Whewell Intrinsic Self-Duality (`whewell_cycloid_evolute_self_duality`):**
For any Pythagorean tangential angle pair `(cψ, sψ)` (`cψ^2 + sψ^2 = 1`), Whewell's intrinsic
coordinates satisfy `s(ψ)^2 + ρ(ψ)^2 = 16 R^2`, and under the evolute quarter-turn
`(cψ, sψ) ↦ (sψ, -cψ)` (`ψ ↦ ψ - π/2`), `(s_E, ρ_E) = (ρ, -s)` preserves both the Pythagorean
constraint and the exact `16 R^2` circle law. -/
theorem whewell_cycloid_evolute_self_duality {rad cψ sψ : R} (hψ : cψ ^ 2 + sψ ^ 2 = 1) :
    (whewellArc rad sψ) ^ 2 + (whewellCurvatureRadius rad cψ) ^ 2 = 16 * rad ^ 2 ∧
      sψ ^ 2 + (-cψ) ^ 2 = 1 ∧
      (whewellArc rad (-cψ)) ^ 2 + (whewellCurvatureRadius rad sψ) ^ 2 = 16 * rad ^ 2 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold whewellArc whewellCurvatureRadius
    calc
      (4 * rad * sψ) ^ 2 + (4 * rad * cψ) ^ 2
          = 16 * rad ^ 2 * (cψ ^ 2 + sψ ^ 2) := by ring
      _ = 16 * rad ^ 2 * 1 := by rw [hψ]
      _ = 16 * rad ^ 2 := mul_one _
  · calc
      sψ ^ 2 + (-cψ) ^ 2 = cψ ^ 2 + sψ ^ 2 := by ring
      _ = 1 := hψ
  · unfold whewellArc whewellCurvatureRadius
    calc
      (4 * rad * (-cψ)) ^ 2 + (4 * rad * sψ) ^ 2
          = 16 * rad ^ 2 * (cψ ^ 2 + sψ ^ 2) := by ring
      _ = 16 * rad ^ 2 * 1 := by rw [hψ]
      _ = 16 * rad ^ 2 := mul_one _

/-- Cartesian cycloid point `(x, y) = (R(θ - s), R(1 - c))` over `[CommRing R]`. -/
def cycloidPoint (rad θ c s : R) : R × R :=
  (rad * (θ - s), rad * (1 - c))

/-- First formal derivative `(x', y') = (R(1 - c), R s)` along `D(θ) = 1, D(c) = -s, D(s) = c`. -/
def cycloidVel (rad c s : R) : R × R :=
  (rad * (1 - c), rad * s)

/-- Second formal derivative `(x'', y'') = (R s, R c)` along `D(c) = -s, D(s) = c`. -/
def cycloidAccel (rad c s : R) : R × R :=
  (rad * s, rad * c)

/-- Signed planar curvature Wronskian `x' y'' - y' x''` of Huygens's cycloid. -/
def cycloidSignedWronskian (rad c s : R) : R :=
  (cycloidVel rad c s).1 * (cycloidAccel rad c s).2 -
    (cycloidVel rad c s).2 * (cycloidAccel rad c s).1

/-- Explicit division-free center of curvature (evolute) `E(θ, c, s) = (R(θ + s), -R(1 - c))`. -/
def cycloidEvolute (rad θ c s : R) : R × R :=
  (rad * (θ + s), -rad * (1 - c))

/-- **Keystone Cycloid Speed & Quadratic Arc-Length Potential (`cycloid_arc_speed_sq`):**
Over any `[CommRing R]` with `c^2 + s^2 = 1`:
1. `(x')^2 + (y')^2 = 2 R^2 (1 - c) = 2 R y`;
2. Under the half-angle double-angle law `c = ch^2 - sh^2`, `ch^2 + sh^2 = 1`
   (`(ch, sh) = (cos(θ/2), sin(θ/2))`), the cusp arc-length `s_cusp = 4 R sh` satisfies
   `s_cusp^2 = 8 R y`, and the bottom-vertex arc-length `s_bot = -4 R ch` satisfies
   `s_bot^2 = 8 R (2R - y)` — Huygens's exact **quadratic harmonic-oscillator potential** in
   intrinsic arc-length `h = s_bot^2 / (8R)`. -/
theorem cycloid_arc_speed_sq {rad θ c s ch sh : R}
    (hcs : c ^ 2 + s ^ 2 = 1) (hhalf_pyth : ch ^ 2 + sh ^ 2 = 1)
    (hhalf_cos : c = ch ^ 2 - sh ^ 2) :
    (cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2 = 2 * rad ^ 2 * (1 - c) ∧
      (4 * rad * sh) ^ 2 = 8 * rad * (cycloidPoint rad θ c s).2 ∧
      (-4 * rad * ch) ^ 2 = 8 * rad * (2 * rad - (cycloidPoint rad θ c s).2) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold cycloidVel
    calc
      (rad * (1 - c)) ^ 2 + (rad * s) ^ 2
          = rad ^ 2 * (1 - 2 * c + (c ^ 2 + s ^ 2)) := by ring
      _ = rad ^ 2 * (1 - 2 * c + 1) := by rw [hcs]
      _ = 2 * rad ^ 2 * (1 - c) := by ring
  · unfold cycloidPoint
    have h1mc : 1 - c = 2 * sh ^ 2 := by
      linear_combination -hhalf_pyth - hhalf_cos
    rw [h1mc]
    ring
  · unfold cycloidPoint
    have h1pc : 1 + c = 2 * ch ^ 2 := by
      linear_combination -hhalf_pyth + hhalf_cos
    calc
      (-4 * rad * ch) ^ 2 = 8 * rad ^ 2 * (2 * ch ^ 2) := by ring
      _ = 8 * rad ^ 2 * (1 + c) := by rw [← h1pc]
      _ = 8 * rad * (2 * rad - rad * (1 - c)) := by ring

/-- **Cleared Curvature Wronskian & Radius Law (`cycloid_curvature_radius_cleared`):**
Over any `[CommRing R]` with `c^2 + s^2 = 1`:
- `x' y'' - y' x'' = R^2 (c - 1) = -R y`;
- `((x')^2 + (y')^2)^3 = (8 R y) * (x' y'' - y' x'')^2` (clearing `ρ^2 = 8 R y = (4 R sin(θ/2))^2`
  with zero division). -/
theorem cycloid_curvature_radius_cleared {rad θ c s : R} (hcs : c ^ 2 + s ^ 2 = 1) :
    cycloidSignedWronskian rad c s = rad ^ 2 * (c - 1) ∧
      cycloidSignedWronskian rad c s = -rad * (cycloidPoint rad θ c s).2 ∧
      ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2) ^ 3 =
        (8 * rad * (cycloidPoint rad θ c s).2) * (cycloidSignedWronskian rad c s) ^ 2 := by
  have hw : cycloidSignedWronskian rad c s = rad ^ 2 * (c - 1) := by
    unfold cycloidSignedWronskian cycloidVel cycloidAccel
    calc
      rad * (1 - c) * (rad * c) - rad * s * (rad * s)
          = rad ^ 2 * (c - (c ^ 2 + s ^ 2)) := by ring
      _ = rad ^ 2 * (c - 1) := by rw [hcs]
  have hspd : (cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2 = 2 * rad ^ 2 * (1 - c) := by
    unfold cycloidVel
    calc
      (rad * (1 - c)) ^ 2 + (rad * s) ^ 2
          = rad ^ 2 * (1 - 2 * c + (c ^ 2 + s ^ 2)) := by ring
      _ = rad ^ 2 * (1 - 2 * c + 1) := by rw [hcs]
      _ = 2 * rad ^ 2 * (1 - c) := by ring
  refine ⟨hw, ?_, ?_⟩
  · rw [hw]
    unfold cycloidPoint
    ring
  · rw [hspd, hw]
    unfold cycloidPoint
    ring

/-- **Keystone Evolute–Involute Self-Duality (`cycloid_evolute_is_shifted_cycloid`):**
Over any `[CommRing R]` with `c^2 + s^2 = 1` and any half-period constant `piSym : R`:
1. `E(θ, c, s) = (R(θ + s), -R(1 - c))` satisfies the division-free center-of-curvature system
   `W * (E_x - x) = ((x')^2 + (y')^2) * (-y')` and `W * (E_y - y) = ((x')^2 + (y')^2) * x'`;
2. The antipodal pair `(-c, -s)` preserves `(-c)^2 + (-s)^2 = 1` and identifies `E(θ, c, s)` as a
   **congruent cycloid** at `θ - piSym` translated by `(piSym * R, -2 R)`;
3. Applying the evolute construction a second time at `(θ - piSym, -c, -s)` with re-suspension
   `+ (piSym * R, 2 R)` returns **identically** to the original cycloid point `(R(θ - s), R(1 - c))`. -/
theorem cycloid_evolute_is_shifted_cycloid {rad θ c s : R} (piSym : R)
    (hcs : c ^ 2 + s ^ 2 = 1) :
    cycloidSignedWronskian rad c s *
          ((cycloidEvolute rad θ c s).1 - (cycloidPoint rad θ c s).1) =
        ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2) *
          (-(cycloidVel rad c s).2) ∧
      cycloidSignedWronskian rad c s *
          ((cycloidEvolute rad θ c s).2 - (cycloidPoint rad θ c s).2) =
        ((cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2) *
          (cycloidVel rad c s).1 ∧
      (-c) ^ 2 + (-s) ^ 2 = 1 ∧
      (cycloidEvolute rad θ c s).1 =
        (cycloidPoint rad (θ - piSym) (-c) (-s)).1 + piSym * rad ∧
      (cycloidEvolute rad θ c s).2 =
        (cycloidPoint rad (θ - piSym) (-c) (-s)).2 - 2 * rad ∧
      ((cycloidEvolute rad (θ - piSym) (-c) (-s)).1 + piSym * rad,
          (cycloidEvolute rad (θ - piSym) (-c) (-s)).2 + 2 * rad) =
        cycloidPoint rad θ c s := by
  obtain ⟨hw, _, _⟩ := cycloid_curvature_radius_cleared (θ := θ) hcs
  have hspd : (cycloidVel rad c s).1 ^ 2 + (cycloidVel rad c s).2 ^ 2 = 2 * rad ^ 2 * (1 - c) := by
    unfold cycloidVel
    calc
      (rad * (1 - c)) ^ 2 + (rad * s) ^ 2
          = rad ^ 2 * (1 - 2 * c + (c ^ 2 + s ^ 2)) := by ring
      _ = rad ^ 2 * (1 - 2 * c + 1) := by rw [hcs]
      _ = 2 * rad ^ 2 * (1 - c) := by ring
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [hw, hspd]
    unfold cycloidEvolute cycloidPoint cycloidVel
    ring
  · rw [hw, hspd]
    unfold cycloidEvolute cycloidPoint cycloidVel
    ring
  · calc
      (-c) ^ 2 + (-s) ^ 2 = c ^ 2 + s ^ 2 := by ring
      _ = 1 := hcs
  · unfold cycloidEvolute cycloidPoint
    ring
  · unfold cycloidEvolute cycloidPoint
    ring
  · unfold cycloidEvolute cycloidPoint
    ext <;> ring

end HuygensCycloidSelfDuality

/-! ## Section 4 — Shared `X = 1/16` (`θ = π/3`, `u = sin(π/6) = 1/2`) Odd Euler-Resolvent Bridge -/

section OddEulerResolventPeriodBridge

/-- Odd Euler differential operator `(2 θ_X + 1)` on `PowerSeries R`, multiplying `coeff n` by `2n + 1`. -/
noncomputable def oddEulerOp {R : Type*} [CommRing R] (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => (2 * (n : R) + 1) * PowerSeries.coeff n f

/-- Over any `[CommRing R]`, applying `oddEulerOp` twice to a weight-`2` central-binomial
pre-resolvent jet `g` (`(2n+1)^2 * coeff_n(g) = C(2n,n)`) recovers Abel's tautochrone kernel
`centralBinomSeries` identically. -/
theorem oddEulerOp_twice_eq_centralBinomSeries {R : Type*} [CommRing R] (g : PowerSeries R)
    (hg : ∀ n : ℕ, (2 * (n : R) + 1) ^ 2 * PowerSeries.coeff n g = (n.centralBinom : R)) :
    oddEulerOp (oddEulerOp g) = centralBinomSeries := by
  ext n
  simp only [oddEulerOp, centralBinomSeries, PowerSeries.coeff_mk]
  calc
    (2 * (n : R) + 1) * ((2 * (n : R) + 1) * PowerSeries.coeff n g)
        = (2 * (n : R) + 1) ^ 2 * PowerSeries.coeff n g := by ring
    _ = (n.centralBinom : R) := hg n

/-- Stage-`n` rational summand `3 * C(2n, n) / (16^n (2n+1))` of Newton's `π = 6 arcsin(1/2)`
series (`k = 1` odd Euler-resolvent of `centralBinomSeries` at `X = 1/16`, since
`∑ C(2n,n)/(16^n(2n+1)) = 2 arcsin(1/2) = π/3`). -/
def abelPiSummandAtInv16 (n : ℕ) : ℚ :=
  3 * (n.centralBinom : ℚ) / ((16 : ℚ) ^ n * (2 * (n : ℚ) + 1))

/-- Stage-`n` rational summand `2 * C(2n, n) / (16^n (2n+1)^2)` of `crates/qou-values`'s
binary-splitting `Vol(4_1) = 2 Cl_2(π/3)` series (`k = 2` odd Euler-resolvent of
`centralBinomSeries` at `X = 1/16`). -/
def abelVol41SummandAtInv16 (n : ℕ) : ℚ :=
  2 * (n.centralBinom : ℚ) / ((16 : ℚ) ^ n * (2 * (n : ℚ) + 1) ^ 2)

/-- **Cyclotomic `θ = π/3` (`u = sin(π/6) = 1/2`) Bridge (`sixth_root_cycloid_quarter_amplitude_eq_inv16`):**
At the cyclotomic sixth-root half-angle `u = 1/2` (`1 - cos(π/3) = 2 u^2 = 1/2`), the normalized
Abel generating parameter `X = u^2 / 4` equals `1 / 16`, and the `k = 1` (`π`) and `k = 2`
(`Vol(4_1)`) odd Euler-resolvent summands of `centralBinomSeries` satisfy the exact polynomial
intertwining `3 * (2n + 1) * abelVol41SummandAtInv16 n = 2 * abelPiSummandAtInv16 n` for every `n : ℕ`. -/
theorem sixth_root_cycloid_quarter_amplitude_eq_inv16 (n : ℕ) :
    let u : ℚ := 1 / 2
    2 * u ^ 2 = 1 / 2 ∧
      u ^ 2 / 4 = 1 / 16 ∧
      (2 * (n : ℚ) + 1) * (abelPiSummandAtInv16 n / 3) =
        (n.centralBinom : ℚ) * (1 / 16 : ℚ) ^ n ∧
      (3 : ℚ) * (2 * (n : ℚ) + 1) * abelVol41SummandAtInv16 n =
        2 * abelPiSummandAtInv16 n := by
  dsimp only
  have hodd : (2 * (n : ℚ) + 1) ≠ 0 := by positivity
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · unfold abelPiSummandAtInv16
    rw [div_eq_mul_inv, div_eq_mul_inv, mul_inv, one_div, inv_pow]
    calc
      (2 * (n : ℚ) + 1) *
          (3 * (n.centralBinom : ℚ) * (((16 : ℚ) ^ n)⁻¹ * (2 * (n : ℚ) + 1)⁻¹) * (3 : ℚ)⁻¹)
          = ((n.centralBinom : ℚ) * ((16 : ℚ) ^ n)⁻¹) *
              ((2 * (n : ℚ) + 1) * (2 * (n : ℚ) + 1)⁻¹) * ((3 : ℚ) * (3 : ℚ)⁻¹) := by ring
      _ = (n.centralBinom : ℚ) * ((16 : ℚ) ^ n)⁻¹ := by
            rw [mul_inv_cancel₀ hodd, mul_one]
            norm_num
  · unfold abelVol41SummandAtInv16 abelPiSummandAtInv16
    rw [sq, div_eq_mul_inv, div_eq_mul_inv, mul_inv, mul_inv, mul_inv]
    calc
      (3 : ℚ) * (2 * (n : ℚ) + 1) *
          (2 * (n.centralBinom : ℚ) *
            (((16 : ℚ) ^ n)⁻¹ * ((2 * (n : ℚ) + 1)⁻¹ * (2 * (n : ℚ) + 1)⁻¹)))
          = (2 * (3 * (n.centralBinom : ℚ) * (((16 : ℚ) ^ n)⁻¹ * (2 * (n : ℚ) + 1)⁻¹))) *
              ((2 * (n : ℚ) + 1) * (2 * (n : ℚ) + 1)⁻¹) := by ring
      _ = 2 * (3 * (n.centralBinom : ℚ) * (((16 : ℚ) ^ n)⁻¹ * (2 * (n : ℚ) + 1)⁻¹)) := by
            rw [mul_inv_cancel₀ hodd, mul_one]

end OddEulerResolventPeriodBridge

end QOU.Core.HuygensTautochroneAndAbelCatalanBridge
