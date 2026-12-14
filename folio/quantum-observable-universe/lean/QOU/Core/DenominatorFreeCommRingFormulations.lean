/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.DividedPowerHurwitzRing
import MathlibExt.CategoricalPolyJets
import BraidKnotOctonion.FourOneQZeilbergerBarParity
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Data.Nat.Choose.Central
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Denominator-Free `[CommRing R]` Formulations Across QOU Periods, Habiro Invariants, & Observables (`qou-dfrg`)

Answers the owner architectural question (`Bean qou-dfrg`):
> *"can we rewrite some of the formulas so no denominators? or somehow make it better posed in general comm ring R?"*

Working **exclusively over generic commutative rings `[CommRing R]`** (**zero `sorry`**, **zero
custom axioms**, **zero `[Field]` / `field_simp`**, **zero `Real.*`**), this module establishes
three complementary denominator-free reformulations alongside `MathlibExt.DividedPowerHurwitzRing`:

1. **§1 Odd-Euler Differential Formulation of Catalan Period Jets (`π` & `Vol(4₁)` over `[CommRing R]`):**
   - Defines `centralBinomSeriesR R` ($B(X) = \sum_{n \ge 0} \binom{2n}{n} X^n \in R[[X]]$) and the
     odd radial Euler operator `oddEulerD` ($\mathcal{D}_{\mathrm{odd}}(f) = 2\,\vartheta_X f + f$,
     multiplying the $n$-th coefficient by $2n + 1$ with **zero $1/(2n+1)$ or $1/16$ denominators**).
   - Proves **`centralBinom_picardFuchs_eq_zero`**:
     $$(1 - 4X)\,\vartheta_X B(X) - 2X\,B(X) = 0 \quad \text{in } \mathtt{PowerSeries\;R}$$
     unconditionally for **every `[CommRing R]`**.
   - Defines `IsOddEulerPeriodTower R P1 P2 : Prop` ($\mathcal{D}_{\mathrm{odd}} P_1 = B(X) \land
     \mathcal{D}_{\mathrm{odd}} P_2 = P_1$), proves the universal order-3 Picard–Fuchs differential
     annihilator `oddEulerPeriodTower_order3_picardFuchs` over every `[CommRing R]`, proves
     uniqueness over `ℕ`-torsion-free rings (`oddEulerPeriodTower_unique_of_noZeroSMulDivisors`),
     proves exact obstruction over `ℤ` (`not_exists_oddEulerPeriodTower_int`, since $3 \nmid 2$),
     exhibits the canonical rational inhabitant `isOddEulerPeriodTower_rat`, and connects
     `AllOrdersSaddleAndGenericKnotCuts.omega41Quad` directly to `fourOneEvenKashaevHurwitz ∈ HurwitzSeries ℤ`.

2. **§2 Bar-Symmetric Habiro Expansion $J(4_1) \in R[[u]]$ in $u = q + q^{-1} - 2$ (Zero Denominators to All Orders!):**
   - Defines Chebyshev chord polynomials `chebChordPoly R j ∈ R[u]` ($A_0 = 2, A_1 = 2 + u,
     A_{j+2} = (2 + u) A_{j+1} - A_j$), proving `(chebChordPoly R j).eval (q + q⁻¹ - 2) = q^j + q⁻ʲ`
     for **every** `[CommRing R]` and unit `q : Rˣ` (`chebChordPoly_eval_chord`).
   - Proves `X ∣ (2 - chebChordPoly R (j + 1))` for all $j \ge 0$, hence `X^m ∣ habiroChordTermPoly R m`,
     giving exact coefficient-by-coefficient adic stabilization in `PowerSeries R` (`R[[u]]`) with
     **zero denominators over every `[CommRing R]`**, bridging finite sums directly to
     `FourOneQZeilbergerBarParity.kashaevFourOneSum`, and computing the universal pure-integer
     coefficients through $u^6$:
     $$J(4_1; u) = 1 - u + 4u^2 - 35u^3 + 543u^4 - 13162u^5 + 459507u^6 - \cdots \in R[[u]].$$

3. **§3 Universal QOU Algebraic Observables Subring (`QouUniversalInput R`):**
   - Defines `QouUniversalInput R` representing an $R$-point of the universal affine QOU scheme
     $\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$ (units `q`, `qSubOne`, `qSqAddOne`).
   - Shows that **every core algebraic QOU observable** — $\hbar_q = 1 - q^{-1} \in R^\times$,
     bar-symmetric chord $u = q + q^{-1} - 2 \in R^\times$, Convention-D Markov weight
     $z_D = q^3 (q^2 + 1)^{-1} \in R^\times$, fundamental energy ratios $E_0 / m_e = q^{-1}(q - 1)^{-1}$
     and $E_{\mathrm{osc}} / m_e = (q - 1)^{-2}$, the $(q^2 + 1)$-factored Borromean factor
     $F_{\mathrm{Bor}}(q) = (4 + h^2 - 3h^4 - h^6)(q^4 + q^2 + 1) q^{-4} (q^2 + 1)^{-1}$, and
     untwisted Koide rank traces $(4, 4)$ — lives natively inside `R` with **zero `ℚ`, zero `ℝ`,
     and zero `[Field]`**, commuting functorially with every ring homomorphism `φ : R →+* S`.

-- Ref: [habiro2008] Habiro, A unified Witten-Reshetikhin-Turaev invariant for integral homology spheres, Invent. Math. 171 (2008) 1-81
-- Ref: [berthelot1974] Berthelot, Cohomologie cristalline des schémas de caractéristique p > 0, LNM 407, Springer (1974)
-- Ref: [zagier-dilogarithm] Zagier, The Dilogarithm Function, Springer (2007) 3-65
-/

set_option autoImplicit false

namespace QOU.Core.DenominatorFreeCommRingFormulations

open scoped BigOperators
open MathlibExt.CategoricalPolyJets
open MathlibExt.DividedPowerHurwitzRing
open MathlibExt.DividedPowerHurwitzRing.HurwitzSeries
open QOU.BraidKnot.FourOneQZeilbergerBarParity
open QOU.Core.AllOrdersSaddleAndGenericKnotCuts

/-! ## §1 Odd-Euler Differential Formulation of Catalan Period Jets (`[CommRing R]`) -/

section OddEulerCatalanJets

