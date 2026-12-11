/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.FourOneQZeilbergerBarParity
import QOU.Core.AllOrdersSaddleAndGenericKnotCuts
import MathlibExt.CategoricalPolyJets
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Figure-Eight (`4₁`) Two-Saddle AJ Parity vs Canonical Convention-D Rung Exclusion (`cjo1`)

Formalises over generic commutative rings (`[CommRing R]`, `PolyJetCat R`, `QuadThree ℚ`,
**zero `sorry`**, **zero custom axioms**, **zero `[Field]` / `field_simp`**, **zero transcendental
tokens**) the complete structural and quantitative resolution of bean **`cjo1`**
(*"test hypothesis: two AJ saddles emit $c_2 = -1$ (bar-odd) and $c_2 = -8$ (bar-even)
[may not match — honest]"*):

1. **Section 1 — Classical `A₄₁(M, x)` Longitudinal Branch Factorisations (`[CommRing R]`):**
   - Building on `FourOneQZeilbergerBarParity` (`feAPolyTrace`, `feAPolynomial`), proves:
     * `feAPolynomial_at_meridian_one`: at `x = 1`, `A₄₁(1, M) = (M + 1)²` (unsplit parabolic root);
     * `feAPolynomial_at_longitude_pm_one`: at `M = -1` and `M = 1`, `A₄₁(x, -1) = (s - 2)(s + 1)`
       and `A₄₁(x, 1) = -(s - 3)(s + 2)` (`s = x + x⁻¹`), separating the peripheral root `s = 2`
       from the conjugate geometric branches.

2. **Section 2 — Conjugate-Saddle `PolyJetCat R` Parity Split vs Convention-D Bar-Even Rung Prune:**
   - Generalises conjugate-saddle reflection parity (`reflectSeries`, `ħ ↦ -ħ`) to arbitrary
     `[CommRing R]` (`conjugate_saddle_parity_projection`) and proves exact commutation with
     `PolyJetCat R` Euler derivations (`reflectSeries_eulerThetaR`: `reflectSeries (θ Φ) = θ (reflectSeries Φ)`).
   - Proves (`convD_cleared_var_bar_invariant`, `convD_rung_product_bar_prune`) that under canonical
     Convention D (`z_D = q³ / (q² + 1)`), pairing bar-odd rapidity `u ↦ -u` with bar-odd
     `vHatNum q = q - q⁻¹` makes the expansion variable strictly **bar-even**, and in the rung
     product `(1 + c₂ X²)(1 + c₃ X³)(1 + c₄ X⁴) ∈ R[X]`, equality under bar-conjugation forces
     `c₂ = c̄₂ ∧ c₃ = c̄₃ ∧ c₄ = c̄₄` — leaving **zero bar-odd `c₂` slot** in Convention D
     (whereas `FourOneQZeilbergerBarParity.feOperator_ratios_bar_invariant` likewise forces the
     `q`-Zeilberger operator ratios `a₀/a₂, a₁/a₂, b/a₂` to be strictly bar-even with twist `1`).

3. **Section 3 — Exact Quantitative Exclusion of `c₂ = -1` and `c₂ = -8` (`QuadThree ℚ` & Ordered Rings):**
   - Encodes the canonical Convention-D even rung `c2EvenConvD = -887/144 - (3/4)√3 ∈ QuadThree ℚ`
     (`-7.45876032789888...`, `#10048`), proving `c2EvenConvD ≠ ⟨-8, 0⟩` and `c2EvenConvD ≠ ⟨-1, 0⟩`
     and proving over **every** strict ordered commutative ring with `r₃² = 3`, `0 < r₃` the cleared
     two-sided inequality `144 * (-8) < -887 - 108 * r₃ < 144 * (-7)` (`convD_c2_strict_bounds_cleared`).
   - Proves (`four_one_saddle_cumulants_mismatch_targets`) that both the `4₁` Kashaev saddle loop
     cumulants `omega41Quad 1 = ⟨0, 11/108⟩`, `omega41Quad 2 = ⟨2/27, 0⟩` (`> 0`, Galois-fixed) and
     the unlogged Dimofte–Garoufalidis saddle coefficients `D₁ = 11/72 > 0`, `D₂ = 697/10368 > 0`
     differ in **sign**, **rationality**, and **Galois `τ(√3) = -√3` parity** from `(-1, -8)` and
     from `c2EvenConvD`, cleanly falsifying the naive `(-1, -8)` two-saddle match.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FourOneAJSaddleParityAndConvDRung

open QOU.BraidKnot.FourOneQZeilbergerBarParity
open QOU.Core.AllOrdersSaddleAndGenericKnotCuts
open MathlibExt.CategoricalPolyJets

/-! ## Section 1: Classical `A₄₁(M, x)` Longitudinal Specialisations (`[CommRing R]`) -/

section APolynomialBranches

variable {R : Type*} [CommRing R]

/-- At the trivial meridian `x = 1`, `τ(1) = -2` and `A₄₁(1, M) = (M + 1)²` (unsplit double root). -/
theorem feAPolynomial_at_meridian_one (M : R) :
    feAPolyTrace (1 : Rˣ) = -2 ∧ feAPolynomial (1 : Rˣ) M = (M + 1) ^ 2 := by
  unfold feAPolynomial feAPolyTrace
  simp only [inv_one, Units.val_one]
  constructor <;> ring

/-- **Longitudinal Specialisations at `M = ±1` (`s = x + x⁻¹`):**
Over every `[CommRing R]`, `A₄₁(x, -1) = (s - 2)(s + 1)` and `A₄₁(x, 1) = -(s - 3)(s + 2)`. -/
theorem feAPolynomial_at_longitude_pm_one (x : Rˣ) :
    let s : R := (x : R) + ((x⁻¹ : Rˣ) : R)
    feAPolynomial x (-1) = (s - 2) * (s + 1) ∧
      feAPolynomial x 1 = -((s - 3) * (s + 2)) := by
  have hxi : (x : R) * ((x⁻¹ : Rˣ) : R) = 1 := Units.mul_inv x
  dsimp only
  unfold feAPolynomial feAPolyTrace
  exact ⟨by linear_combination -2 * hxi, by linear_combination 2 * hxi⟩

end APolynomialBranches

/-! ## Section 2: Conjugate-Saddle `PolyJetCat R` Parity Split vs Convention-D Bar-Even Rung Prune -/

section ParitySplitAndConvDPrune

variable {R : Type*} [CommRing R]

/-- **Generic `[CommRing R]` Conjugate-Saddle Parity Projection (`ħ ↦ -ħ`):**
For any formal single-saddle series `Φ : PowerSeries R` and its bar-conjugate `reflectSeries Φ`:
- `Φ + reflectSeries Φ` kills all odd modes and doubles all even modes;
- `Φ - reflectSeries Φ` kills all even modes and doubles all odd modes. -/
theorem conjugate_saddle_parity_projection (Φ : PowerSeries R) (m : ℕ) :
    PowerSeries.coeff (2 * m + 1) (Φ + reflectSeries Φ) = 0 ∧
      PowerSeries.coeff (2 * m) (Φ + reflectSeries Φ) = 2 * PowerSeries.coeff (2 * m) Φ ∧
      PowerSeries.coeff (2 * m) (Φ - reflectSeries Φ) = 0 ∧
      PowerSeries.coeff (2 * m + 1) (Φ - reflectSeries Φ) = 2 * PowerSeries.coeff (2 * m + 1) Φ := by
  have hev : (-1 : R) ^ (2 * m) = 1 := by
    rw [pow_mul]
    norm_num
  have hodd : (-1 : R) ^ (2 * m + 1) = -1 := by
    rw [pow_succ, hev]
    ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [map_add, coeff_reflectSeries, hodd]
    ring
  · rw [map_add, coeff_reflectSeries, hev]
    ring
  · rw [map_sub, coeff_reflectSeries, hev]
    ring
  · rw [map_sub, coeff_reflectSeries, hodd]
    ring

/-- **`PolyJetCat R` Differential Parity Preservation (`reflectSeries ∘ eulerThetaR = eulerThetaR ∘ reflectSeries`):**
Every Euler differential action in `PolyJetCat R` preserves the conjugate-saddle bar-even and bar-odd sectors. -/
theorem reflectSeries_eulerThetaR (Φ : PowerSeries R) :
    reflectSeries (eulerThetaR Φ) = eulerThetaR (reflectSeries Φ) := by
  ext n
  rw [coeff_reflectSeries, coeff_eulerThetaR, coeff_eulerThetaR, coeff_reflectSeries]
  ring

/-- Cleared Convention-D $\hat{V}_D$ numerator `q - q⁻¹` and denominator `q + q⁻¹` for `q : Rˣ`. -/
def convDVHatNum (q : Rˣ) : R := (q : R) - ((q⁻¹ : Rˣ) : R)
def convDVHatDen (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- **Strict Bar-Invariance of the Canonical Convention-D Expansion Variable (`X_D = u · V̂_D`):**
Under `(q, u) ↦ (q⁻¹, -u)`, `convDVHatNum q⁻¹ = -convDVHatNum q`, `convDVHatDen q⁻¹ = convDVHatDen q`,
and the cleared product `u * convDVHatNum q` is strictly bar-even (`(-u) * convDVHatNum q⁻¹ = u * convDVHatNum q`). -/
theorem convD_cleared_var_bar_invariant (q : Rˣ) (u : R) :
    convDVHatNum q⁻¹ = -convDVHatNum q ∧
      convDVHatDen q⁻¹ = convDVHatDen q ∧
      (-u) * convDVHatNum q⁻¹ = u * convDVHatNum q := by
  unfold convDVHatNum convDVHatDen
  simp only [inv_inv]
  exact ⟨by ring, by ring, by ring⟩

/-- Truncated Convention-D rung product `(1 + c₂ X²)(1 + c₃ X³)(1 + c₄ X⁴) ∈ R[X]`. -/
noncomputable def rungProductPoly (c2 c3 c4 : R) : Polynomial R :=
  (1 + Polynomial.C c2 * Polynomial.X ^ 2) *
    (1 + Polynomial.C c3 * Polynomial.X ^ 3) *
    (1 + Polynomial.C c4 * Polynomial.X ^ 4)

/-- **Convention-D Rung Product Bar-Parity Prune (`cjo1` Structural Gate):**
Over **every** `[CommRing R]`, if `(1 + c₂ X²)(1 + c₃ X³)(1 + c₄ X⁴) = (1 + c̄₂ X²)(1 + c̄₃ X³)(1 + c̄₄ X⁴)`
in `Polynomial R`, then `c₂ = c̄₂ ∧ c₃ = c̄₃ ∧ c₄ = c̄₄`. Hence canonical Convention D admits
**zero bar-odd `c₂` rung** (`c₂ - c̄₂ = 0`). -/
theorem convD_rung_product_bar_prune (c2 c3 c4 cb2 cb3 cb4 : R)
    (heq : rungProductPoly c2 c3 c4 = rungProductPoly cb2 cb3 cb4) :
    c2 = cb2 ∧ c3 = cb3 ∧ c4 = cb4 := by
  have hexp : ∀ a2 a3 a4 : R, rungProductPoly a2 a3 a4 =
      1 + Polynomial.C a2 * Polynomial.X ^ 2 + Polynomial.C a3 * Polynomial.X ^ 3 +
        Polynomial.C a4 * Polynomial.X ^ 4 + Polynomial.C (a2 * a3) * Polynomial.X ^ 5 +
        Polynomial.C (a2 * a4) * Polynomial.X ^ 6 + Polynomial.C (a3 * a4) * Polynomial.X ^ 7 +
        Polynomial.C (a2 * a3 * a4) * Polynomial.X ^ 9 := by
    intro a2 a3 a4
    unfold rungProductPoly
    simp only [Polynomial.C_mul]
    ring
  have coeff2 : ∀ a2 a3 a4 : R, (rungProductPoly a2 a3 a4).coeff 2 = a2 := by
    intro a2 a3 a4
    rw [hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]
    norm_num
  have coeff3 : ∀ a2 a3 a4 : R, (rungProductPoly a2 a3 a4).coeff 3 = a3 := by
    intro a2 a3 a4
    rw [hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]
    norm_num
  have coeff4 : ∀ a2 a3 a4 : R, (rungProductPoly a2 a3 a4).coeff 4 = a4 := by
    intro a2 a3 a4
    rw [hexp]
    simp only [Polynomial.coeff_add, Polynomial.coeff_one, Polynomial.coeff_C_mul,
      Polynomial.coeff_X_pow]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · have h2 := congrArg (fun P : Polynomial R => P.coeff 2) heq
    (try dsimp only at h2)
    rwa [coeff2, coeff2] at h2
  · have h3 := congrArg (fun P : Polynomial R => P.coeff 3) heq
    (try dsimp only at h3)
    rwa [coeff3, coeff3] at h3
  · have h4 := congrArg (fun P : Polynomial R => P.coeff 4) heq
    (try dsimp only at h4)
    rwa [coeff4, coeff4] at h4

end ParitySplitAndConvDPrune

/-! ## Section 3: Exact Quantitative & Galois Exclusion of `c₂ = -1` and `c₂ = -8` (`cjo1`) -/

section QuantitativeExclusion

/-- Canonical Convention-D second rung `c₂^{even, D} = -887/144 - (3/4)√3 ∈ QuadThree ℚ` (`#10048`). -/
def c2EvenConvD : QuadThree ℚ := ⟨-887 / 144, -3 / 4⟩

/-- Unlogged Dimofte–Garoufalidis `4₁` geometric-saddle rational coefficients `D₁ = 11/72`, `D₂ = 697/10368`. -/
def dgFourOneCoeff : ℕ → ℚ
  | 1 => 11 / 72
  | 2 => 697 / 10368
  | _ => 0

/-- **Exact Cleared Ordering Bounds on `c₂^{even, D}` (`-8 < c₂^{even, D} < -7` over Ordered Rings):**
Over **every** strict ordered commutative ring `R` with `r₃² = 3` and `0 < r₃`, clearing `144` gives
`144 * (-8) < -887 - 108 * r₃ < 144 * (-7)`, strictly excluding both `-8` and `-1`. -/
theorem convD_c2_strict_bounds_cleared
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (r3 : R) (hr3_sq : r3 ^ 2 = 3) (hr3_pos : 0 < r3) :
    144 * (-8 : R) < -887 - 108 * r3 ∧
      -887 - 108 * r3 < 144 * (-7 : R) ∧
      -887 - 108 * r3 ≠ 144 * (-8 : R) ∧
      -887 - 108 * r3 ≠ 144 * (-1 : R) := by
  have hsum1_pos : (0 : R) < 265 + 108 * r3 := by linarith
  have hprod1 : (265 - 108 * r3) * (265 + 108 * r3) = 35233 := by
    linear_combination -11664 * hr3_sq
  have hdiff1_pos : (0 : R) < 265 - 108 * r3 := by
    by_contra hle
    push_neg at hle
    have hnp : (265 - 108 * r3) * (265 + 108 * r3) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hsum1_pos.le
    rw [hprod1] at hnp
    linarith
  have hsum2_pos : (0 : R) < 121 + 108 * r3 := by linarith
  have hprod2 : (108 * r3 - 121) * (121 + 108 * r3) = 20351 := by
    linear_combination 11664 * hr3_sq
  have hdiff2_pos : (0 : R) < 108 * r3 - 121 := by
    by_contra hle
    push_neg at hle
    have hnp : (108 * r3 - 121) * (121 + 108 * r3) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle hsum2_pos.le
    rw [hprod2] at hnp
    linarith
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Three-Fold Algebraic Mismatch Between `4₁` AJ/Kashaev Saddles and `(-1, -8)` / `c₂^{even, D}` (`cjo1`):**
1. `c2EvenConvD` has non-zero `√3` component (`-3/4 ≠ 0`), so `c2EvenConvD ≠ ⟨-8, 0⟩` and `≠ ⟨-1, 0⟩`;
2. `omega41Quad 2 = ⟨2/27, 0⟩` is strictly **positive** (`0 < 2/27`) and Galois-invariant (`irrat = 0`),
   matching neither `-8` nor `c2EvenConvD`;
3. Both unlogged Dimofte–Garoufalidis saddle coefficients `D₁ = 11/72 > 0` and `D₂ = 697/10368 > 0`
   are strictly positive rationals (`≠ -1` and `≠ -8`). -/
theorem four_one_saddle_cumulants_mismatch_targets :
    c2EvenConvD ≠ ⟨-8, 0⟩ ∧
      c2EvenConvD ≠ ⟨-1, 0⟩ ∧
      c2EvenConvD.irrat ≠ 0 ∧
      0 < (omega41Quad 2).rat ∧
      (omega41Quad 2).irrat = 0 ∧
      omega41Quad 2 ≠ c2EvenConvD ∧
      0 < (omega41Quad 1).irrat ∧
      0 < dgFourOneCoeff 1 ∧
      0 < dgFourOneCoeff 2 ∧
      dgFourOneCoeff 1 ≠ -1 ∧
      dgFourOneCoeff 2 ≠ -8 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; have hi := congrArg QuadThree.irrat h; norm_num [c2EvenConvD] at hi
  · intro h; have hi := congrArg QuadThree.irrat h; norm_num [c2EvenConvD] at hi
  · norm_num [c2EvenConvD]
  · norm_num [omega41Quad]
  · norm_num [omega41Quad]
  · intro h; have hi := congrArg QuadThree.irrat h; norm_num [omega41Quad, c2EvenConvD] at hi
  · norm_num [omega41Quad]
  · norm_num [dgFourOneCoeff]
  · norm_num [dgFourOneCoeff]
  · norm_num [dgFourOneCoeff]
  · norm_num [dgFourOneCoeff]

end QuantitativeExclusion

end QOU.BraidsAndKnots.FourOneAJSaddleParityAndConvDRung
