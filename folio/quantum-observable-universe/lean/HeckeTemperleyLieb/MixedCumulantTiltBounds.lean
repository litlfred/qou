/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Algebraic Mixed-Cumulant Ratio Jets, Gaussian Padé Scaling, and Hankel CM Obstruction

Pure-algebraic foundation for Leg `[A3]` (`qou-4wl1`) of the Plancherel Young-diagram
covariance-kernel pincer:

1. **§1 — Cleared-Denominator & Field Ratio-Jet Mixed Cumulants:**
   For any finite weight system `(s, w)` over `[CommRing R]`, log-tilt `L : ι → R`, and
   observable `Ω : ι → R`, the cleared third-order ratio cumulant `clearedCumulant3` satisfies
   the exact centred identity
   `∑ i ∈ s, w i * (Z₀ * L i - Z₁)^2 * (Z₀ * Ω i - W₀) = Z₀ * clearedCumulant3 ...`,
   identifying `g''(θ) = κ₃^{(θ)}(L, L, Ω)` over any `[Field K]` with zero analytic imports.

2. **§2 — Gaussian Linear-Quadratic Padé Cumulant Chain (`gqfTaylorCoeff`):**
   Formalises the exact polynomial identity and `[LinearOrderedField K]` remainder-domination
   inequality for the rational Padé generating function `g(θ) = α σ θ / (1 + γ θ)` arising from a
   linear-plus-quadratic Gaussian observable `L = α Z - (γ/2)(Z² - 1)`. Every Taylor coefficient
   `a_{m+1} = α σ (-γ)^m` has alternating sign `(-1)^{m+1} > 0` and order `Θ(σ)` (no genus
   suppression in `m`), yet the exact remainder `R = g(1) - g'(0)` satisfies `|R| < |g'(0)|` with
   ratio `|R| / |g'(0)| = γ / (1 + γ) < 1` unconditionally for all `γ > 0`.

3. **§3 — Stieltjes–Hankel Positivity & Counterexample to Complete Monotonicity:**
   Proves that every nonnegative discrete moment sequence has nonnegative `3 × 3` Hankel quadratic
   forms, and exhibits an explicit integer tuple `(a₁, …, a₅) = (-100, 10, -4, 3, -1)` with strict
   sign alternation, strict absolute domination `∑_{m≥2} |a_m| = 18 < 100 = |a₁|`, and positive
   `2 × 2` leading Hankel minor (`+2000 > 0`), whose `3 × 3` Hausdorff–Stieltjes Hankel form is
   strictly negative (`-96 < 0`), refuting the Bernstein complete-monotonicity shortcut.

4. **§4 — Pincer Equivalence & Branch-Signed Rational Interval Enclosure:**
   Proves `|g₁ - d| < -d ↔ (2 * d < g₁ ∧ g₁ < 0)` and the branch-signed upper-bound inequality for
   bounding tilted first-order covariances from two-sided rational intervals `ℓ_i ≤ L_i ≤ u_i`.

-- Ref: [sniady2006asymptotics] P. Śniady, Adv. Math. 206 (2006), 321–366.
-- Ref: [ivanov-olshanski2003] V. Ivanov and G. Olshanski, NATO Sci. Ser. II 2001 (arXiv:math/0304010).
-/

set_option autoImplicit false

open scoped BigOperators

namespace HeckeTemperleyLieb.MixedCumulantTiltBounds

/-! ## §1. Cleared-Denominator & Field Ratio-Jet Mixed Cumulants -/

/-- Unnormalised `m`-th `L`-moment `Z_m = ∑_{i ∈ s} w_i L_i^m` over `[CommRing R]`. -/
def momentZ {ι R : Type*} [CommRing R] (s : Finset ι) (w L : ι → R) (m : ℕ) : R :=
  ∑ i ∈ s, w i * L i ^ m