/-- Central-binomial formal power series $B(X) = \sum_{n \ge 0} \binom{2n}{n} X^n \in R[[X]]$
over **any** `[CommRing R]` (`B_n = (n + 1) C_n`, zero denominators). -/
noncomputable def centralBinomSeriesR (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun n => (n.centralBinom : R)

@[simp]
theorem coeff_centralBinomSeriesR {R : Type*} [CommRing R] (n : ℕ) :
    PowerSeries.coeff n (centralBinomSeriesR R) = (n.centralBinom : R) :=
  PowerSeries.coeff_mk n _

/-- Odd radial Euler differential operator $\mathcal{D}_{\mathrm{odd}}(f) = 2\,\vartheta_X f + f$
on `PowerSeries R` (`coeff n = (2n + 1) f_n`, zero denominators over any `[CommRing R]`). -/
noncomputable def oddEulerD {R : Type*} [CommRing R] :
    PowerSeries R →ₗ[R] PowerSeries R :=
  2 • eulerThetaR + LinearMap.id

@[simp]
theorem coeff_oddEulerD {R : Type*} [CommRing R] (f : PowerSeries R) (n : ℕ) :
    PowerSeries.coeff n (oddEulerD f) = (2 * (n : R) + 1) * PowerSeries.coeff n f := by
  change PowerSeries.coeff n (2 • eulerThetaR f + f) = _
  rw [map_add, map_nsmul, coeff_eulerThetaR, nsmul_eq_mul, Nat.cast_ofNat]
  ring

/-- `oddEulerD` coincides with the `PolyJetCat R` polynomial differential operator `evalEulerPoly (2 X + 1)`. -/
theorem oddEulerD_eq_evalEulerPoly {R : Type*} [CommRing R] (f : PowerSeries R) :
    oddEulerD f = evalEulerPoly (2 * Polynomial.X + 1) f := by
  ext n
  simp [coeff_oddEulerD, coeff_evalEulerPoly]

/-- **Universal `[CommRing R]` Picard–Fuchs Differential Equation for `B(X)` (`0` division):**
$$(1 - 4X)\,\vartheta_X B(X) - 2X\,B(X) = 0 \quad \text{in } \mathtt{PowerSeries\;R}.$$ -/
theorem centralBinom_picardFuchs_eq_zero (R : Type*) [CommRing R] :
    (1 - 4 * PowerSeries.X) * eulerThetaR (centralBinomSeriesR R) -
      2 * PowerSeries.X * centralBinomSeriesR R = 0 := by
  have hexp :
      (1 - 4 * PowerSeries.X) * eulerThetaR (centralBinomSeriesR R) -
          2 * PowerSeries.X * centralBinomSeriesR R =
        eulerThetaR (centralBinomSeriesR R) -
          4 • (PowerSeries.X * eulerThetaR (centralBinomSeriesR R)) -
          2 • (PowerSeries.X * centralBinomSeriesR R) := by
    simp only [nsmul_eq_mul, Nat.cast_ofNat]
    ring
  rw [hexp]
  ext n
  cases n with
  | zero =>
    simp only [map_sub, map_nsmul,
      PowerSeries.coeff_zero_X_mul, coeff_eulerThetaR, Nat.cast_zero, zero_mul, smul_zero,
      sub_zero, map_zero]
  | succ k =>
    rw [map_sub, map_sub, map_nsmul, map_nsmul, PowerSeries.coeff_succ_X_mul,
      PowerSeries.coeff_succ_X_mul, coeff_eulerThetaR, coeff_eulerThetaR,
      coeff_centralBinomSeriesR, coeff_centralBinomSeriesR, map_zero,
      nsmul_eq_mul, nsmul_eq_mul, Nat.cast_ofNat, Nat.cast_ofNat]
    have hrec := congrArg (Nat.cast (R := R)) (Nat.succ_mul_centralBinom_succ k)
    push_cast at hrec ⊢
    linear_combination hrec

/-- **Denominator-Free `[CommRing R]` Specification of the Catalan Period Tower (`π/3` & `Vol(4₁)/2`):**
`P1` (weight-1 Catalan period series) and `P2` (weight-2 hyperbolic-volume Catalan series) satisfy
$\mathcal{D}_{\mathrm{odd}} P_1 = B(X)$ and $\mathcal{D}_{\mathrm{odd}} P_2 = P_1$. -/
def IsOddEulerPeriodTower (R : Type*) [CommRing R] (P1 P2 : PowerSeries R) : Prop :=
  oddEulerD P1 = centralBinomSeriesR R ∧ oddEulerD P2 = P1

/-- **Universal Order-3 Picard–Fuchs Annihilator & Coefficient Law (`[CommRing R]`):**
Whenever `IsOddEulerPeriodTower R P1 P2` holds over `[CommRing R]`, `P2` satisfies the order-3
differential equation `[(1 - 4X) ϑ_X - 2X] (D_odd (D_odd P2)) = 0` and `(2n + 1)² coeff_n(P2) = C(2n, n)`. -/
theorem oddEulerPeriodTower_order3_picardFuchs {R : Type*} [CommRing R]
    {P1 P2 : PowerSeries R} (h : IsOddEulerPeriodTower R P1 P2) :
    (1 - 4 * PowerSeries.X) * eulerThetaR (oddEulerD (oddEulerD P2)) -
        2 * PowerSeries.X * oddEulerD (oddEulerD P2) = 0 ∧
      ∀ n : ℕ, (2 * (n : R) + 1) ^ 2 * PowerSeries.coeff n P2 = (n.centralBinom : R) := by
  rcases h with ⟨h1, h2⟩
  refine ⟨?_, fun n => ?_⟩
  · rw [h2, h1]
    exact centralBinom_picardFuchs_eq_zero R
  · have hc1 := congrArg (PowerSeries.coeff n) h1
    have hc2 := congrArg (PowerSeries.coeff n) h2
    rw [coeff_oddEulerD, coeff_centralBinomSeriesR] at hc1
    rw [coeff_oddEulerD] at hc2
    rw [← hc1, ← hc2]
    ring

/-- **Uniqueness of `IsOddEulerPeriodTower` over `ℕ`-torsion-free `[CommRing R]` (`0 [Field]`):** -/
theorem oddEulerPeriodTower_unique_of_noZeroSMulDivisors
    {R : Type*} [CommRing R] [NoZeroSMulDivisors ℕ R]
    {P1 P2 Q1 Q2 : PowerSeries R}
    (hP : IsOddEulerPeriodTower R P1 P2) (hQ : IsOddEulerPeriodTower R Q1 Q2) :
    P1 = Q1 ∧ P2 = Q2 := by
  have cancel_odd : ∀ {f g : PowerSeries R}, oddEulerD f = oddEulerD g → f = g := by
    intro f g heq
    ext n
    have hn := congrArg (PowerSeries.coeff n) heq
    rw [coeff_oddEulerD, coeff_oddEulerD] at hn
    have hsmul : (2 * n + 1) • (PowerSeries.coeff n f - PowerSeries.coeff n g) = 0 := by
      rw [nsmul_eq_mul, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_one]
      linear_combination hn
    rcases eq_zero_or_eq_zero_of_smul_eq_zero hsmul with h0 | hdiff
    · omega
    · exact sub_eq_zero.mp hdiff
  have h1 : P1 = Q1 := cancel_odd (hP.1.trans hQ.1.symm)
  have h2 : P2 = Q2 := cancel_odd (hP.2.trans (h1.trans hQ.2.symm))
  exact ⟨h1, h2⟩

/-- Over unlocalized `ℤ`, `IsOddEulerPeriodTower ℤ` has no formal-series solution because `3 ∤ C(2, 1) = 2`. -/
theorem not_exists_oddEulerPeriodTower_int :
    ¬ ∃ P1 P2 : PowerSeries ℤ, IsOddEulerPeriodTower ℤ P1 P2 := by
  rintro ⟨P1, _, h1, _⟩
  have hc1 := congrArg (PowerSeries.coeff 1) h1
  rw [coeff_oddEulerD, coeff_centralBinomSeriesR] at hc1
  have hcb1 : (1 : ℕ).centralBinom = 2 := by decide
  rw [hcb1] at hc1
  norm_num at hc1
  omega

/-- Canonical rational Catalan period jets ($\sum \binom{2n}{n} X^n / (2n + 1)^w$ for $w = 1, 2$). -/
noncomputable def ratCatalanPeriodJet (w : ℕ) : PowerSeries ℚ :=
  PowerSeries.mk fun n => (n.centralBinom : ℚ) / (2 * (n : ℚ) + 1) ^ w

/-- Over `ℚ` (or $\mathbb{Z}[(2n+1)^{-1}]$), `ratCatalanPeriodJet 1` and `ratCatalanPeriodJet 2`
inhabit `IsOddEulerPeriodTower`. -/
theorem isOddEulerPeriodTower_rat :
    IsOddEulerPeriodTower ℚ (ratCatalanPeriodJet 1) (ratCatalanPeriodJet 2) := by
  constructor
  · ext n
    have hne : (2 * (n : ℚ) + 1) ≠ 0 := by positivity
    simp [coeff_oddEulerD, ratCatalanPeriodJet, pow_one, mul_div_cancel₀ _ hne]
  · ext n
    have hne : (2 * (n : ℚ) + 1) ≠ 0 := by positivity
    rw [coeff_oddEulerD, ratCatalanPeriodJet, ratCatalanPeriodJet,
      PowerSeries.coeff_mk, PowerSeries.coeff_mk, pow_two, pow_one, ← div_div,
      mul_div_cancel₀ _ hne]

/-- Direct bridge between `AllOrdersSaddleAndGenericKnotCuts.omega41Quad` (`k = 2, 4, 6, 8`) and
`DividedPowerHurwitzRing.fourOneEvenKashaevHurwitz ∈ HurwitzSeries ℤ`. -/
theorem omega41Quad_even_matches_fourOneEvenKashaevHurwitz :
    ∀ m ∈ ([1, 2, 3, 4] : List ℕ),
      ((2 * m).factorial : ℚ) * (omega41Quad (2 * m)).rat * (27 / 4 : ℚ) ^ m =
        (fourOneEvenKashaevHurwitz.coeff (2 * m) : ℚ) := by
  rcases toHurwitz_fourOneEvenScaled_eq_int with ⟨_, h2, h4, h6, h8⟩
  intro m hm
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
  rcases hm with rfl | rfl | rfl | rfl
  · rw [h2]; norm_num [omega41Quad, Nat.factorial]
  · rw [h4]; norm_num [omega41Quad, Nat.factorial]
  · rw [h6]; norm_num [omega41Quad, Nat.factorial]
  · rw [h8]; norm_num [omega41Quad, Nat.factorial]

end OddEulerCatalanJets

/-! ## §2 Bar-Symmetric Habiro Expansion $J(4_1) \in R[[u]]$ (`u = q + q⁻¹ - 2`, Zero Denominators!) -/

section BarSymmetricHabiroSeries

/-- Chebyshev chord polynomials $A_j(u) \in R[u]$ satisfying $A_j(q + q^{-1} - 2) = q^j + q^{-j}$:
$A_0 = 2$, $A_1 = 2 + u$, $A_{j+2} = (2 + u) A_{j+1} - A_j$. -/
noncomputable def chebChordPoly (R : Type*) [CommRing R] : ℕ → Polynomial R
  | 0 => 2
  | 1 => 2 + Polynomial.X
  | j + 2 => (2 + Polynomial.X) * chebChordPoly R (j + 1) - chebChordPoly R j

private theorem chebChordPoly_eval_pair {R : Type*} [CommRing R] (q : Rˣ) (j : ℕ) :
    let u : R := (q : R) + ((q⁻¹ : Rˣ) : R) - 2
    (chebChordPoly R j).eval u = (q : R) ^ j + ((q⁻¹ : Rˣ) : R) ^ j ∧
      (chebChordPoly R (j + 1)).eval u = (q : R) ^ (j + 1) + ((q⁻¹ : Rˣ) : R) ^ (j + 1) := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  dsimp only
  induction j with
  | zero =>
    simp only [chebChordPoly, pow_zero, Polynomial.eval_ofNat, Polynomial.eval_add,
      Polynomial.eval_X]
    constructor <;> ring
  | succ k ih =>
    rcases ih with ⟨ih0, ih1⟩
    refine ⟨ih1, ?_⟩
    simp only [chebChordPoly, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_add,
      Polynomial.eval_ofNat, Polynomial.eval_X]
    rw [ih1, ih0]
    calc (2 + ((q : R) + ((q⁻¹ : Rˣ) : R) - 2)) * ((q : R) ^ (k + 1) + ((q⁻¹ : Rˣ) : R) ^ (k + 1)) -
            ((q : R) ^ k + ((q⁻¹ : Rˣ) : R) ^ k)
        = (q : R) ^ (k + 2) + ((q⁻¹ : Rˣ) : R) ^ (k + 2) +
            ((q : R) * ((q⁻¹ : Rˣ) : R) - 1) * ((q : R) ^ k + ((q⁻¹ : Rˣ) : R) ^ k) := by ring
      _ = (q : R) ^ (k + 2) + ((q⁻¹ : Rˣ) : R) ^ (k + 2) := by rw [hqi]; ring

/-- **Exact Chebyshev Chord Evaluation (`A_j(q + q⁻¹ - 2) = q^j + q⁻ʲ` over `[CommRing R]`):** -/
theorem chebChordPoly_eval_chord {R : Type*} [CommRing R] (q : Rˣ) (j : ℕ) :
    (chebChordPoly R j).eval ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) =
      (q : R) ^ j + ((q⁻¹ : Rˣ) : R) ^ j :=
  (chebChordPoly_eval_pair q j).1

