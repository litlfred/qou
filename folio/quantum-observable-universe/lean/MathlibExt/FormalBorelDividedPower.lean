/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.DividedPowerHurwitzRing
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Formal Borel Transform as Divided-Power Change of Basis over `[CommRing R]` (`DP-6`, `qou-yn6b`)

Formalises (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `QOU.*` imports) the formal half
of Borel–Laplace resurgence and `q`-Borel resummation over **arbitrary commutative rings `[CommRing R]`**
(all characteristics `p ≥ 0`, zero factorial division):

1. **§1. Formal Borel Module & Convolution Isomorphism (`formalBorel`, `formalBorel_borelConv`):**
   - Equips `HurwitzSeries R` ($R\langle\langle\zeta\rangle\rangle_{\mathrm{DP}}$, basis
     $\gamma_n(\zeta) = \zeta^{[n]}$) with its canonical `R`-module structure and constructs the
     `R`-linear isomorphism `formalBorel R : PowerSeries R ≃ₗ[R] HurwitzSeries R` sending
     $\sum_{n \ge 0} a_n z^n \mapsto \sum_{n \ge 0} a_n \gamma_n(\zeta)$, with inverse
     `(formalBorel R).symm` (`formalLaplace`) sending $\sum_{n \ge 0} b_n \gamma_n(\zeta) \mapsto \sum_{n \ge 0} b_n z^n$.
   - Intertwines the binomial Borel convolution product $(f \circledast_{\mathrm{B}} g)_n = \sum_{i=0}^n \binom{n}{i} f_i g_{n-i}$
     on `PowerSeries R` with the Hurwitz Cauchy product on `HurwitzSeries R` (`formalBorel_borelConv`).

2. **§2. Denominator-Free Factorial Taming, Operational Calculus, & `ℚ`-Algebra Compatibility:**
   - Proves `formalBorel_geomSeries_eq_expDPScaled` ($\mathcal{B}_R(\sum a^n z^n) = \exp_{\mathrm{DP}}(a\zeta)$)
     and `toHurwitz_geomSeries_eq_formalBorel_factorial`: under the monomial-to-divided-power ring
     homomorphism `toHurwitz R : PowerSeries R →+* HurwitzSeries R` ($\zeta^n = n!\,\gamma_n(\zeta)$),
     the geometric series $\sum_{n \ge 0} \zeta^n$ maps identically onto $\mathcal{B}_R(\sum_{n \ge 0} n!\,z^n)$,
     proving `borel_tames_factorial` over **every `[CommRing R]`** with zero $1/n!$ division.
   - Proves operational intertwining (`dpDeriv_formalBorel`, `gamma1_mul_formalBorel`):
     $\partial_{\mathrm{DP}}(\mathcal{B}_R(f)) = \mathcal{B}_R((f_{n+1})_n)$ and
     $(\gamma_1 \star \mathcal{B}_R(f))_{n+1} = (n + 1) f_n$.
   - Over any `ℚ`-algebra `[CommRing A] [Algebra ℚ A]`, proves `toHurwitz_borelDiv_eq_formalBorel`:
     classical coefficient division $a_n \mapsto a_n / n!$ followed by `toHurwitz A` equals `formalBorel A`
     identically.

3. **§3. Double Borel / Écalle Acceleration, Divided-Power `q`-Borel, & Cleared Gevrey-1 Dominance:**
   - Defines `toHurwitz2 R` ($\zeta^n \mapsto (n!)^2 \gamma_n(\zeta)$), proving
     `(toHurwitz2 R f).coeff n = n! * (toHurwitz R f).coeff n` and
     `toHurwitz2_altGeom_eq_ohtsuki_jet`: `toHurwitz2 R` maps the alternating geometric series
     $\sum_{m \ge 0} (-1)^m X^m$ onto the exact Ohtsuki–Habiro `4₁` Gevrey-2 leading jet sequence
     $(-1)^m (m!)^2$ over every `[CommRing R]`.
   - Defines `qIntPoly`, `qFactPoly`, and `toQHurwitz` over `[CommRing R]`, proving `q`-Borel
     taming `toQHurwitz q (geomSeries 1) n = [n]_q!` and `q = 1` specialization
     `qFactPoly 1 n = n!` (`toQHurwitz_at_one_eq_toHurwitz`).
   - Over any strict ordered commutative ring `R`, characterises cleared Gevrey-1 dominance
     `|a_n| ≤ C * A^n * n!` in divided-power coordinates (`clearedGevrey1_iff_toHurwitz_geom`).

