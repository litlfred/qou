/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import BraidKnotOctonion.FourOneQZeilbergerBarParity
import BraidKnotOctonion.jet_filtered_knot_factor
import MathlibExt.CategoricalPolyJets
import QCalculus.HabiroCollapse
import QCalculus.HabiroTailFactor
import QOU.Core.GradedVolumeTowerFiltration

/-!
# Habiro `(q - 1)^{2m}`-Adic Jet Filtration, Ohtsuki Stabilization, & Gröbner–Shirshov Prefix Bridge (`qou-j5ch`)

Formalizes over arbitrary commutative rings `[CommRing R]` and `PowerSeries R` (`0 sorry`,
standard Lean axioms only, `0` `[Field]` / `field_simp` binders, `0` `Real.*` tokens) the
algebraic bridges for conjecture-audit sub-epic `qou-j5ch` (`P2.HABIRO`: Habiro / jet / GS
filtration):

1. **§1 `(q - 1)^{2m}`-Adic Factorization of the `4₁` Habiro–Kashaev Summands (`[CommRing R]`):**
   - Connects `QOU.QBeta.HabiroTailAction.habiroFactor` (`QCalculus.HabiroTailFactor`) directly to
     `QOU.BraidKnot.FourOneQZeilbergerBarParity.habiroFourOneTerm`.
   - Proves (`habiroFactor_jet_square_eq`) that for every unit `q : Rˣ` and `k : ℕ`,
     `habiroFactor q (k + 1) = ((q : R) - 1) ^ 2 * (-(((q⁻¹ : Rˣ) : R) ^ (k + 1)) * (geomSum (q : R) (k + 1)) ^ 2)`.
   - Deductively factors the `m`-th Habiro summand (`habiroFourOneTerm_eq_pow_mul_quotient`,
     `habiroFourOneTerm_dvd_pow_sub_one`):
     `habiroFourOneTerm q m = ((q : R) - 1) ^ (2 * m) * habiroJetQuotient q m`.

2. **§2 Formal `PowerSeries R` (`q = 1 + X`) Ohtsuki–Vassiliev Stabilization & `(-1)^m (m!)^2` Gevrey-2 Obstruction:**
   - Constructs the explicit unit `oneAddXUnit R : (PowerSeries R)ˣ` (`val = 1 + X`,
     `inv = ∑_{n ≥ 0} (-1)^n X^n`) over any `[CommRing R]`.
   - Proves (`habiroFourOneTerm_oneAddX_vanish_below`, `habiroFourOneTerm_jetFiltration_depth_ge`)
     that `PowerSeries.coeff n (habiroFourOneTerm (oneAddXUnit R) m) = 0` for all `n < 2 * m`,
     placing the `m`-th Habiro summand at depth `≥ 2m` in `QOU.Core.Error.jetFiltration R`.
   - Proves (`habiroFourOneTerm_oneAddX_leading_coeff`) the exact leading Vassiliev–Ohtsuki
     jet coefficient at degree `2m`:
     `PowerSeries.coeff (2 * m) (habiroFourOneTerm (oneAddXUnit R) m) = (-1 : R) ^ m * ((Nat.factorial m : R) ^ 2)`.
   - Proves (`ohtsuki_jet_coeff_stabilizes`) that for any jet degree `n` and cutoffs
     `n < 2 * M₁`, `n < 2 * M₂`, `[X^n] kashaevFourOneSum (1 + X) M₁ = [X^n] kashaevFourOneSum (1 + X) M₂`
     without any analytic limit, while contrasting with the bilateral `q = -1` root-of-unity
     collapse `kashaevFourOneSum (-1) M = 5` (`M ≥ 2`, vs unilateral `a₀ + 2 a₁` in `HabiroCollapse`)
     and the non-Eisenstein prime-denominator obstruction (`not_isEisensteinJet_habiroBorelAltExp`)
     on the Borel-divided alternating exponential jet in `MathlibExt.CategoricalPolyJets`.