/-- Unnormalised `m`-th mixed `(L^m, Ω)`-moment `W_m = ∑_{i ∈ s} w_i L_i^m Ω_i` over `[CommRing R]`. -/
def momentW {ι R : Type*} [CommRing R] (s : Finset ι) (w L Ω : ι → R) (m : ℕ) : R :=
  ∑ i ∈ s, w i * L i ^ m * Ω i

/-- Cleared-denominator second mixed cumulant `Z₀ W₁ - W₀ Z₁` (`Z₀² · Cov(L, Ω)`). -/
def clearedCumulant2 {R : Type*} [CommRing R] (Z₀ Z₁ W₀ W₁ : R) : R :=
  Z₀ * W₁ - W₀ * Z₁

/-- Cleared-denominator third mixed cumulant
`Z₀² W₂ - 2 Z₀ Z₁ W₁ - Z₀ W₀ Z₂ + 2 W₀ Z₁²` (`Z₀³ · κ₃(L, L, Ω)`). -/
def clearedCumulant3 {R : Type*} [CommRing R] (Z₀ Z₁ Z₂ W₀ W₁ W₂ : R) : R :=
  Z₀ ^ 2 * W₂ - 2 * Z₀ * Z₁ * W₁ - Z₀ * W₀ * Z₂ + 2 * W₀ * Z₁ ^ 2

/-- **Division-Free Centred Second-Cumulant Identity (`[CommRing R]`).**
`∑_{i ∈ s} w_i (Z₀ L_i - Z₁)(Z₀ Ω_i - W₀) = Z₀ · clearedCumulant2(Z₀, Z₁, W₀, W₁)`. -/
theorem cleared_centered_cumulant2_eq {ι R : Type*} [CommRing R]
    (s : Finset ι) (w L Ω : ι → R) :
    let Z₀ := momentZ s w L 0
    let Z₁ := momentZ s w L 1
    let W₀ := momentW s w L Ω 0
    let W₁ := momentW s w L Ω 1
    (∑ i ∈ s, w i * (Z₀ * L i - Z₁) * (Z₀ * Ω i - W₀))
      = Z₀ * clearedCumulant2 Z₀ Z₁ W₀ W₁ := by
  intro Z₀ Z₁ W₀ W₁
  have hexp :
      ∀ i ∈ s,
        w i * (Z₀ * L i - Z₁) * (Z₀ * Ω i - W₀)
          = Z₀ ^ 2 * (w i * L i ^ 1 * Ω i)
            - Z₀ * W₀ * (w i * L i ^ 1)
            - Z₀ * Z₁ * (w i * L i ^ 0 * Ω i)
            + Z₁ * W₀ * (w i * L i ^ 0) := by
    intro i _
    ring
  rw [Finset.sum_congr rfl hexp]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  change Z₀ ^ 2 * W₁ - Z₀ * W₀ * Z₁ - Z₀ * Z₁ * W₀ + Z₁ * W₀ * Z₀
    = Z₀ * clearedCumulant2 Z₀ Z₁ W₀ W₁
  unfold clearedCumulant2
  ring