TODO upstream: `Mathlib.RingTheory.PowerSeries.Hurwitz` — formal Borel–Hurwitz `LinearEquiv` over `CommRing`.

-- Ref: [berthelot1974] P. Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407 (1974).
-- Ref: [keigher1997] W. F. Keigher, Comm. Algebra 25 (1997) 1845–1859.
-- Ref: [ecalle1981] J. Écalle, Les fonctions résurgentes, Tome I, Publ. Math. Orsay (1981).
-- Ref: [sauzin2014] D. Sauzin, Introduction to 1-summability and resurgence, arXiv:1405.0356 (2014).
-- Ref: [sokal1980] A. D. Sokal, J. Math. Phys. 21 (1980) 261–263.
-/

set_option autoImplicit false

namespace MathlibExt.FormalBorelDividedPower

open Finset
open MathlibExt.DividedPowerHurwitzRing
open MathlibExt.DividedPowerHurwitzRing.HurwitzSeries

/-! ## §1. `R`-Module Structure on `HurwitzSeries R` & Formal Borel `LinearEquiv` -/

section ModuleAndFormalBorel

variable {R : Type*} [CommRing R]

/-- Coefficientwise scalar multiplication `r • f = C r * f` on `HurwitzSeries R`. -/
instance instSMulHurwitz : SMul R (HurwitzSeries R) where
  smul r f := ⟨fun n => r * f.coeff n⟩

@[simp]
theorem coeff_smul_hurwitz (r : R) (f : HurwitzSeries R) (n : ℕ) :
    (r • f).coeff n = r * f.coeff n := rfl

theorem smul_eq_C_mul (r : R) (f : HurwitzSeries R) :
    r • f = C r * f := (C_mul r f).symm

/-- `HurwitzSeries R` is an `R`-module over every `[CommRing R]`. -/
instance instModuleHurwitz : Module R (HurwitzSeries R) where
  one_smul f := by ext n; exact one_mul (f.coeff n)
  mul_smul r s f := by ext n; exact mul_assoc r s (f.coeff n)
  smul_zero r := by ext n; exact mul_zero r
  smul_add r f g := by ext n; exact mul_add r (f.coeff n) (g.coeff n)
  add_smul r s f := by ext n; exact add_mul r s (f.coeff n)
  zero_smul f := by ext n; exact zero_mul (f.coeff n)

/-- **The Formal Borel Transform (`formalBorel R`):**
Canonical `R`-linear isomorphism `PowerSeries R ≃ₗ[R] HurwitzSeries R` mapping
`∑_{n ≥ 0} a_n z^n ↦ ∑_{n ≥ 0} a_n γ_n(ζ)` with zero factorial division. Its inverse
`(formalBorel R).symm` is the formal Laplace coefficient map `∑ b_n γ_n(ζ) ↦ ∑ b_n z^n`. -/
noncomputable def formalBorel (R : Type*) [CommRing R] :
    PowerSeries R ≃ₗ[R] HurwitzSeries R where
  toFun f := ⟨fun n => PowerSeries.coeff n f⟩
  map_add' f g := by ext n; simp
  map_smul' r f := by ext n; simp
  invFun g := PowerSeries.mk g.coeff
  left_inv f := by ext n; simp
  right_inv g := by ext n; simp

@[simp]
theorem coeff_formalBorel (f : PowerSeries R) (n : ℕ) :
    (formalBorel R f).coeff n = PowerSeries.coeff n f := rfl

@[simp]
theorem coeff_formalBorel_symm (g : HurwitzSeries R) (n : ℕ) :
    PowerSeries.coeff n ((formalBorel R).symm g) = g.coeff n :=
  PowerSeries.coeff_mk n g.coeff

/-- `formalBorel` sends each monomial `a z^n` to the divided-power basis term `a • γ_n(ζ)`. -/
theorem formalBorel_monomial (n : ℕ) (a : R) :
    formalBorel R (PowerSeries.monomial n a) = a • (dpGamma n : HurwitzSeries R) := by
  ext k
  rw [coeff_formalBorel, PowerSeries.coeff_monomial, coeff_smul_hurwitz, coeff_dpGamma]
  split_ifs <;> simp