3. **§3 Gröbner–Shirshov Descending Module Filtration & Cleared `q`-Plancherel Prefix Algebra (`[CommRing R]`):**
   - Encodes `DescendingGsFiltration R M` (`stratum : ℕ → Submodule R M`, `Antitone stratum`)
     with canonical grade-1 symbol projection `gsSymbolProj` (`J^k(q) →ₗ[R] J^k(q) ⧸ ...`) whose
     kernel is exact at `J^{k+1}(q)` (`gsSymbolProj_eq_zero_iff`), and proves the index-alignment
     width `(k - 2) - (k - 3) = 1` (`k ≥ 3`) recorded in `conj:jet-prefix-gb-filtration`.
   - Connects `QOU.BraidKnot.jetCharacterNumerator` (`jet_filtered_knot_factor`) to the
     cleared-denominator `[CommRing R]` prefix relation `ClearedGsPrefixEval`
     (`a_k * ∑_{λ ∈ s} dq(λ)^2 * dimRes(λ) = qPartitionFunctionOn s * trM`), proving linearity,
     unit-restriction collapse under `IsLeftRegular`, and explicit refutability on free data.

-- Ref: [habiro2008] Habiro, Invent. Math. 171 (2008) 1-81
-- Ref: [ohtsuki1996] Ohtsuki, J. Knot Theory Ramifications 5 (1996) 101-115
-- Ref: [garoufalidis2004] Garoufalidis, Geom. Topol. Monogr. 7 (2004) 291-309
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HabiroJetGsFiltrationBridge

open scoped BigOperators
open Finset
open QOU.BraidKnot.FourOneQZeilbergerBarParity
open QOU.QBeta.HabiroTailAction
open QOU.LiftingDescent
open QOU.Core.GradedVolumeTowerFiltration
open MathlibExt.CategoricalPolyJets

/-! ## §1 `(q - 1)^{2m}`-Adic Factorization of the `4₁` Habiro–Kashaev Summands (`[CommRing R]`) -/

section HabiroJetFactorization

variable {R : Type*} [CommRing R]

/-- Finite geometric sum `∑_{j < n} q^j` over `[CommRing R]`. -/
def geomSum (q : R) (n : ℕ) : R :=
  ∑ j ∈ range n, q ^ j

@[simp]
theorem geomSum_zero (q : R) : geomSum q 0 = 0 := by
  simp [geomSum]

theorem sub_one_mul_geomSum (q : R) (n : ℕ) :
    (q - 1) * geomSum q n = q ^ n - 1 := by
  induction n with
  | zero => simp [geomSum]
  | succ k ih =>
      unfold geomSum
      rw [Finset.sum_range_succ, mul_add]
      change (q - 1) * geomSum q k + (q - 1) * q ^ k = q ^ (k + 1) - 1
      rw [ih]
      ring

theorem one_sub_pow_eq_neg_sub_one_mul_geomSum (q : R) (n : ℕ) :
    1 - q ^ n = -(q - 1) * geomSum q n := by
  linear_combination sub_one_mul_geomSum q n

theorem one_sub_unit_inv_pow_eq (q : Rˣ) (n : ℕ) :
    1 - ((q⁻¹ : Rˣ) : R) ^ n = (((q⁻¹ : Rˣ) : R) ^ n) * ((q : R) - 1) * geomSum (q : R) n := by
  have hqi : (q : R) ^ n * (((q⁻¹ : Rˣ) : R) ^ n) = 1 := by
    rw [← mul_pow, Units.mul_inv q, one_pow]
  have hg := sub_one_mul_geomSum (q : R) n
  linear_combination -(((q⁻¹ : Rˣ) : R) ^ n) * hg - hqi

/-- Exact link between `HabiroTailFactor.habiroFactor` and `FourOneQZeilbergerBarParity.habiroFourOneTerm`. -/
theorem habiroFourOneTerm_succ_eq_habiroFactor (q : Rˣ) (m : ℕ) :
    habiroFourOneTerm q (m + 1) = habiroFactor q (m + 1) * habiroFourOneTerm q m := by
  rfl