/-- **Division-Free Centred Third-Cumulant Identity (`[CommRing R]`).**
`∑_{i ∈ s} w_i (Z₀ L_i - Z₁)² (Z₀ Ω_i - W₀) = Z₀ · clearedCumulant3(Z₀, Z₁, Z₂, W₀, W₁, W₂)`. -/
theorem cleared_centered_cumulant3_eq {ι R : Type*} [CommRing R]
    (s : Finset ι) (w L Ω : ι → R) :
    let Z₀ := momentZ s w L 0
    let Z₁ := momentZ s w L 1
    let Z₂ := momentZ s w L 2
    let W₀ := momentW s w L Ω 0
    let W₁ := momentW s w L Ω 1
    let W₂ := momentW s w L Ω 2
    (∑ i ∈ s, w i * (Z₀ * L i - Z₁) ^ 2 * (Z₀ * Ω i - W₀))
      = Z₀ * clearedCumulant3 Z₀ Z₁ Z₂ W₀ W₁ W₂ := by
  intro Z₀ Z₁ Z₂ W₀ W₁ W₂
  have hexp :
      ∀ i ∈ s,
        w i * (Z₀ * L i - Z₁) ^ 2 * (Z₀ * Ω i - W₀)
          = Z₀ ^ 3 * (w i * L i ^ 2 * Ω i)
            - Z₀ ^ 2 * W₀ * (w i * L i ^ 2)
            - 2 * Z₀ ^ 2 * Z₁ * (w i * L i ^ 1 * Ω i)
            + 2 * Z₀ * Z₁ * W₀ * (w i * L i ^ 1)
            + Z₀ * Z₁ ^ 2 * (w i * L i ^ 0 * Ω i)
            - Z₁ ^ 2 * W₀ * (w i * L i ^ 0) := by
    intro i _
    ring
  rw [Finset.sum_congr rfl hexp]
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
  change Z₀ ^ 3 * W₂ - Z₀ ^ 2 * W₀ * Z₂ - 2 * Z₀ ^ 2 * Z₁ * W₁
      + 2 * Z₀ * Z₁ * W₀ * Z₁ + Z₀ * Z₁ ^ 2 * W₀ - Z₁ ^ 2 * W₀ * Z₀
    = Z₀ * clearedCumulant3 Z₀ Z₁ Z₂ W₀ W₁ W₂
  unfold clearedCumulant3
  ring

/-- Over `[Field K]` with `Z₀ ≠ 0`, the quotient-rule second derivative of `W / Z` equals the
centred third mixed cumulant `E[(L - E[L])² (Ω - E[Ω])]`. -/
theorem field_centered_cumulant3_eq {ι K : Type*} [Field K]
    (s : Finset ι) (w L Ω : ι → K)
    (hZ : momentZ s w L 0 ≠ 0) :
    let Z₀ := momentZ s w L 0
    let Z₁ := momentZ s w L 1
    let Z₂ := momentZ s w L 2
    let W₀ := momentW s w L Ω 0
    let W₁ := momentW s w L Ω 1
    let W₂ := momentW s w L Ω 2
    (∑ i ∈ s, w i * (L i - Z₁ / Z₀) ^ 2 * (Ω i - W₀ / Z₀)) / Z₀
      = clearedCumulant3 Z₀ Z₁ Z₂ W₀ W₁ W₂ / Z₀ ^ 3 := by
  intro Z₀ Z₁ Z₂ W₀ W₁ W₂
  have hZ0 : Z₀ ≠ 0 := hZ
  have hclear := cleared_centered_cumulant3_eq s w L Ω
  dsimp only at hclear
  have hterm :
      ∀ i ∈ s,
        w i * (L i - Z₁ / Z₀) ^ 2 * (Ω i - W₀ / Z₀)
          = w i * (Z₀ * L i - Z₁) ^ 2 * (Z₀ * Ω i - W₀) / Z₀ ^ 3 := by
    intro i _
    linear_combination (-L i ^ 2 * Ω i * Z₀ ^ 2 * Z₀⁻¹ ^ 2 * w i - L i ^ 2 * Ω i * Z₀ * Z₀⁻¹ * w i - L i ^ 2 * Ω i * w i + L i ^ 2 * W₀ * Z₀ * Z₀⁻¹ ^ 2 * w i + L i ^ 2 * W₀ * Z₀⁻¹ * w i + 2 * L i * Ω i * Z₀ * Z₁ * Z₀⁻¹ ^ 2 * w i + 2 * L i * Ω i * Z₁ * Z₀⁻¹ * w i - 2 * L i * W₀ * Z₁ * Z₀⁻¹ ^ 2 * w i - Ω i * Z₁ ^ 2 * Z₀⁻¹ ^ 2 * w i) * mul_inv_cancel₀ hZ0
  rw [Finset.sum_congr rfl hterm, ← Finset.sum_div, hclear]
  show Z₀ * clearedCumulant3 Z₀ Z₁ Z₂ W₀ W₁ W₂ / Z₀ ^ 3 / Z₀ = _
  rw [mul_div_assoc, mul_div_cancel_left₀ _ hZ0]