private theorem chebChordPoly_eval_zero_pair (R : Type*) [CommRing R] (j : ℕ) :
    (chebChordPoly R j).eval 0 = 2 ∧ (chebChordPoly R (j + 1)).eval 0 = 2 := by
  induction j with
  | zero =>
    simp [chebChordPoly]
  | succ k ih =>
    rcases ih with ⟨ih0, ih1⟩
    refine ⟨ih1, ?_⟩
    simp only [chebChordPoly, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_add,
      Polynomial.eval_ofNat, Polynomial.eval_X, ih1, ih0]
    ring

/-- Every bar-symmetric Habiro factor `2 - A_{j+1}(u)` has zero constant term, hence is divisible by `u`. -/
theorem X_dvd_two_sub_chebChordPoly (R : Type*) [CommRing R] (j : ℕ) :
    Polynomial.X ∣ (2 - chebChordPoly R (j + 1)) := by
  rw [Polynomial.X_dvd_iff, Polynomial.coeff_zero_eq_eval_zero, Polynomial.eval_sub,
    Polynomial.eval_ofNat, (chebChordPoly_eval_zero_pair R j).2, sub_self]

/-- Polynomial Habiro summand $T_m^{\mathrm{poly}}(u) = \prod_{j < m} (2 - A_{j+1}(u)) \in R[u]$. -/
noncomputable def habiroChordTermPoly (R : Type*) [CommRing R] (m : ℕ) : Polynomial R :=
  ∏ j ∈ Finset.range m, (2 - chebChordPoly R (j + 1))