/-- **Exact `(q - 1)^2` Factorization of Each Bilateral Habiro Factor (`[CommRing R]`):** -/
theorem habiroFactor_jet_square_eq (q : Rˣ) (k : ℕ) :
    habiroFactor q (k + 1) =
      ((q : R) - 1) ^ 2 * (-(((q⁻¹ : Rˣ) : R) ^ (k + 1)) * (geomSum (q : R) (k + 1)) ^ 2) := by
  unfold habiroFactor
  rw [one_sub_pow_eq_neg_sub_one_mul_geomSum (q : R) (k + 1),
    one_sub_unit_inv_pow_eq q (k + 1)]
  ring

/-- Explicit `[CommRing R]` quotient `Q_m(q)` witnessing `T_m(q) = (q - 1)^{2m} Q_m(q)`. -/
def habiroJetQuotient (q : Rˣ) (m : ℕ) : R :=
  ∏ k ∈ range m, (-(((q⁻¹ : Rˣ) : R) ^ (k + 1)) * (geomSum (q : R) (k + 1)) ^ 2)

@[simp]
theorem habiroJetQuotient_zero (q : Rˣ) : habiroJetQuotient q 0 = 1 := by
  simp [habiroJetQuotient]

theorem habiroJetQuotient_succ (q : Rˣ) (m : ℕ) :
    habiroJetQuotient q (m + 1) =
      (-(((q⁻¹ : Rˣ) : R) ^ (m + 1)) * (geomSum (q : R) (m + 1)) ^ 2) * habiroJetQuotient q m := by
  unfold habiroJetQuotient
  rw [Finset.prod_range_succ, mul_comm]

/-- **`(q - 1)^{2m}`-Adic Factorization of the `m`-th Figure-Eight Habiro Summand (`[CommRing R]`):** -/
theorem habiroFourOneTerm_eq_pow_mul_quotient (q : Rˣ) (m : ℕ) :
    habiroFourOneTerm q m = ((q : R) - 1) ^ (2 * m) * habiroJetQuotient q m := by
  induction m with
  | zero => simp [habiroFourOneTerm, habiroJetQuotient]
  | succ k ih =>
      rw [habiroFourOneTerm_succ_eq_habiroFactor, habiroFactor_jet_square_eq, ih,
        habiroJetQuotient_succ]
      have hexp : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [hexp, pow_add]
      ring

/-- Exact ring divisibility `((q : R) - 1) ^ (2 * m) ∣ habiroFourOneTerm q m` over `[CommRing R]`. -/
theorem habiroFourOneTerm_dvd_pow_sub_one (q : Rˣ) (m : ℕ) :
    ((q : R) - 1) ^ (2 * m) ∣ habiroFourOneTerm q m :=
  ⟨habiroJetQuotient q m, habiroFourOneTerm_eq_pow_mul_quotient q m⟩

/-- **Bilateral `q = -1` Habiro Collapse (`kashaevFourOneSum (-1) M = 5` for `M ≥ 2`):**
Whereas a unilateral `(q; q)_m` Habiro series collapses at `q ↦ -1` to `a₀ + 2 a₁`
(`HabiroCollapse.map_habiro_expansion`), the bilateral `4₁` Kashaev–Habiro sum has
`T₀(-1) = 1`, `T₁(-1) = (1 - (-1))(1 - (-1)) = 4`, and `T_m(-1) = 0` for all `m ≥ 2`,
stabilizing to `5` over every `[CommRing R]`. -/
theorem kashaevFourOneSum_at_neg_one {M : ℕ} (hM : 2 ≤ M) :
    kashaevFourOneSum (-1 : Rˣ) M = 5 := by
  have hpow2 : ((-1 : Rˣ) : R) ^ 2 = 1 := by
    simp
  have htrunc := kashaevFourOneSum_truncates_at_root (q := (-1 : Rˣ)) (N := 2) (M := M)
    (by decide) hpow2 hM
  rw [htrunc]
  have hinv : (((-1 : Rˣ)⁻¹ : Rˣ) : R) = -1 := by
    apply Units.mul_right_inj (-1 : Rˣ) |>.mp
    have hmul : ((-1 : Rˣ) : R) * (((-1 : Rˣ)⁻¹ : Rˣ) : R) = 1 := Units.mul_inv (-1 : Rˣ)
    simp only [Units.val_neg, Units.val_one] at hmul ⊢
    linear_combination hmul
  unfold kashaevFourOneSum
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_zero]
  simp only [habiroFourOneTerm, hinv, Units.val_neg, Units.val_one]
  ring