/-! ## §2. Gaussian Linear-Quadratic Padé Cumulant Chain (`qou-4wl1` Rescope Core) -/

/-- `(m + 1)`-st Taylor coefficient `a_{m+1} = α σ (-γ)^m` of the Gaussian linear-quadratic
Padé tilted mean `g(θ) = α σ θ / (1 + γ θ)`. -/
def gqfTaylorCoeff {R : Type*} [CommRing R] (α σ γ : R) (m : ℕ) : R :=
  α * σ * (-γ) ^ m

/-- **Division-Free Padé Partial-Sum Identity (`[CommRing R]`).**
`(1 + γ θ) ∑_{m=0}^{M-1} α σ (-γ)^m θ^{m+1} = α σ θ - α σ (-γ)^M θ^{M+1}`, showing that every
mixed-cumulant Taylor coefficient stays of scale `α σ` without genus decay in `m`. -/
theorem gqf_pade_cleared_identity {R : Type*} [CommRing R]
    (α σ γ θ : R) (M : ℕ) :
    (1 + γ * θ) * (∑ m ∈ Finset.range M, gqfTaylorCoeff α σ γ m * θ ^ (m + 1))
      = α * σ * θ - α * σ * (-γ) ^ M * θ ^ (M + 1) := by
  induction M with
  | zero =>
      simp
  | succ M ih =>
      rw [Finset.sum_range_succ, mul_add, ih]
      unfold gqfTaylorCoeff
      simp only [pow_succ]
      ring

/-- **Exact Sign Alternation of Gaussian Linear-Quadratic Taylor Coefficients.**
When `α < 0`, `0 < σ`, and `0 < γ`, `(-1)^{m+1} · a_{m+1} = (-α) σ γ^m > 0` for every `m : ℕ`. -/
theorem gqf_coeff_alternating_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {α σ γ : K} (hα : α < 0) (hσ : 0 < σ) (hγ : 0 < γ) (m : ℕ) :
    0 < (-1 : K) ^ (m + 1) * gqfTaylorCoeff α σ γ m := by
  induction m with
  | zero =>
      unfold gqfTaylorCoeff
      have h0 : (-1 : K) ^ (0 + 1) * (α * σ * (-γ) ^ 0) = (-α) * σ := by ring
      rw [h0]
      exact mul_pos (neg_pos.mpr hα) hσ
  | succ m ih =>
      have hstep :
          (-1 : K) ^ (m + 1 + 1) * gqfTaylorCoeff α σ γ (m + 1)
            = ((-1 : K) ^ (m + 1) * gqfTaylorCoeff α σ γ m) * γ := by
        unfold gqfTaylorCoeff
        simp only [pow_succ]
        ring
      rw [hstep]
      exact mul_pos ih hγ