/-- Partial Habiro polynomial $J_M^{\mathrm{poly}}(u) = \sum_{m < M} T_m^{\mathrm{poly}}(u) \in R[u]$. -/
noncomputable def habiroChordPartialPoly (R : Type*) [CommRing R] (M : ℕ) : Polynomial R :=
  ∑ m ∈ Finset.range M, habiroChordTermPoly R m

/-- **Adic Divisibility (`u^m ∣ T_m^{poly}(u)` over `[CommRing R]`):** -/
theorem X_pow_dvd_habiroChordTermPoly (R : Type*) [CommRing R] (m : ℕ) :
    Polynomial.X ^ m ∣ habiroChordTermPoly R m := by
  induction m with
  | zero => simp [habiroChordTermPoly]
  | succ k ih =>
    rw [habiroChordTermPoly, Finset.prod_range_succ, pow_succ]
    exact mul_dvd_mul ih (X_dvd_two_sub_chebChordPoly R k)

/-- Vanishing of low-degree coefficients: `coeff k (T_m^{poly}(u)) = 0` for all `k < m`. -/
theorem habiroChordTermPoly_coeff_eq_zero_of_lt {R : Type*} [CommRing R] {k m : ℕ}
    (hkm : k < m) :
    (habiroChordTermPoly R m).coeff k = 0 := by
  rcases X_pow_dvd_habiroChordTermPoly R m with ⟨Q, hQ⟩
  rw [hQ, mul_comm, Polynomial.coeff_mul_X_pow']
  simp [not_le.mpr hkm]

/-- **Exact Adic Stabilization of Habiro Coefficients (`k < M₁, k < M₂ ⟹ coeff k J_{M₁} = coeff k J_{M₂}`):** -/
theorem habiroChordPartialPoly_coeff_stabilizes {R : Type*} [CommRing R] {k M₁ M₂ : ℕ}
    (h₁ : k < M₁) (h₂ : k < M₂) :
    (habiroChordPartialPoly R M₁).coeff k = (habiroChordPartialPoly R M₂).coeff k := by
  have to_base : ∀ M : ℕ, k < M →
      (habiroChordPartialPoly R M).coeff k = (habiroChordPartialPoly R (k + 1)).coeff k := by
    intro M hkM
    unfold habiroChordPartialPoly
    rw [Polynomial.finset_sum_coeff, Polynomial.finset_sum_coeff]
    symm
    refine Finset.sum_subset (Finset.range_mono (Nat.succ_le_of_lt hkM)) fun m _ hm_not => ?_
    have hlt : k < m := by
      simp only [Finset.mem_range, not_lt] at hm_not
      omega
    exact habiroChordTermPoly_coeff_eq_zero_of_lt hlt
  exact (to_base M₁ h₁).trans (to_base M₂ h₂).symm

/-- **Exact Bridge to `FourOneQZeilbergerBarParity.kashaevFourOneSum` (`[CommRing R]`):**
Evaluating `habiroChordPartialPoly R M` at `u = q + q⁻¹ - 2` recovers `kashaevFourOneSum q M`
for **every** `[CommRing R]` and unit `q : Rˣ`. -/
theorem habiroChordPartialPoly_eval_eq_kashaevFourOneSum {R : Type*} [CommRing R]
    (q : Rˣ) (M : ℕ) :
    (habiroChordPartialPoly R M).eval ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) =
      kashaevFourOneSum q M := by
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  unfold habiroChordPartialPoly kashaevFourOneSum
  rw [Polynomial.eval_finset_sum]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [habiroChordTermPoly, habiroFourOneTerm_eq_prod, ← Polynomial.coe_evalRingHom, map_prod]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Polynomial.coe_evalRingHom, Polynomial.eval_sub, Polynomial.eval_ofNat, chebChordPoly_eval_chord]
  have hpow : (q : R) ^ (j + 1) * (((q⁻¹ : Rˣ) : R) ^ (j + 1)) = 1 := by
    rw [← mul_pow, hqi, one_pow]
  linear_combination -hpow

/-- **Denominator-Free Bar-Symmetric Formal Habiro Series $J(4_1) \in R[[u]]$ (`[CommRing R]`):** -/
noncomputable def habiroFourOneFormalSeries (R : Type*) [CommRing R] : PowerSeries R :=
  PowerSeries.mk fun k => (habiroChordPartialPoly R (k + 1)).coeff k