end HabiroJetFactorization

/-! ## §2 Formal `PowerSeries R` (`q = 1 + X`) Ohtsuki Stabilization & `(-1)^m (m!)^2` Gevrey-2 Coefficient -/

section FormalOhtsukiJetSeries

/-- Formal inverse `∑_{n ≥ 0} (-1)^n X^n` of `1 + X` in `PowerSeries R` over `[CommRing R]`. -/
noncomputable def oneAddXInv (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun n => (-1 : R) ^ n

@[simp]
theorem coeff_oneAddXInv {R : Type*} [CommRing R] (n : ℕ) :
    PowerSeries.coeff (R := R) n (oneAddXInv R) = (-1 : R) ^ n :=
  PowerSeries.coeff_mk n _

theorem coeff_X_mul_zero {R : Type*} [CommRing R] (f : PowerSeries R) :
    PowerSeries.coeff (R := R) 0 (PowerSeries.X * f) = 0 := by
  rw [PowerSeries.coeff_mul]
  simp

theorem coeff_X_mul_succ {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff (R := R) (n + 1) (PowerSeries.X * f) =
      PowerSeries.coeff (R := R) n f := by
  simp

theorem one_add_X_mul_oneAddXInv (R : Type*) [CommRing R] :
    (1 + PowerSeries.X) * oneAddXInv R = 1 := by
  ext n
  cases n with
  | zero =>
      rw [add_mul, one_mul, map_add, coeff_oneAddXInv, coeff_X_mul_zero]
      simp
  | succ k =>
      rw [add_mul, one_mul, map_add, coeff_oneAddXInv, coeff_X_mul_succ, coeff_oneAddXInv]
      have h1 : PowerSeries.coeff (R := R) (k + 1) (1 : PowerSeries R) = 0 := by
        simp [PowerSeries.coeff_one]
      rw [h1, pow_succ]
      ring

/-- Explicit unit `1 + X ∈ (PowerSeries R)ˣ` over any `[CommRing R]`. -/
noncomputable def oneAddXUnit (R : Type*) [CommRing R] : (PowerSeries R)ˣ where
  val := 1 + PowerSeries.X
  inv := oneAddXInv R
  val_inv := one_add_X_mul_oneAddXInv R
  inv_val := by rw [mul_comm, one_add_X_mul_oneAddXInv R]

theorem coeff_X_pow_mul_lt {R : Type*} [CommRing R] (d : ℕ) (g : PowerSeries R)
    {n : ℕ} (hn : n < d) :
    PowerSeries.coeff (R := R) n (PowerSeries.X ^ d * g) = 0 := by
  induction d generalizing n g with
  | zero => omega
  | succ k ih =>
      rw [pow_succ', mul_assoc]
      cases n with
      | zero => exact coeff_X_mul_zero _
      | succ m =>
          rw [coeff_X_mul_succ]
          exact ih g (by omega)

theorem coeff_X_pow_mul_self {R : Type*} [CommRing R] (d : ℕ) (g : PowerSeries R) :
    PowerSeries.coeff (R := R) d (PowerSeries.X ^ d * g) =
      PowerSeries.constantCoeff g := by
  induction d generalizing g with
  | zero => simp
  | succ k ih =>
      rw [pow_succ', mul_assoc, coeff_X_mul_succ]
      exact ih g

/-- **`(q - 1)`-Adic Jet Vanishing Below `2m` (`habiroFourOneTerm_oneAddX_vanish_below`):**
At `q = 1 + X ∈ (PowerSeries R)ˣ`, all coefficients of degree `n < 2m` of `T_m(1 + X)` vanish. -/
theorem habiroFourOneTerm_oneAddX_vanish_below {R : Type*} [CommRing R] (m : ℕ)
    {n : ℕ} (hn : n < 2 * m) :
    PowerSeries.coeff (R := R) n (habiroFourOneTerm (oneAddXUnit R) m) = 0 := by
  rw [habiroFourOneTerm_eq_pow_mul_quotient]
  have hsub : ((oneAddXUnit R : PowerSeries R) - 1) = PowerSeries.X := by
    change (1 + PowerSeries.X) - 1 = PowerSeries.X
    ring
  rw [hsub]
  exact coeff_X_pow_mul_lt (2 * m) _ hn

/-- **Bridge to `QOU.Core.Error.jetFiltration R` (`GradedVolumeTowerFiltration`):**
The coefficient sequence of `habiroFourOneTerm (oneAddXUnit R) m` sits at filtration depth `≥ 2m`. -/
theorem habiroFourOneTerm_jetFiltration_depth_ge {R : Type*} [CommRing R] (m : ℕ) :
    ((2 * m : ℕ) : WithTop ℕ) ≤
      (QOU.Core.Error.jetFiltration R).depth
        (fun n => PowerSeries.coeff (R := R) n (habiroFourOneTerm (oneAddXUnit R) m)) := by
  rw [jetFiltration_depth_iff_coeff_zero]
  intro n hn
  rw [coeff_towerPowerSeries]
  exact habiroFourOneTerm_oneAddX_vanish_below m hn

private theorem prod_neg_succ_sq_eq_signed_factorial_sq {R : Type*} [CommRing R] (m : ℕ) :
    (∏ k ∈ range m, (-(((k : R) + 1) ^ 2))) = (-1 : R) ^ m * ((Nat.factorial m : R) ^ 2) := by
  induction m with
  | zero => simp
  | succ k ih =>
      rw [Finset.prod_range_succ, ih, Nat.factorial_succ, pow_succ]
      push_cast
      ring

/-- **Exact Leading Ohtsuki–Vassiliev Coefficient (`[X^{2m}] T_m(1 + X) = (-1)^m (m!)^2`):**
Over every `[CommRing R]`, the first potentially non-zero jet coefficient of `T_m(1 + X)` occurs at
degree `2m` and equals `(-1)^m (m!)^2`, exhibiting the exact Gevrey-2 factorial growth of the
perturbative `(q - 1)` expansion alongside `2m`-adic jet convergence. -/
theorem habiroFourOneTerm_oneAddX_leading_coeff {R : Type*} [CommRing R] (m : ℕ) :
    PowerSeries.coeff (R := R) (2 * m) (habiroFourOneTerm (oneAddXUnit R) m) =
      (-1 : R) ^ m * ((Nat.factorial m : R) ^ 2) := by
  rw [habiroFourOneTerm_eq_pow_mul_quotient]
  have hsub : ((oneAddXUnit R : PowerSeries R) - 1) = PowerSeries.X := by
    change (1 + PowerSeries.X) - 1 = PowerSeries.X
    ring
  rw [hsub, coeff_X_pow_mul_self]
  unfold habiroJetQuotient
  rw [map_prod]
  let cc : PowerSeries R →+* R := PowerSeries.constantCoeff
  have hconst_val : cc (oneAddXUnit R : PowerSeries R) = 1 := by
    change PowerSeries.constantCoeff (1 + PowerSeries.X : PowerSeries R) = 1
    simp
  have hconst_inv : cc (((oneAddXUnit R)⁻¹ : (PowerSeries R)ˣ) : PowerSeries R) = 1 := by
    change PowerSeries.constantCoeff (oneAddXInv R) = 1
    rw [← PowerSeries.coeff_zero_eq_constantCoeff]
    simp
  have hgeom : ∀ k : ℕ,
      cc (geomSum (oneAddXUnit R : PowerSeries R) (k + 1)) = (k : R) + 1 := by
    intro k
    unfold geomSum
    rw [map_sum]
    have hones : (∑ j ∈ range (k + 1),
        (cc (oneAddXUnit R : PowerSeries R)) ^ j) =
        ∑ _j ∈ range (k + 1), (1 : R) := by
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [hconst_val, one_pow]
    simp only [map_pow]
    rw [hones, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
    push_cast
    ring
  have hprod :
      (∏ x ∈ range m,
        PowerSeries.constantCoeff
          (-((((oneAddXUnit R)⁻¹ : (PowerSeries R)ˣ) : PowerSeries R) ^ (x + 1)) *
            geomSum (oneAddXUnit R : PowerSeries R) (x + 1) ^ 2)) =
      ∏ k ∈ range m, (-(((k : R) + 1) ^ 2)) := by
    refine Finset.prod_congr rfl fun k _ => ?_
    change cc _ = _
    rw [map_mul, map_neg, map_pow, map_pow, hconst_inv, hgeom k, one_pow]
    ring
  rw [hprod]
  exact prod_neg_succ_sq_eq_signed_factorial_sq m

/-- **Exact Finite-Cutoff Stabilization of Ohtsuki–Habiro Jet Coefficients (`[CommRing R]`):**
For any jet order `n : ℕ` and any two Habiro truncation cutoffs `M₁, M₂` satisfying `n < 2 * M₁`
and `n < 2 * M₂`, `[X^n] J_{M₁}(4₁; 1 + X) = [X^n] J_{M₂}(4₁; 1 + X)`. -/
theorem ohtsuki_jet_coeff_stabilizes {R : Type*} [CommRing R] {n M₁ M₂ : ℕ}
    (hM₁ : n < 2 * M₁) (hM₂ : n < 2 * M₂) :
    PowerSeries.coeff (R := R) n (kashaevFourOneSum (oneAddXUnit R) M₁) =
      PowerSeries.coeff (R := R) n (kashaevFourOneSum (oneAddXUnit R) M₂) := by
  have hto_min : ∀ {M : ℕ}, n < 2 * M →
      PowerSeries.coeff (R := R) n (kashaevFourOneSum (oneAddXUnit R) M) =
        PowerSeries.coeff (R := R) n (kashaevFourOneSum (oneAddXUnit R) (n / 2 + 1)) := by
    intro M hM
    unfold kashaevFourOneSum
    rw [map_sum, map_sum]
    have hle : n / 2 + 1 ≤ M := by omega
    symm
    refine Finset.sum_subset (Finset.range_mono hle) fun m _ hnot => ?_
    have hm_ge : n / 2 + 1 ≤ m := Nat.le_of_not_lt (by simpa using hnot)
    exact habiroFourOneTerm_oneAddX_vanish_below m (by omega)
  rw [hto_min hM₁, hto_min hM₂]

/-- Borel-divided alternating exponential jet `∑_{m ≥ 0} (-1)^m X^m / m! ∈ PowerSeries ℚ`
obtained by dividing the leading Habiro coefficient `(-1)^m (m!)^2` by `(m!)^3`. -/
noncomputable def habiroBorelAltExp : PowerSeries ℚ :=
  PowerSeries.mk fun m => (-1 : ℚ) ^ m / (Nat.factorial m : ℚ)

/-- **Prime-Denominator Obstruction on the Borel-Divided Habiro Jet (`CategoricalPolyJets` Bridge):**
Applying `CategoricalPolyJets.not_isEisensteinJet_of_prime_unit_div` proves
`¬ IsEisensteinJet habiroBorelAltExp`: every prime `p ≥ 3` divides `p!` while `(-1)^p` has square
`1`, so even after Borel factorial division the resurgent jet cannot come from an algebraic power
series over `ℚ`. -/
theorem not_isEisensteinJet_habiroBorelAltExp :
    ¬ IsEisensteinJet habiroBorelAltExp := by
  refine not_isEisensteinJet_of_prime_unit_div 3 fun p hp _ => ?_
  refine ⟨(-1 : ℤ) ^ p, p.factorial, ?_, Nat.factorial_ne_zero p, hp.dvd_factorial.mpr le_rfl, ?_⟩
  · rw [← mul_pow]
    norm_num
  · simp [habiroBorelAltExp, PowerSeries.coeff_mk]

/-- Denominator-free form of the Borel-divided alternating jet:
`m! · [X^m] habiroBorelAltExp = (-1)^m`. In the divided-power basis
`X^{[m]} = X^m/m!` the coefficients are the signs `(-1)^m`; the `ℚ` form is kept
because the Eisenstein obstruction above is a statement about its denominators
(bean qou-dk7p). -/
theorem coeff_habiroBorelAltExp_mul_factorial (m : ℕ) :
    PowerSeries.coeff m habiroBorelAltExp * (Nat.factorial m : ℚ) = (-1 : ℚ) ^ m := by
  simp only [habiroBorelAltExp, PowerSeries.coeff_mk]
  exact div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr m.factorial_ne_zero)

end FormalOhtsukiJetSeries

/-! ## §3 Gröbner–Shirshov Descending Filtration Strata & Cleared `q`-Plancherel Prefix Algebra -/

section GroebnerShirshovPrefixFiltration

/-- Descending `ℕ`-indexed submodule filtration `J⁰ ⊇ J¹ ⊇ J² ⊇ ⋯` over `[CommRing R]`. -/
structure DescendingGsFiltration (R M : Type*) [CommRing R] [AddCommGroup M] [Module R M] where
  stratum : ℕ → Submodule R M
  antitone_stratum : Antitone stratum

namespace DescendingGsFiltration

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
variable (F : DescendingGsFiltration R M)

theorem step_le (k : ℕ) : F.stratum (k + 1) ≤ F.stratum k :=
  F.antitone_stratum (Nat.le_succ k)

theorem shift_le (k d : ℕ) : F.stratum (k + d) ≤ F.stratum k :=
  F.antitone_stratum (Nat.le_add_right k d)

/-- Next-grade submodule `J^{k+1}` pulled back inside `J^k`. -/
def nextSubmodule (k : ℕ) : Submodule R (F.stratum k) :=
  (F.stratum (k + 1)).comap (F.stratum k).subtype

/-- Canonical `R`-linear Gröbner–Shirshov symbol map `σ_k : J^k →ₗ[R] J^k / J^{k+1}`. -/
def gsSymbolProj (k : ℕ) :
    F.stratum k →ₗ[R] (F.stratum k ⧸ F.nextSubmodule k) :=
  Submodule.mkQ (F.nextSubmodule k)

/-- **Exactness of the GS Symbol Projection:** `σ_k(x) = 0 ↔ (x : M) ∈ J^{k+1}`, formalizing that
the symbol map isolates the grade-`k` component and projects residual error strictly into `J^{k+1}`. -/
theorem gsSymbolProj_eq_zero_iff (k : ℕ) (x : F.stratum k) :
    F.gsSymbolProj k x = 0 ↔ (x : M) ∈ F.stratum (k + 1) := by
  unfold gsSymbolProj nextSubmodule
  rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, Submodule.mem_comap]
  rfl

/-- **Three-Strand Index-Alignment Fact (`conj:jet-prefix-gb-filtration`):**
For every `k ≥ 3`, the shifted stratum pair `(J^{k-3}, J^{k-2})` satisfies `(k - 3) + 1 = k - 2`
(stratum width `1`) and `J^{k-2} ≤ J^{k-3}`. -/
theorem threeStrand_stratum_width_one {k : ℕ} (hk : 3 ≤ k) :
    (k - 3) + 1 = k - 2 ∧ F.stratum (k - 2) ≤ F.stratum (k - 3) := by
  have heq : (k - 3) + 1 = k - 2 := by omega
  exact ⟨heq, heq ▸ F.step_le (k - 3)⟩

end DescendingGsFiltration

end GroebnerShirshovPrefixFiltration

section ClearedPlancherelPrefix

open QOU.MathlibExt.QPlancherel
open QOU.BraidKnot

variable {Λ R : Type*} [CommRing R]

/-- **Cleared-Denominator `[CommRing R]` Formulation of `conj:jet-prefix-gb-filtration`:**
Replacing `w_λ = dq(λ)^2 / Z_q(s)` and clearing denominators over `[CommRing R]` yields the
division-free relation `a_k * ∑_{λ ∈ s} dq(λ)^2 * dimRes(λ) = Z_q(s) * trM`. -/
def ClearedGsPrefixEval [QDimension Λ R] (s : Finset Λ) (dimRes : Λ → R) (a_k trM : R) : Prop :=
  a_k * jetCharacterNumerator s dimRes =
    qPartitionFunctionOn (Λ' := Λ) (R' := R) s * trM

/-- Linearity in `(a_k, trM)` at fixed restriction-multiplicity profile `dimRes`. -/
theorem clearedGsPrefixEval_add [QDimension Λ R] {s : Finset Λ} {dimRes : Λ → R}
    {a₁ tr₁ a₂ tr₂ : R}
    (h₁ : ClearedGsPrefixEval s dimRes a₁ tr₁)
    (h₂ : ClearedGsPrefixEval s dimRes a₂ tr₂) :
    ClearedGsPrefixEval s dimRes (a₁ + a₂) (tr₁ + tr₂) := by
  unfold ClearedGsPrefixEval at *
  linear_combination h₁ + h₂

/-- **Unit-Restriction Collapse (`dimRes ≡ 1 ⟹ a_k = trM` under `IsLeftRegular Z_q(s)`):**
When every block on `s` has unit restriction multiplicity `dimRes λ = 1` and the partition sum
`Z_q(s)` is left-regular (no `[Field]` needed!), `ClearedGsPrefixEval` forces `a_k = trM`. -/
theorem clearedGsPrefixEval_eq_of_unit_dimRes [QDimension Λ R] {s : Finset Λ}
    {dimRes : Λ → R} {a_k trM : R}
    (hunit : ∀ lam ∈ s, dimRes lam = 1)
    (hreg : IsLeftRegular (qPartitionFunctionOn (Λ' := Λ) (R' := R) s))
    (heval : ClearedGsPrefixEval s dimRes a_k trM) :
    a_k = trM := by
  unfold ClearedGsPrefixEval at heval
  have hnum : jetCharacterNumerator s dimRes = qPartitionFunctionOn (Λ' := Λ) (R' := R) s := by
    calc
      jetCharacterNumerator s dimRes = jetCharacterNumerator s (fun _ => (1 : R)) := by
        unfold jetCharacterNumerator
        refine Finset.sum_congr rfl fun lam hlam => ?_
        rw [hunit lam hlam]
      _ = qPartitionFunctionOn (Λ' := Λ) (R' := R) s := jetCharacterNumerator_one s
  rw [hnum, mul_comm a_k] at heval
  exact hreg heval

/-- **Non-Vacuity / Free-Data Refutability over `[CommRing R]`:**
Whenever `s = ∅` and `a_k` is arbitrary, `jetCharacterNumerator ∅` and `qPartitionFunctionOn ∅`
both vanish; at a singleton with unit `dq = 1` and `dimRes = 1`, `a_k = 1` and `trM = 0` is
refuted over every `[Nontrivial R]`. -/
theorem not_clearedGsPrefixEval_singleton_mismatch [Nontrivial R] :
    letI : QDimension Unit R := ⟨fun _ => 1⟩
    ¬ ClearedGsPrefixEval ({()} : Finset Unit) (fun _ => (1 : R)) (1 : R) (0 : R) := by
  letI : QDimension Unit R := ⟨fun _ => 1⟩
  intro h
  unfold ClearedGsPrefixEval jetCharacterNumerator qPartitionFunctionOn at h
  simp at h

end ClearedPlancherelPrefix

end QOU.BraidsAndKnots.HabiroJetGsFiltrationBridge