/-- **Unconditional Padé Remainder-Domination Theorem (`|R| < |g'(0)|` for all `γ > 0`).**
For `g₁ = α σ / (1 + γ)` and `g'₀ = α σ` with `α σ < 0` and `γ > 0`, the remainder
`R = g₁ - g'₀ = -γ α σ / (1 + γ)` is strictly positive, strictly dominated by `-g'₀ = |g'₀|`,
and has transfer ratio `g₁ / g'₀ = 1 / (1 + γ) ∈ (0, 1)` — even when `γ ≥ 1` where the Taylor
series `∑ a_{m+1} θ^{m+1}` at `θ = 1` diverges. -/
theorem gqf_pade_remainder_domination {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {α σ γ : K} (hmain : α * σ < 0) (hγ : 0 < γ) :
    let g1 := α * σ / (1 + γ)
    let gp0 := α * σ
    0 < g1 - gp0 ∧ |g1 - gp0| < -gp0 ∧ 0 < g1 / gp0 ∧ g1 / gp0 < 1 := by
  intro g1 gp0
  have hden : 0 < 1 + γ := by linarith
  have hden_ne : 1 + γ ≠ 0 := ne_of_gt hden
  have hrem_eq : g1 - gp0 = (-(α * σ)) * γ / (1 + γ) := by
    dsimp only [g1, gp0]
    linear_combination (α * σ) * mul_inv_cancel₀ hden_ne
  have hrem_pos : 0 < g1 - gp0 := by
    rw [hrem_eq]
    exact div_pos (mul_pos (neg_pos.mpr hmain) hγ) hden
  have hrem_lt : g1 - gp0 < -gp0 := by
    have hdiff : -gp0 - (g1 - gp0) = (-(α * σ)) / (1 + γ) := by
      dsimp only [g1, gp0]
      ring
    have hpos : 0 < -gp0 - (g1 - gp0) := by
      rw [hdiff]
      exact div_pos (neg_pos.mpr hmain) hden
    linarith
  have hrat_eq : g1 / gp0 = 1 / (1 + γ) := by
    have hne : α * σ ≠ 0 := ne_of_lt hmain
    dsimp only [g1, gp0]
    rw [div_div, mul_comm (1 + γ) (α * σ), ← div_div, div_self hne]
  refine ⟨hrem_pos, abs_lt.mpr ⟨by linarith, hrem_lt⟩, ?_, ?_⟩
  · rw [hrat_eq]
    exact div_pos one_pos hden
  · rw [hrat_eq, div_lt_one hden]
    linarith

/-! ## §3. Stieltjes–Hankel Quadratic Form & Counterexample to Complete Monotonicity -/

/-- The `3 × 3` Hankel quadratic form `∑_{a,b < 3} c_a c_b m_{a+b}` of a moment sequence `m` is
nonnegative whenever `m_k = ∑_{i ∈ s} w_i x_i^k` arises from nonnegative weights `w_i ≥ 0`. -/
theorem hankel3_quadForm_nonneg_of_nonneg_weights
    {ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s : Finset ι) (w x : ι → R) (hw : ∀ i ∈ s, 0 ≤ w i) (c₀ c₁ c₂ : R) :
    let m : ℕ → R := fun k => ∑ i ∈ s, w i * x i ^ k
    let c : ℕ → R := fun a => if a = 0 then c₀ else if a = 1 then c₁ else c₂
    0 ≤ ∑ a ∈ Finset.range 3, ∑ b ∈ Finset.range 3, c a * c b * m (a + b) := by
  intro m c
  have hident :
      (∑ a ∈ Finset.range 3, ∑ b ∈ Finset.range 3, c a * c b * m (a + b))
        = ∑ i ∈ s, w i * (c₀ + c₁ * x i + c₂ * x i ^ 2) ^ 2 := by
    simp only [m, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, c]
    norm_num
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hident]
  refine Finset.sum_nonneg fun i hi => ?_
  exact mul_nonneg (hw i hi) (sq_nonneg _)