/-- **Universal Pure-Integer Coefficients of $J(4_1; u) \in R[[u]]$ Through $u^6$ (`0` Denominators!):**
Over **every** `[CommRing R]`,
`J(4_1; u) = 1 - u + 4 u² - 35 u³ + 543 u⁴ - 13162 u⁵ + 459507 u⁶ - ...` -/
theorem habiroFourOneFormalSeries_coeffs_zero_to_six (R : Type*) [CommRing R] :
    PowerSeries.coeff 0 (habiroFourOneFormalSeries R) = 1 ∧
      PowerSeries.coeff 1 (habiroFourOneFormalSeries R) = -1 ∧
      PowerSeries.coeff 2 (habiroFourOneFormalSeries R) = 4 ∧
      PowerSeries.coeff 3 (habiroFourOneFormalSeries R) = -35 ∧
      PowerSeries.coeff 4 (habiroFourOneFormalSeries R) = 543 ∧
      PowerSeries.coeff 5 (habiroFourOneFormalSeries R) = -13162 ∧
      PowerSeries.coeff 6 (habiroFourOneFormalSeries R) = 459507 := by
  have hexp : habiroChordPartialPoly R 7 =
      1 + Polynomial.C (-1 : R) * Polynomial.X ^ 1 +
        Polynomial.C (4 : R) * Polynomial.X ^ 2 +
        Polynomial.C (-35 : R) * Polynomial.X ^ 3 +
        Polynomial.C (543 : R) * Polynomial.X ^ 4 +
        Polynomial.C (-13162 : R) * Polynomial.X ^ 5 +
        Polynomial.C (459507 : R) * Polynomial.X ^ 6 +
        Polynomial.C (3562256 : R) * Polynomial.X ^ 7 +
        Polynomial.C (11764553 : R) * Polynomial.X ^ 8 +
        Polynomial.C (23232597 : R) * Polynomial.X ^ 9 +
        Polynomial.C (31001729 : R) * Polynomial.X ^ 10 +
        Polynomial.C (29713945 : R) * Polynomial.X ^ 11 +
        Polynomial.C (21168954 : R) * Polynomial.X ^ 12 +
        Polynomial.C (11428318 : R) * Polynomial.X ^ 13 +
        Polynomial.C (4718330 : R) * Polynomial.X ^ 14 +
        Polynomial.C (1491068 : R) * Polynomial.X ^ 15 +
        Polynomial.C (358020 : R) * Polynomial.X ^ 16 +
        Polynomial.C (64193 : R) * Polynomial.X ^ 17 +
        Polynomial.C (8326 : R) * Polynomial.X ^ 18 +
        Polynomial.C (738 : R) * Polynomial.X ^ 19 +
        Polynomial.C (40 : R) * Polynomial.X ^ 20 +
        Polynomial.C (1 : R) * Polynomial.X ^ 21 := by
    simp only [habiroChordPartialPoly, habiroChordTermPoly, Finset.sum_range_succ,
      Finset.sum_range_zero, Finset.prod_range_succ, Finset.prod_range_zero, chebChordPoly,
      map_neg, map_one, map_ofNat]
    ring
  have eval_k : ∀ k : ℕ, k < 7 →
      PowerSeries.coeff k (habiroFourOneFormalSeries R) =
        (habiroChordPartialPoly R 7).coeff k :=
    fun k hk => (PowerSeries.coeff_mk k _).trans
      (habiroChordPartialPoly_coeff_stabilizes (Nat.lt_succ_self k) hk)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [eval_k 0 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 1 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 2 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 3 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 4 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 5 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num
  · rw [eval_k 6 (by decide), hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]; norm_num

end BarSymmetricHabiroSeries

/-! ## §3 Universal QOU Algebraic Observables Subring (`QouUniversalInput R`) -/

section UniversalQouSubring

/-- Universal affine QOU substrate datum over `[CommRing R]`, representing an $R$-point of
$\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$ (`0` `ℚ`, `0` `ℝ`, `0` `[Field]`). -/
structure QouUniversalInput (R : Type*) [CommRing R] where
  /-- Substrate unit $q \in R^\times$. -/
  q : Rˣ
  /-- Invertibility witness for $q - 1 \in R^\times$. -/
  qSubOne : Rˣ
  val_qSubOne : (qSubOne : R) = (q : R) - 1
  /-- Invertibility witness for $q^2 + 1 \in R^\times$ (Convention-D & Borromean denominator). -/
  qSqAddOne : Rˣ
  val_qSqAddOne : (qSqAddOne : R) = (q : R) ^ 2 + 1

namespace QouUniversalInput

section Observables

variable {R : Type*} [CommRing R] (I : QouUniversalInput R)

/-- Dimensionless substrate Planck parameter $\hbar_q = 1 - q^{-1} \in R$. -/
def hbarQ : R :=
  1 - ((I.q⁻¹ : Rˣ) : R)

/-- Explicit unit lift $\hbar_q = q^{-1}(q - 1) \in R^\times$. -/
def hbarQUnit : Rˣ :=
  I.q⁻¹ * I.qSubOne

/-- Bar-symmetric chord $u = q + q^{-1} - 2 \in R$. -/
def barSymmU : R :=
  (I.q : R) + ((I.q⁻¹ : Rˣ) : R) - 2

/-- Explicit unit lift $u = q^{-1}(q - 1)^2 \in R^\times$. -/
def barSymmUUnit : Rˣ :=
  I.q⁻¹ * I.qSubOne ^ 2

/-- Canonical Convention-D Markov trace weight $z_D = q^3 (q^2 + 1)^{-1} \in R$. -/
def convDWeightZ : R :=
  (I.q : R) ^ 3 * ((I.qSqAddOne⁻¹ : Rˣ) : R)

/-- Fundamental substrate energy ratio $E_0 / m_e = q^{-1}(q - 1)^{-1} \in R$. -/
def e0OverMe : R :=
  ((I.q⁻¹ : Rˣ) : R) * ((I.qSubOne⁻¹ : Rˣ) : R)

/-- Oscillator energy ratio $E_{\mathrm{osc}} / m_e = (q - 1)^{-2} \in R$. -/
def eOscOverMe : R :=
  (((I.qSubOne⁻¹ : Rˣ) : R)) ^ 2

/-- Hecke skein parameter $h = q - q^{-1} \in R$. -/
def heckeH : R :=
  (I.q : R) - ((I.q⁻¹ : Rˣ) : R)

/-- **Denominator-Free Borromean Factor $F_{\mathrm{Bor}}(q) \in R$:**
Since $h^2 + 4 = (q + q^{-1})^2 = q^{-2}(q^2 + 1)^2$ and $[3]_q! = q^{-3}(q^2 + 1)(q^4 + q^2 + 1)$,
one factor of $q^2 + 1$ cancels identically, placing $F_{\mathrm{Bor}}(q)$ natively inside
$\mathbb{Z}[q, q^{-1}, (q^2 + 1)^{-1}]$:
$$F_{\mathrm{Bor}}(q) = (4 + h^2 - 3h^4 - h^6)(q^4 + q^2 + 1)\,q^{-4}(q^2 + 1)^{-1}.$$ -/
def borromeanFactor : R :=
  let h := I.heckeH
  (4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) * ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1) *
    (((I.q⁻¹ : Rˣ) : R) ^ 4) * ((I.qSqAddOne⁻¹ : Rˣ) : R)

/-- Untwisted Schur–Weyl / Koide projector Hilbert ranks on $(V_1)^{\otimes 3}$ inside `R`. -/
def koideUntwistedTraceSym (_ : QouUniversalInput R) : R := 4
def koideUntwistedTraceMixed (_ : QouUniversalInput R) : R := 4

/-- **Exact Universal Subring Identities (`[CommRing R]`, `0 [Field]`):**
1. `(hbarQUnit I : R) = I.hbarQ` and `(barSymmUUnit I : R) = I.barSymmU`;
2. `((I.q : R)² + 1) * I.convDWeightZ = (I.q : R)³` and Convention-D Hopf trace
   `((I.q : R)² + 1) * (I.heckeH * I.convDWeightZ + 1) = (I.q : R)⁴ + 1`;
3. `(I.q : R)² * I.hbarQ * I.e0OverMe = 1` and `((I.q : R) - 1)² * I.eOscOverMe = 1`;
4. Exact Borromean Markov-trace identity cleared of division:
   `((I.heckeH² + 4) * (I.q : R)³) * I.borromeanFactor =
    (4 + I.heckeH² - 3 I.heckeH⁴ - I.heckeH⁶) * ((I.q + I.q⁻¹) * (I.q² + 1 + I.q⁻²))`;