/-- Binomial Borel convolution `(f ⊛_B g)_n = ∑_{i=0}^n C(n, i) f_i g_{n - i}` on `PowerSeries R`. -/
noncomputable def borelConv (f g : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n =>
    ∑ i ∈ range (n + 1), (Nat.choose n i : R) * PowerSeries.coeff i f * PowerSeries.coeff (n - i) g

@[simp]
theorem coeff_borelConv (f g : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (borelConv f g) =
      ∑ i ∈ range (n + 1),
        (Nat.choose n i : R) * PowerSeries.coeff i f * PowerSeries.coeff (n - i) g :=
  PowerSeries.coeff_mk n _

/-- **`formalBorel` intertwines `borelConv` with the Hurwitz divided-power product:** -/
theorem formalBorel_borelConv (f g : PowerSeries R) :
    formalBorel R (borelConv f g) = formalBorel R f * formalBorel R g := by
  ext n
  simp [coeff_mul]

/-- Inverse intertwining: `formalLaplace` carries Hurwitz multiplication back to `borelConv`. -/
theorem formalLaplace_mul (g h : HurwitzSeries R) :
    (formalBorel R).symm (g * h) = borelConv ((formalBorel R).symm g) ((formalBorel R).symm h) := by
  ext n
  simp [coeff_mul]

end ModuleAndFormalBorel

/-! ## §2. Denominator-Free Factorial Taming, Operational Intertwining, & `ℚ`-Algebra Bridge -/

section FactorialTamingAndCalculus

variable {R : Type*} [CommRing R]

/-- Geometric formal power series `∑_{n ≥ 0} a^n z^n ∈ R[[z]]`. -/
noncomputable def geomSeries (a : R) : PowerSeries R :=
  PowerSeries.mk fun n => a ^ n

/-- Universal factorial formal power series `∑_{n ≥ 0} n! z^n ∈ R[[z]]` (Gevrey-1 archetype). -/
noncomputable def factorialSeries (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun n => (n.factorial : R)

/-- Backward coefficient shift `(shiftSeries f)_n = f_{n+1}` on `PowerSeries R`. -/
noncomputable def shiftSeries (f : PowerSeries R) : PowerSeries R :=
  PowerSeries.mk fun n => PowerSeries.coeff (n + 1) f

/-- `formalBorel` maps `geomSeries a` onto the denominator-free exponential `expDPScaled a`. -/
theorem formalBorel_geomSeries_eq_expDPScaled (a : R) :
    formalBorel R (geomSeries a) = expDPScaled a := by
  ext n
  simp [geomSeries]

/-- **Denominator-Free Factorial Taming (`toHurwitz_geomSeries_eq_formalBorel_factorial`):**
Over **every commutative ring `R`**, the monomial-to-divided-power ring homomorphism `toHurwitz R`
(`ζ^n ↦ n! γ_n(ζ)`) carries the geometric series `∑_{n ≥ 0} ζ^n` identically onto
`formalBorel R (∑_{n ≥ 0} n! z^n)`. -/
theorem toHurwitz_geomSeries_eq_formalBorel_factorial :
    toHurwitz R (geomSeries (1 : R)) = formalBorel R (factorialSeries R) := by
  ext n
  simp [geomSeries, factorialSeries]

/-- Scaled factorial taming: `toHurwitz R (∑ A^n ζ^n) = formalBorel R (∑ n! A^n z^n)`. -/
theorem toHurwitz_geomSeries_scaled (A : R) :
    toHurwitz R (geomSeries A) =
      formalBorel R (PowerSeries.mk fun n => (n.factorial : R) * A ^ n) := by
  ext n
  simp [geomSeries]

/-- **Operational Calculus I (`dpDeriv_formalBorel`):**
The divided-power derivative `∂_DP` on `HurwitzSeries R` intertwines `formalBorel` with `shiftSeries`. -/
theorem dpDeriv_formalBorel (f : PowerSeries R) :
    dpDeriv (formalBorel R f) = formalBorel R (shiftSeries f) := by
  ext n
  simp [shiftSeries]

/-- **Operational Calculus II (`gamma1_mul_formalBorel`):**
Multiplying `formalBorel R f` by `γ₁(ζ) = ζ^{[1]}` in `HurwitzSeries R` kills degree `0` and
multiplies the `n`-th coefficient by `n + 1` at degree `n + 1` (`0` division!). -/
theorem gamma1_mul_formalBorel (f : PowerSeries R) :
    ((dpGamma 1 : HurwitzSeries R) * formalBorel R f).coeff 0 = 0 ∧
      ∀ n : ℕ,
        ((dpGamma 1 : HurwitzSeries R) * formalBorel R f).coeff (n + 1) =
          ((n + 1 : ℕ) : R) * PowerSeries.coeff n f := by
  refine ⟨?_, fun n => ?_⟩
  · simp [coeff_mul]
  · rw [coeff_mul, sum_eq_single 1]
    · simp [Nat.choose_one_right]
    · intro k _ hk1
      simp [hk1]
    · intro h1
      exact absurd (mem_range.mpr (by omega)) h1

/-- Classical Borel coefficient-divided power series `∑_{n ≥ 0} (a_n / n!) ζ^n` over any
`ℚ`-algebra `A`. -/
noncomputable def borelDivSeries {A : Type*} [CommRing A] [Algebra ℚ A]
    (f : PowerSeries A) : PowerSeries A :=
  PowerSeries.mk fun n => algebraMap ℚ A ((n.factorial : ℚ)⁻¹) * PowerSeries.coeff n f

/-- **Exact `ℚ`-Algebra Compatibility (`toHurwitz_borelDiv_eq_formalBorel`):**
Over any `ℚ`-algebra `A`, dividing coefficients by `n!` in `A[[ζ]]` and applying `toHurwitz A`
(`ζ^n = n! γ_n(ζ)`) recovers the denominator-free `formalBorel A f` identically. -/
theorem toHurwitz_borelDiv_eq_formalBorel {A : Type*} [CommRing A] [Algebra ℚ A]
    (f : PowerSeries A) :
    toHurwitz A (borelDivSeries f) = formalBorel A f := by
  ext n
  rw [coeff_toHurwitz, borelDivSeries, PowerSeries.coeff_mk, coeff_formalBorel, ← mul_assoc]
  have hne : (n.factorial : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
  have hcast : (n.factorial : A) = algebraMap ℚ A (n.factorial : ℚ) := (map_natCast _ n.factorial).symm
  rw [hcast, ← map_mul, mul_inv_cancel₀ hne, map_one, one_mul]

end FactorialTamingAndCalculus

/-! ## §3. Double Borel / Écalle Acceleration, `q`-Borel over `[CommRing R]`, & Cleared Gevrey-1 -/

section DoubleBorelAndQBorel

/-- Iterated (Gevrey-2) basis map `toHurwitz2 R` sending `∑ c_n X^n ↦ ∑ (n!)² c_n γ_n(ζ)` over
any `[CommRing R]`. -/
noncomputable def toHurwitz2 (R : Type*) [CommRing R] (f : PowerSeries R) : HurwitzSeries R :=
  toHurwitz R (PowerSeries.mk fun n => (n.factorial : R) * PowerSeries.coeff n f)

@[simp]
theorem coeff_toHurwitz2 {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    (toHurwitz2 R f).coeff n = ((n.factorial : R) ^ 2) * PowerSeries.coeff n f := by
  simp only [toHurwitz2, coeff_toHurwitz, PowerSeries.coeff_mk]
  ring

/-- Acceleration composition law over `[CommRing R]`: `(toHurwitz2 R f)_n = n! * (toHurwitz R f)_n`. -/
theorem coeff_toHurwitz2_eq_mul_toHurwitz {R : Type*} [CommRing R]
    (f : PowerSeries R) (n : ℕ) :
    (toHurwitz2 R f).coeff n = (n.factorial : R) * (toHurwitz R f).coeff n := by
  simp only [coeff_toHurwitz2, coeff_toHurwitz]
  ring

/-- **Double-Borel Taming of the Ohtsuki–Habiro `4₁` Gevrey-2 Leading Jet (`[CommRing R]`):**
`toHurwitz2 R` maps the alternating geometric series `∑_{m ≥ 0} (-1)^m X^m` onto the exact
figure-eight leading Vassiliev–Ohtsuki jet sequence `(-1)^m (m!)²` over **every `[CommRing R]`**. -/
theorem toHurwitz2_altGeom_eq_ohtsuki_jet {R : Type*} [CommRing R] (m : ℕ) :
    (toHurwitz2 R (geomSeries (-1 : R))).coeff m = (-1 : R) ^ m * ((m.factorial : R) ^ 2) := by
  rw [coeff_toHurwitz2, geomSeries, PowerSeries.coeff_mk]
  ring

/-- Polynomial `q`-integer `[n]_q = ∑_{j < n} q^j` over any `[CommRing R]`. -/
def qIntPoly {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  ∑ j ∈ range n, q ^ j

/-- Polynomial `q`-factorial `[n]_q! = ∏_{k < n} [k + 1]_q` over any `[CommRing R]`. -/
def qFactPoly {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  ∏ k ∈ range n, qIntPoly q (k + 1)

/-- Divided-power `q`-Borel basis map `toQHurwitz q f n := [n]_q! * f_n` over any `[CommRing R]`. -/
noncomputable def toQHurwitz {R : Type*} [CommRing R] (q : R) (f : PowerSeries R) (n : ℕ) : R :=
  qFactPoly q n * PowerSeries.coeff n f

/-- Denominator-free `q`-Borel taming: `toQHurwitz q (∑ ζ^n) n = [n]_q!` over any `[CommRing R]`. -/
theorem toQHurwitz_geomSeries_one {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    toQHurwitz q (geomSeries (1 : R)) n = qFactPoly q n := by
  simp [toQHurwitz, geomSeries]

/-- At `q = 1`, `[n]_1 = n` over any `[CommRing R]`. -/
theorem qIntPoly_one {R : Type*} [CommRing R] (n : ℕ) :
    qIntPoly (1 : R) n = (n : R) := by
  simp [qIntPoly]

/-- At `q = 1`, `[n]_1! = n!` over any `[CommRing R]`. -/
theorem qFactPoly_one {R : Type*} [CommRing R] (n : ℕ) :
    qFactPoly (1 : R) n = (n.factorial : R) := by
  induction n with
  | zero => simp [qFactPoly]
  | succ k ih =>
      unfold qFactPoly
      rw [prod_range_succ, qIntPoly_one]
      change qFactPoly (1 : R) k * ((k + 1 : ℕ) : R) = ((k + 1).factorial : R)
      rw [ih, Nat.factorial_succ, Nat.cast_mul]
      ring

/-- At `q = 1`, `toQHurwitz` specializes identically to `toHurwitz` over any `[CommRing R]`. -/
theorem toQHurwitz_at_one_eq_toHurwitz {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    toQHurwitz (1 : R) f n = (toHurwitz R f).coeff n := by
  rw [toQHurwitz, qFactPoly_one, coeff_toHurwitz]

/-- Denominator-free Gevrey-1 growth condition `|a_n| ≤ C * A^n * n!` over any strict ordered
commutative ring `R`. -/
def ClearedGevrey1 {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a : ℕ → R) (C A : R) : Prop :=
  ∀ n : ℕ, |a n| ≤ C * A ^ n * (n.factorial : R)

/-- In divided-power coordinates, `ClearedGevrey1` is coefficientwise majorisation of
`formalBorel R (PowerSeries.mk a)` by `C • toHurwitz R (geomSeries A)`. -/
theorem clearedGevrey1_iff_toHurwitz_geom {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (a : ℕ → R) (C A : R) :
    ClearedGevrey1 a C A ↔
      ∀ n : ℕ,
        |(formalBorel R (PowerSeries.mk a)).coeff n| ≤
          (C • toHurwitz R (geomSeries A)).coeff n := by
  constructor
  · intro h n
    simp only [coeff_formalBorel, PowerSeries.coeff_mk, coeff_smul_hurwitz, coeff_toHurwitz,
      geomSeries]
    have hn := h n
    linarith [show C * ((n.factorial : R) * A ^ n) = C * A ^ n * (n.factorial : R) by ring]
  · intro h n
    have hn := h n
    simp only [coeff_formalBorel, PowerSeries.coeff_mk, coeff_smul_hurwitz, coeff_toHurwitz,
      geomSeries] at hn
    linarith [show C * A ^ n * (n.factorial : R) = C * ((n.factorial : R) * A ^ n) by ring]

end DoubleBorelAndQBorel

end MathlibExt.FormalBorelDividedPower