/-- **Explicit Integer Counterexample Refuting the Complete-Monotonicity Shortcut (`qou-4wl1` Route #10).**
There exists an integer Taylor-coefficient tuple `(a₁, a₂, a₃, a₄, a₅) = (-100, 10, -4, 3, -1)`
satisfying:
1. Strict `(-1)^m` sign alternation (`a₁ < 0, a₂ > 0, a₃ < 0, a₄ > 0, a₅ < 0`),
2. Strict absolute remainder domination `|a₂| + |a₃| + |a₄| + |a₅| < |a₁|` (`18 < 100`),
3. Strictly positive `2 × 2` leading Hankel determinant `m₀ m₂ - m₁² = 2000 > 0` for the
   Hausdorff–Stieltjes candidate moments `m_k = (k + 1)! · |a_{k+1}|`,
yet its `3 × 3` Hankel quadratic form at `c = (0, 3, -1)` evaluates to `-96 < 0`, so `-g'` cannot
admit any nonnegative Bernstein measure representation. -/
theorem sign_alternating_abs_dominated_not_hankel_psd :
    ∃ (a : ℕ → ℤ) (c₀ c₁ c₂ : ℤ),
      (∀ r ∈ ({1, 2, 3, 4, 5} : Finset ℕ), 0 < (-1 : ℤ) ^ r * a r) ∧
      (|a 2| + |a 3| + |a 4| + |a 5| < |a 1|) ∧
      (let m : ℕ → ℤ := fun k => (Nat.factorial (k + 1) : ℤ) * |a (k + 1)|
       0 < m 0 * m 2 - m 1 ^ 2 ∧
       (let c : ℕ → ℤ := fun j => if j = 0 then c₀ else if j = 1 then c₁ else c₂
        (∑ i ∈ Finset.range 3, ∑ j ∈ Finset.range 3, c i * c j * m (i + j)) < 0)) := by
  refine ⟨fun r =>
    if r = 1 then -100
    else if r = 2 then 10
    else if r = 3 then -4
    else if r = 4 then 3
    else if r = 5 then -1
    else 0, 0, 3, -1, by decide⟩

/-! ## §4. Pincer Equivalence & Branch-Signed Interval Enclosure -/

/-- **Two-Inequality Characterization of Strict Leg `[A3]`.**
`|g₁ - d| < -d` holds if and only if `2 * d < g₁` and `g₁ < 0` (needing only an *upper* bound on `d`). -/
theorem abs_sub_lt_neg_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (g1 d : K) :
    |g1 - d| < -d ↔ 2 * d < g1 ∧ g1 < 0 := by
  rw [abs_lt]
  constructor
  · rintro ⟨hlo, hhi⟩
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨hlo, hhi⟩
    exact ⟨by linarith, by linarith⟩

/-- Non-strict counterpart: `|g₁ - d| ≤ -d ↔ 2 * d ≤ g₁ ∧ g₁ ≤ 0`. -/
theorem abs_sub_le_neg_iff {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (g1 d : K) :
    |g1 - d| ≤ -d ↔ 2 * d ≤ g1 ∧ g1 ≤ 0 := by
  rw [abs_le]
  constructor
  · rintro ⟨hlo, hhi⟩
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨hlo, hhi⟩
    exact ⟨by linarith, by linarith⟩

/-- Branch-signed upper bound on `w * L * Ω` when `0 ≤ w` and `ℓ ≤ L ≤ u`:
if `0 ≤ Ω`, `w * L * Ω ≤ w * u * Ω`; if `Ω < 0`, `w * L * Ω ≤ w * ℓ * Ω`. -/
theorem branchSigned_term_le {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {w L ℓ u Ω : K} (hw : 0 ≤ w) (hℓ : ℓ ≤ L) (hu : L ≤ u) :
    w * L * Ω ≤ w * (if 0 ≤ Ω then u else ℓ) * Ω := by
  split_ifs with hΩ
  · have h1 : w * L ≤ w * u := mul_le_mul_of_nonneg_left hu hw
    exact mul_le_mul_of_nonneg_right h1 hΩ
  · push_neg at hΩ
    have h1 : w * ℓ ≤ w * L := mul_le_mul_of_nonneg_left hℓ hw
    exact mul_le_mul_of_nonpos_right h1 (le_of_lt hΩ)

/-- Summing `branchSigned_term_le` over any `Finset ι` yields a sound upper bound on the mixed sum
`∑_{i ∈ s} w_i L_i Ω_i` from two-sided bounds `ℓ_i ≤ L_i ≤ u_i`. -/
theorem branchSigned_sum_le {ι K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (s : Finset ι) (w L ℓ u Ω : ι → K)
    (hw : ∀ i ∈ s, 0 ≤ w i)
    (hℓ : ∀ i ∈ s, ℓ i ≤ L i)
    (hu : ∀ i ∈ s, L i ≤ u i) :
    (∑ i ∈ s, w i * L i * Ω i)
      ≤ ∑ i ∈ s, w i * (if 0 ≤ Ω i then u i else ℓ i) * Ω i :=
  Finset.sum_le_sum fun i hi => branchSigned_term_le (hw i hi) (hℓ i hi) (hu i hi)

end HeckeTemperleyLieb.MixedCumulantTiltBounds