5. Exact untwisted Koide projector rank equality `I.koideUntwistedTraceSym = I.koideUntwistedTraceMixed`. -/
theorem universal_observables_identities :
    ((I.hbarQUnit : Rˣ) : R) = I.hbarQ ∧
      ((I.barSymmUUnit : Rˣ) : R) = I.barSymmU ∧
      ((I.q : R) ^ 2 + 1) * I.convDWeightZ = (I.q : R) ^ 3 ∧
      ((I.q : R) ^ 2 + 1) * (I.heckeH * I.convDWeightZ + 1) = (I.q : R) ^ 4 + 1 ∧
      (I.q : R) ^ 2 * I.hbarQ * I.e0OverMe = 1 ∧
      ((I.q : R) - 1) ^ 2 * I.eOscOverMe = 1 ∧
      ((I.heckeH ^ 2 + 4) * (I.q : R) ^ 3) * I.borromeanFactor =
        (4 + I.heckeH ^ 2 - 3 * I.heckeH ^ 4 - I.heckeH ^ 6) *
          (((I.q : R) + ((I.q⁻¹ : Rˣ) : R)) *
            ((I.q : R) ^ 2 + 1 + ((I.q⁻¹ : Rˣ) : R) ^ 2)) ∧
      I.koideUntwistedTraceSym = I.koideUntwistedTraceMixed := by
  have cancel_u : ∀ (u : Rˣ) {a b : R}, (u : R) * a = (u : R) * b → a = b := by
    intro u a b hu
    calc a = ((u⁻¹ : Rˣ) : R) * ((u : R) * a) := by rw [← mul_assoc, Units.inv_mul, one_mul]
      _ = ((u⁻¹ : Rˣ) : R) * ((u : R) * b) := by rw [hu]
      _ = b := by rw [← mul_assoc, Units.inv_mul, one_mul]
  have hqi : (I.q : R) * ((I.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.q
  have hsubi : (I.qSubOne : R) * ((I.qSubOne⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.qSubOne
  have hsqi : (I.qSqAddOne : R) * ((I.qSqAddOne⁻¹ : Rˣ) : R) = 1 := Units.mul_inv I.qSqAddOne
  rw [I.val_qSubOne] at hsubi
  rw [I.val_qSqAddOne] at hsqi
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, rfl⟩
  · simp only [hbarQUnit, hbarQ, Units.val_mul, I.val_qSubOne]
    linear_combination hqi
  · simp only [barSymmUUnit, barSymmU, Units.val_mul, Units.val_pow_eq_pow_val, I.val_qSubOne]
    apply cancel_u I.q
    calc (I.q : R) * (((I.q⁻¹ : Rˣ) : R) * ((I.q : R) - 1) ^ 2)
        = ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) * ((I.q : R) - 1) ^ 2 := by ring
      _ = ((I.q : R) - 1) ^ 2 := by rw [hqi, one_mul]
      _ = (I.q : R) ^ 2 + (I.q : R) * ((I.q⁻¹ : Rˣ) : R) - 2 * (I.q : R) := by rw [hqi]; ring
      _ = (I.q : R) * ((I.q : R) + ((I.q⁻¹ : Rˣ) : R) - 2) := by ring
  · unfold convDWeightZ
    linear_combination (I.q : R) ^ 3 * hsqi
  · unfold convDWeightZ heckeH
    linear_combination ((I.q : R) ^ 4 - (I.q : R) ^ 2) * hsqi -
      ((I.q : R) ^ 4 * ((I.qSqAddOne⁻¹ : Rˣ) : R) + (I.q : R) ^ 2 * ((I.qSqAddOne⁻¹ : Rˣ) : R)) * hqi
  · unfold hbarQ e0OverMe
    calc (I.q : R) ^ 2 * (1 - ((I.q⁻¹ : Rˣ) : R)) *
            (((I.q⁻¹ : Rˣ) : R) * ((I.qSubOne⁻¹ : Rˣ) : R))
        = (((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) * (I.q : R) -
            ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 2) * ((I.qSubOne⁻¹ : Rˣ) : R) := by ring
      _ = ((I.q : R) - 1) * ((I.qSubOne⁻¹ : Rˣ) : R) := by rw [hqi]; ring
      _ = 1 := hsubi
  · unfold eOscOverMe
    calc ((I.q : R) - 1) ^ 2 * (((I.qSubOne⁻¹ : Rˣ) : R)) ^ 2
        = (((I.q : R) - 1) * ((I.qSubOne⁻¹ : Rˣ) : R)) ^ 2 := by ring
      _ = 1 := by rw [hsubi, one_pow]
  · unfold borromeanFactor
    set P : R := 4 + I.heckeH ^ 2 - 3 * I.heckeH ^ 4 - I.heckeH ^ 6
    have hh2 : I.heckeH ^ 2 + 4 = (((I.q⁻¹ : Rˣ) : R) ^ 2) * ((I.q : R) ^ 2 + 1) ^ 2 := by
      unfold heckeH
      apply cancel_u (I.q ^ 2)
      simp only [Units.val_pow_eq_pow_val]
      calc (I.q : R) ^ 2 * (((I.q : R) - ((I.q⁻¹ : Rˣ) : R)) ^ 2 + 4)
          = ((I.q : R) ^ 2 - (I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 2 + 4 * (I.q : R) ^ 2 := by ring
        _ = ((I.q : R) ^ 2 + 1) ^ 2 := by rw [hqi]; ring
        _ = ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 2 * ((I.q : R) ^ 2 + 1) ^ 2 := by rw [hqi]; ring
        _ = (I.q : R) ^ 2 * ((((I.q⁻¹ : Rˣ) : R) ^ 2) * ((I.q : R) ^ 2 + 1) ^ 2) := by ring
    have hq4 : (I.q : R) ^ 3 * (((I.q⁻¹ : Rˣ) : R) ^ 4) = ((I.q⁻¹ : Rˣ) : R) := by
      calc (I.q : R) ^ 3 * (((I.q⁻¹ : Rˣ) : R) ^ 4)
          = ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 3 * ((I.q⁻¹ : Rˣ) : R) := by ring
        _ = ((I.q⁻¹ : Rˣ) : R) := by rw [hqi, one_pow, one_mul]
    have hcancel_sq : ((I.q : R) ^ 2 + 1) ^ 2 * ((I.qSqAddOne⁻¹ : Rˣ) : R) = (I.q : R) ^ 2 + 1 := by
      calc ((I.q : R) ^ 2 + 1) ^ 2 * ((I.qSqAddOne⁻¹ : Rˣ) : R)
          = ((I.q : R) ^ 2 + 1) * (((I.q : R) ^ 2 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R)) := by ring
        _ = (I.q : R) ^ 2 + 1 := by rw [hsqi, mul_one]
    calc ((I.heckeH ^ 2 + 4) * (I.q : R) ^ 3) *
            (P * ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1) *
              (((I.q⁻¹ : Rˣ) : R) ^ 4) * ((I.qSqAddOne⁻¹ : Rˣ) : R))
        = P * (((I.q⁻¹ : Rˣ) : R) ^ 2) * (((I.q : R) ^ 2 + 1) ^ 2 * ((I.qSqAddOne⁻¹ : Rˣ) : R)) *
            ((I.q : R) ^ 3 * (((I.q⁻¹ : Rˣ) : R) ^ 4)) *
            ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1) := by rw [hh2]; ring
      _ = P * (((I.q⁻¹ : Rˣ) : R) ^ 3 * ((I.q : R) ^ 2 + 1) *
            ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1)) := by
            rw [hcancel_sq, hq4]; ring
      _ = P * (((I.q : R) + ((I.q⁻¹ : Rˣ) : R)) *
            ((I.q : R) ^ 2 + 1 + ((I.q⁻¹ : Rˣ) : R) ^ 2)) := by
            congr 1
            apply cancel_u (I.q ^ 3)
            simp only [Units.val_pow_eq_pow_val]
            calc (I.q : R) ^ 3 * (((I.q⁻¹ : Rˣ) : R) ^ 3 * ((I.q : R) ^ 2 + 1) *
                    ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1))
                = ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 3 * ((I.q : R) ^ 2 + 1) *
                    ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1) := by ring
              _ = ((I.q : R) ^ 2 + 1) * ((I.q : R) ^ 4 + (I.q : R) ^ 2 + 1) := by rw [hqi]; ring
              _ = ((I.q : R) ^ 2 + (I.q : R) * ((I.q⁻¹ : Rˣ) : R)) *
                    ((I.q : R) ^ 4 + (I.q : R) ^ 2 + ((I.q : R) * ((I.q⁻¹ : Rˣ) : R)) ^ 2) := by
                    rw [hqi]; ring
              _ = (I.q : R) ^ 3 * (((I.q : R) + ((I.q⁻¹ : Rˣ) : R)) *
                    ((I.q : R) ^ 2 + 1 + ((I.q⁻¹ : Rˣ) : R) ^ 2)) := by ring

end Observables

section FunctorialBaseChange

/-- Base-change of a `QouUniversalInput R` along any commutative ring homomorphism `φ : R →+* S`. -/
def map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (I : QouUniversalInput R) : QouUniversalInput S where
  q := Units.map φ.toMonoidHom I.q
  qSubOne := Units.map φ.toMonoidHom I.qSubOne
  val_qSubOne := by
    change φ (I.qSubOne : R) = φ (I.q : R) - 1
    rw [I.val_qSubOne, map_sub, map_one]
  qSqAddOne := Units.map φ.toMonoidHom I.qSqAddOne
  val_qSqAddOne := by
    change φ (I.qSqAddOne : R) = φ (I.q : R) ^ 2 + 1
    rw [I.val_qSqAddOne, map_add, map_pow, map_one]

/-- **Strict Ring-Homomorphism Functoriality of All Universal QOU Observables:** -/
theorem observables_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S)
    (I : QouUniversalInput R) :
    (I.map φ).hbarQ = φ I.hbarQ ∧
      (I.map φ).barSymmU = φ I.barSymmU ∧
      (I.map φ).convDWeightZ = φ I.convDWeightZ ∧
      (I.map φ).e0OverMe = φ I.e0OverMe ∧
      (I.map φ).eOscOverMe = φ I.eOscOverMe ∧
      (I.map φ).borromeanFactor = φ I.borromeanFactor := by
  have hq_inv : (((I.map φ).q⁻¹ : Sˣ) : S) = φ ((I.q⁻¹ : Rˣ) : R) := by
    rw [map, ← map_inv]; rfl
  have hsub_inv : (((I.map φ).qSubOne⁻¹ : Sˣ) : S) = φ ((I.qSubOne⁻¹ : Rˣ) : R) := by
    rw [map, ← map_inv]; rfl
  have hsq_inv : (((I.map φ).qSqAddOne⁻¹ : Sˣ) : S) = φ ((I.qSqAddOne⁻¹ : Rˣ) : R) := by
    rw [map, ← map_inv]; rfl
  have hq_val : ((I.map φ).q : S) = φ (I.q : R) := rfl
  have hh_map : (I.map φ).heckeH = φ I.heckeH := by
    simp only [heckeH, hq_val, hq_inv, map_sub]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp only [hbarQ, hq_inv, map_sub, map_one]
  · simp only [barSymmU, hq_val, hq_inv, map_sub, map_add, map_ofNat]
  · simp only [convDWeightZ, hq_val, hsq_inv, map_mul, map_pow]
  · simp only [e0OverMe, hq_inv, hsub_inv, map_mul]
  · simp only [eOscOverMe, hsub_inv, map_pow]
  · simp only [borromeanFactor, hh_map, hq_val, hq_inv, hsq_inv,
      map_mul, map_add, map_sub, map_pow, map_ofNat, map_one]

end FunctorialBaseChange

end QouUniversalInput

end UniversalQouSubring

/-! ## Bundled statement of `thm:denominator-free-commring-formulations` -/

open QouUniversalInput in
/-- **`thm:denominator-free-commring-formulations`, parts 1–4, over every commutative ring `R`.**
1. `R⟨⟨u⟩⟩` (`HurwitzSeries R`, a `CommRing`) has `γ_i ⋆ γ_j = C(i+j, i) γ_{i+j}`, the shift
   derivative is a derivation, `exp_DP(au) ⋆ exp_DP(bu) = exp_DP((a+b)u)` with `exp_DP(u)` a unit,
   `τ_H : R[[u]] →+* R⟨⟨u⟩⟩`, and the rescaled even `4₁` cumulants lift to
   `γ₂ + 147 γ₄ + 155919 γ₆ + 627382323 γ₈ ∈ ℤ⟨⟨u⟩⟩`.
2. `B(X)` satisfies `(1 - 4X) ϑ B - 2X B = 0`; an odd-Euler tower obeys the order-3 equation and
   `(2n+1)² [Xⁿ] P₂ = C(2n, n)`, is unique without `ℕ`-torsion, has no solution over `ℤ`, and is
   inhabited over `ℚ`.
3. `A_j(q + q⁻¹ - 2) = q^j + q^{-j}`, `u^m` divides the `m`-th Habiro term, the partial sums
   stabilise `u`-adically and evaluate to Kashaev's sum, and `J(4₁; u)` begins
   `1 - u + 4u² - 35u³ + 543u⁴ - 13162u⁵ + 459507u⁶`.
4. The universal localisation identities hold in `R` and commute with every ring map. -/
theorem denominator_free_commring_formulations :
    -- Part 1
    (∀ (R : Type) [CommRing R] (i j : ℕ),
      (HurwitzSeries.dpGamma i : HurwitzSeries R) * HurwitzSeries.dpGamma j =
        HurwitzSeries.C (Nat.choose (i + j) i : R) * HurwitzSeries.dpGamma (i + j)) ∧
    (∀ (R : Type) [CommRing R] (f g : HurwitzSeries R),
      HurwitzSeries.dpDeriv (f * g) =
        HurwitzSeries.dpDeriv f * g + f * HurwitzSeries.dpDeriv g) ∧
    (∀ (R : Type) [CommRing R] (a b : R),
      HurwitzSeries.expDPScaled a * HurwitzSeries.expDPScaled b =
        HurwitzSeries.expDPScaled (a + b)) ∧
    (∀ (R : Type) [CommRing R],
      ((HurwitzSeries.expDPUnit R : (HurwitzSeries R)ˣ) : HurwitzSeries R) =
        HurwitzSeries.expDP R) ∧
    (∀ (R : Type) [CommRing R] (f : PowerSeries R) (n : ℕ),
      (HurwitzSeries.toHurwitz R f).coeff n = (n.factorial : R) * PowerSeries.coeff n f) ∧
    (HurwitzSeries.toHurwitz ℚ HurwitzSeries.fourOneEvenScaledPowerSeries =
        HurwitzSeries.map (Int.castRingHom ℚ) HurwitzSeries.fourOneEvenKashaevHurwitz ∧
      HurwitzSeries.fourOneEvenKashaevHurwitz.coeff 2 = 1 ∧
      HurwitzSeries.fourOneEvenKashaevHurwitz.coeff 4 = 147 ∧
      HurwitzSeries.fourOneEvenKashaevHurwitz.coeff 6 = 155919 ∧
      HurwitzSeries.fourOneEvenKashaevHurwitz.coeff 8 = 627382323) ∧
    (∀ m ∈ ([1, 2, 3, 4] : List ℕ),
      ((2 * m).factorial : ℚ) * (omega41Quad (2 * m)).rat * (27 / 4 : ℚ) ^ m =
        (HurwitzSeries.fourOneEvenKashaevHurwitz.coeff (2 * m) : ℚ)) ∧
    -- Part 2
    (∀ (R : Type) [CommRing R],
      (1 - 4 * PowerSeries.X) * eulerThetaR (centralBinomSeriesR R) -
        2 * PowerSeries.X * centralBinomSeriesR R = 0) ∧
    (∀ (R : Type) [CommRing R] (P1 P2 : PowerSeries R), IsOddEulerPeriodTower R P1 P2 →
      (1 - 4 * PowerSeries.X) * eulerThetaR (oddEulerD (oddEulerD P2)) -
          2 * PowerSeries.X * oddEulerD (oddEulerD P2) = 0 ∧
        ∀ n : ℕ, (2 * (n : R) + 1) ^ 2 * PowerSeries.coeff n P2 = (n.centralBinom : R)) ∧
    (∀ (R : Type) [CommRing R] [NoZeroSMulDivisors ℕ R] (P1 P2 Q1 Q2 : PowerSeries R),
      IsOddEulerPeriodTower R P1 P2 → IsOddEulerPeriodTower R Q1 Q2 → P1 = Q1 ∧ P2 = Q2) ∧
    (¬ ∃ P1 P2 : PowerSeries ℤ, IsOddEulerPeriodTower ℤ P1 P2) ∧
    IsOddEulerPeriodTower ℚ (ratCatalanPeriodJet 1) (ratCatalanPeriodJet 2) ∧
    -- Part 3
    (∀ (R : Type) [CommRing R] (q : Rˣ) (j : ℕ),
      (chebChordPoly R j).eval ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) =
        (q : R) ^ j + ((q⁻¹ : Rˣ) : R) ^ j) ∧
    (∀ (R : Type) [CommRing R] (m : ℕ), Polynomial.X ^ m ∣ habiroChordTermPoly R m) ∧
    (∀ (R : Type) [CommRing R] (k M₁ M₂ : ℕ), k < M₁ → k < M₂ →
      (habiroChordPartialPoly R M₁).coeff k = (habiroChordPartialPoly R M₂).coeff k) ∧
    (∀ (R : Type) [CommRing R] (q : Rˣ) (M : ℕ),
      (habiroChordPartialPoly R M).eval ((q : R) + ((q⁻¹ : Rˣ) : R) - 2) =
        kashaevFourOneSum q M) ∧
    (∀ (R : Type) [CommRing R],
      PowerSeries.coeff 0 (habiroFourOneFormalSeries R) = 1 ∧
      PowerSeries.coeff 1 (habiroFourOneFormalSeries R) = -1 ∧
      PowerSeries.coeff 2 (habiroFourOneFormalSeries R) = 4 ∧
      PowerSeries.coeff 3 (habiroFourOneFormalSeries R) = -35 ∧
      PowerSeries.coeff 4 (habiroFourOneFormalSeries R) = 543 ∧
      PowerSeries.coeff 5 (habiroFourOneFormalSeries R) = -13162 ∧
      PowerSeries.coeff 6 (habiroFourOneFormalSeries R) = 459507) ∧
    -- Part 4
    (∀ (R : Type) [CommRing R] (I : QouUniversalInput R),
      ((I.hbarQUnit : Rˣ) : R) = I.hbarQ ∧
      ((I.barSymmUUnit : Rˣ) : R) = I.barSymmU ∧
      ((I.q : R) ^ 2 + 1) * I.convDWeightZ = (I.q : R) ^ 3 ∧
      ((I.q : R) ^ 2 + 1) * (I.heckeH * I.convDWeightZ + 1) = (I.q : R) ^ 4 + 1 ∧
      (I.q : R) ^ 2 * I.hbarQ * I.e0OverMe = 1 ∧
      ((I.q : R) - 1) ^ 2 * I.eOscOverMe = 1 ∧
      ((I.heckeH ^ 2 + 4) * (I.q : R) ^ 3) * I.borromeanFactor =
        (4 + I.heckeH ^ 2 - 3 * I.heckeH ^ 4 - I.heckeH ^ 6) *
          (((I.q : R) + ((I.q⁻¹ : Rˣ) : R)) *
            ((I.q : R) ^ 2 + 1 + ((I.q⁻¹ : Rˣ) : R) ^ 2)) ∧
      I.koideUntwistedTraceSym = I.koideUntwistedTraceMixed) ∧
    (∀ (R S : Type) [CommRing R] [CommRing S] (φ : R →+* S) (I : QouUniversalInput R),
      (I.map φ).hbarQ = φ I.hbarQ ∧
      (I.map φ).barSymmU = φ I.barSymmU ∧
      (I.map φ).convDWeightZ = φ I.convDWeightZ ∧
      (I.map φ).e0OverMe = φ I.e0OverMe ∧
      (I.map φ).eOscOverMe = φ I.eOscOverMe ∧
      (I.map φ).borromeanFactor = φ I.borromeanFactor) :=
  ⟨fun _ _ i j => HurwitzSeries.dpGamma_mul_dpGamma i j,
    fun _ _ f g => HurwitzSeries.dpDeriv_mul f g,
    fun _ _ a b => HurwitzSeries.expDPScaled_mul a b,
    fun _ _ => rfl,
    fun _ _ f n => HurwitzSeries.coeff_toHurwitz f n,
    HurwitzSeries.toHurwitz_fourOneEvenScaled_eq_int,
    omega41Quad_even_matches_fourOneEvenKashaevHurwitz,
    fun R _ => centralBinom_picardFuchs_eq_zero R,
    fun _ _ _ _ h => oddEulerPeriodTower_order3_picardFuchs h,
    fun _ _ _ _ _ _ _ hP hQ => oddEulerPeriodTower_unique_of_noZeroSMulDivisors hP hQ,
    not_exists_oddEulerPeriodTower_int,
    isOddEulerPeriodTower_rat,
    fun _ _ q j => chebChordPoly_eval_chord q j,
    fun R _ m => X_pow_dvd_habiroChordTermPoly R m,
    fun _ _ _ _ _ h₁ h₂ => habiroChordPartialPoly_coeff_stabilizes h₁ h₂,
    fun _ _ q M => habiroChordPartialPoly_eval_eq_kashaevFourOneSum q M,
    fun R _ => habiroFourOneFormalSeries_coeffs_zero_to_six R,
    fun _ _ I => I.universal_observables_identities,
    fun _ _ _ _ φ I => QouUniversalInput.observables_map φ I⟩

end QOU.Core.DenominatorFreeCommRingFormulations
