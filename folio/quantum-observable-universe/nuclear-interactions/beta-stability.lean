import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue


/-!
# QOU.Braiding.beta_stability — Beta-stability unique minimiser and fixed-point theorem

Under the Coulomb-plus-asymmetry binding cost shape
`E_A(Z) = a_C · Z² / A^{1/3} + a_A · (A - 2Z)² / A` (`A > 0, a_C ≥ 0, a_A > 0`):
1. `E_A` is strictly convex in `Z` with exact completing-the-square decomposition
   `E_A(Z) - E_A(p*(A)) = (a_C / A^{1/3} + 4 a_A / A) · (Z - p*(A))²` and positive curvature,
   certifying `p*(A) = A / (2 + a_C · A^{2/3} / (2 a_A))` (`betaStabilityLine A a_C a_A`) as the
   unique global minimiser of `E_A` over `ℝ`;
2. At fixed `p > 0`, `p*(A) = p` holds for `A > 0` iff `A = p · (2 + (a_C / (2 a_A)) · A^{2/3})`,
   and this fixed-point equation admits a unique positive real solution `A*(p) > 0`;
3. Records the `q`-integer coefficient assignments `a_C(q, m_e) = (q - q⁻¹)[6]_q m_e` and
   `a_A(q, m_e) = 3 [2]_q [7]_q m_e` (`0 < a_C`, `0 < a_A` for `q > 1, m_e > 0`).

LaTeX label: `prop:beta-stability`

## References
- [leitner2026] §4/beta-stability
-/

namespace QOU.Braiding

open Real

/-- Isobaric binding cost functional `E_A(Z) = a_C · Z² / A^{1/3} + a_A · (A - 2Z)² / A`. -/
noncomputable def bindingCostEA (A a_C a_A Z : ℝ) : ℝ :=
  a_C * Z ^ 2 / A ^ ((1 : ℝ) / 3) + a_A * (A - 2 * Z) ^ 2 / A

/-- Beta-stability line: `p*(A) = A / (2 + a_C·A^{2/3}/(2·a_A))`. -/
-- Ref: [leitner2026] §4/beta-stability
noncomputable def betaStabilityLine (A a_C a_A : ℝ) : ℝ :=
  A / (2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A))

/-- `q`-integer `[n]_q = (q^n - q^{-n}) / (q - q⁻¹)`. -/
noncomputable def qIntReal (q : ℝ) (n : ℕ) : ℝ :=
  (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹)

/-- Assigned Coulomb coefficient `a_C = (q - q⁻¹) [6]_q m_e`. -/
noncomputable def assignedCoulombCoeff (q m_e : ℝ) : ℝ :=
  (q - q⁻¹) * qIntReal q 6 * m_e

/-- Assigned Pauli asymmetry coefficient `a_A = 3 [2]_q [7]_q m_e`. -/
noncomputable def assignedAsymmetryCoeff (q m_e : ℝ) : ℝ :=
  3 * qIntReal q 2 * qIntReal q 7 * m_e

/-- At `a_C = 0` (no Coulomb repulsion), all nuclei have `p = A/2`. -/
-- Ref: [leitner2026] §4/beta-stability
theorem classical_limit_symmetric (A a_A : ℝ) :
    betaStabilityLine A 0 a_A = A / 2 := by
  unfold betaStabilityLine
  simp

/-- When `a_C > 0`, `a_A > 0`, and `A > 0`, `p*(A) < A/2` (neutron excess). -/
-- Ref: [leitner2026] §4/beta-stability
theorem neutron_excess (A a_C a_A : ℝ) (hA : 0 < A) (hC : 0 < a_C) (haA : 0 < a_A) :
    betaStabilityLine A a_C a_A < A / 2 := by
  unfold betaStabilityLine
  have hpow : 0 < A ^ ((2 : ℝ) / 3) := Real.rpow_pos_of_pos hA _
  have h1 : 0 < a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) :=
    div_pos (mul_pos hC hpow) (by linarith)
  have hden : (2 : ℝ) < 2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) := by linarith
  exact div_lt_div_of_pos_left hA (by norm_num) hden

/-- Stable neutron number: `n*(p) = A*(p) - p`. -/
-- Ref: [leitner2026] §4/beta-stability
noncomputable def stableNeutronNumber (p : ℕ) (A_stable : ℝ) : ℝ :=
  A_stable - p

/-- The `n/p` ratio is `1` when the stable mass number is `2p`. -/
-- Ref: [leitner2026] §4/beta-stability
theorem nOverP_classical (p : ℕ) (hp : 0 < p) :
    stableNeutronNumber p (2 * p) / p = 1 := by
  unfold stableNeutronNumber
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  field_simp
  ring

private theorem rpow_third_relations {A : ℝ} (hA : 0 < A) :
    0 < A ^ ((1 : ℝ) / 3) ∧
      A ^ ((2 : ℝ) / 3) = (A ^ ((1 : ℝ) / 3)) ^ 2 ∧
      A = (A ^ ((1 : ℝ) / 3)) ^ 3 := by
  have hu : 0 < A ^ ((1 : ℝ) / 3) := Real.rpow_pos_of_pos hA _
  have h2 : A ^ ((2 : ℝ) / 3) = (A ^ ((1 : ℝ) / 3)) ^ 2 := by
    rw [← Real.rpow_natCast (A ^ ((1 : ℝ) / 3)) 2, ← Real.rpow_mul hA.le]
    norm_num
  have h3 : A = (A ^ ((1 : ℝ) / 3)) ^ 3 := by
    rw [← Real.rpow_natCast (A ^ ((1 : ℝ) / 3)) 3, ← Real.rpow_mul hA.le]
    norm_num
  exact ⟨hu, h2, h3⟩

/-- **Exact Completing-the-Square & Unique Global Minimiser Theorem for `E_A(Z)`:**
For `A > 0`, `a_C ≥ 0`, `a_A > 0`:
1. `E_A(Z) - E_A(p*(A)) = (a_C / A^{1/3} + 4 a_A / A) · (Z - p*(A))²`;
2. `E_A(p*(A)) ≤ E_A(Z)` for every `Z ∈ ℝ`, with equality iff `Z = p*(A)` (`E_A(p*(A)) < E_A(Z)` for `Z ≠ p*(A)`). -/
theorem betaStabilityLine_unique_minimiser (A a_C a_A : ℝ)
    (hA : 0 < A) (hC : 0 ≤ a_C) (haA : 0 < a_A) :
    (∀ Z : ℝ,
      bindingCostEA A a_C a_A Z - bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) =
        (a_C / A ^ ((1 : ℝ) / 3) + 4 * a_A / A) * (Z - betaStabilityLine A a_C a_A) ^ 2) ∧
      (∀ Z : ℝ, bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) ≤ bindingCostEA A a_C a_A Z) ∧
      (∀ Z : ℝ,
        bindingCostEA A a_C a_A Z = bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) ↔
          Z = betaStabilityLine A a_C a_A) := by
  obtain ⟨hu, h2, h3⟩ := rpow_third_relations hA
  set u := A ^ ((1 : ℝ) / 3)
  have hu0 : u ≠ 0 := hu.ne'
  have hA0 : A ≠ 0 := hA.ne'
  have haA0 : 2 * a_A ≠ 0 := by linarith
  have hcurv_pos : 0 < a_C / u + 4 * a_A / A := by
    have h1 : 0 ≤ a_C / u := div_nonneg hC hu.le
    have h2' : 0 < 4 * a_A / A := div_pos (by linarith) hA
    linarith
  have hden_pos : 0 < 2 + a_C * u ^ 2 / (2 * a_A) := by
    have : 0 ≤ a_C * u ^ 2 / (2 * a_A) := div_nonneg (mul_nonneg hC (sq_nonneg u)) (by linarith)
    linarith
  have hsq : ∀ Z : ℝ,
      bindingCostEA A a_C a_A Z - bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) =
        (a_C / u + 4 * a_A / A) * (Z - betaStabilityLine A a_C a_A) ^ 2 := by
    intro Z
    unfold bindingCostEA betaStabilityLine
    change a_C * Z ^ 2 / u + a_A * (A - 2 * Z) ^ 2 / A -
        (a_C * (A / (2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A))) ^ 2 / u +
          a_A * (A - 2 * (A / (2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A)))) ^ 2 / A) =
      (a_C / u + 4 * a_A / A) * (Z - A / (2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A))) ^ 2
    rw [h2, h3]
    have hden3 : 2 * a_A * 2 + a_C * u ^ 2 ≠ 0 := by
      have : 0 ≤ a_C * u ^ 2 := mul_nonneg hC (sq_nonneg u)
      linarith
    have hden_ne : 2 + a_C * u ^ 2 / (2 * a_A) ≠ 0 := hden_pos.ne'
    field_simp [hu0, haA0, hden_ne, hden3]
    ring
  refine ⟨hsq, ?_, ?_⟩
  · intro Z
    have h := hsq Z
    have hnn : 0 ≤ (a_C / u + 4 * a_A / A) * (Z - betaStabilityLine A a_C a_A) ^ 2 :=
      mul_nonneg hcurv_pos.le (sq_nonneg _)
    linarith
  · intro Z
    constructor
    · intro heq
      have h := hsq Z
      rw [heq, sub_self] at h
      rcases mul_eq_zero.mp h.symm with hc0 | hZ0
      · exfalso; linarith
      · exact sub_eq_zero.mp (sq_eq_zero_iff.mp hZ0)
    · rintro rfl
      rfl

/-- **Equivalence & Unique Positive Fixed Point of `A* = p (2 + (a_C / (2 a_A)) A*^{2/3})`:**
For `p > 0`, `a_C ≥ 0`, `a_A > 0`:
1. On `A > 0`, `betaStabilityLine A a_C a_A = p ↔ A = p * (2 + (a_C / (2 * a_A)) * A ^ (2 / 3))`;
2. There exists a unique `A* > 0` solving `A* = p * (2 + (a_C / (2 * a_A)) * A* ^ (2 / 3))`. -/
theorem betaStability_fixed_point_exists_unique (p a_C a_A : ℝ)
    (hp : 0 < p) (hC : 0 ≤ a_C) (haA : 0 < a_A) :
    (∀ A : ℝ, 0 < A →
      (betaStabilityLine A a_C a_A = p ↔
        A = p * (2 + (a_C / (2 * a_A)) * A ^ ((2 : ℝ) / 3)))) ∧
      ∃! A : ℝ, 0 < A ∧ A = p * (2 + (a_C / (2 * a_A)) * A ^ ((2 : ℝ) / 3)) := by
  set c := a_C / (2 * a_A)
  have hc : 0 ≤ c := div_nonneg hC (by linarith)
  have hequiv : ∀ A : ℝ, 0 < A →
      (betaStabilityLine A a_C a_A = p ↔
        A = p * (2 + c * A ^ ((2 : ℝ) / 3))) := by
    intro A hA
    unfold betaStabilityLine
    have hpow : 0 ≤ A ^ ((2 : ℝ) / 3) := Real.rpow_nonneg hA.le _
    have hden_pos : 0 < 2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) := by
      have : 0 ≤ a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) :=
        div_nonneg (mul_nonneg hC hpow) (by linarith)
      linarith
    have hrew : a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) = c * A ^ ((2 : ℝ) / 3) := by
      dsimp [c]; ring
    rw [div_eq_iff hden_pos.ne', hrew, mul_comm p]
  refine ⟨hequiv, ?_⟩
  -- Existence of positive root u > c*p of f(u) = u^3 - c*p*u^2 = 2*p via IVT on [c*p, c*p + 2*p + 1]:
  let f : ℝ → ℝ := fun u => u ^ 3 - c * p * u ^ 2
  let u_lo : ℝ := c * p
  let u_hi : ℝ := c * p + 2 * p + 1
  have hlo_le_hi : u_lo ≤ u_hi := by dsimp [u_lo, u_hi]; linarith
  have hf_cont : ContinuousOn f (Set.Icc u_lo u_hi) := by
    dsimp [f]
    exact ((continuous_pow 3).sub (continuous_const.mul (continuous_pow 2))).continuousOn
  have hf_lo : f u_lo ≤ 2 * p := by
    dsimp [f, u_lo]
    linarith
  have hf_hi : 2 * p ≤ f u_hi := by
    dsimp [f, u_hi]
    have hcp : 0 ≤ c * p := mul_nonneg hc hp.le
    have h1 : 1 ≤ c * p + 2 * p + 1 := by linarith
    have hsq1 : 1 ≤ (c * p + 2 * p + 1) ^ 2 := by nlinarith
    have hmul : 2 * p + 1 ≤ (c * p + 2 * p + 1) ^ 2 * (2 * p + 1) := by nlinarith
    nlinarith
  have hmem_ivt : 2 * p ∈ f '' Set.Icc u_lo u_hi :=
    intermediate_value_Icc hlo_le_hi hf_cont ⟨hf_lo, hf_hi⟩
  rcases hmem_ivt with ⟨u₀, ⟨hu₀_lo, _⟩, hfu₀⟩
  have hu₀_pos : 0 < u₀ := by
    by_contra hle
    push_neg at hle
    have : u₀ = 0 := by
      have : 0 ≤ u_lo := mul_nonneg hc hp.le
      linarith
    dsimp [f] at hfu₀
    rw [this] at hfu₀
    linarith
  let A₀ : ℝ := u₀ ^ 3
  have hA₀_pos : 0 < A₀ := pow_pos hu₀_pos 3
  have hA₀_pow : A₀ ^ ((2 : ℝ) / 3) = u₀ ^ 2 := by
    dsimp [A₀]
    rw [← Real.rpow_natCast u₀ 3, ← Real.rpow_mul hu₀_pos.le]
    norm_num
  have hA₀_fp : A₀ = p * (2 + c * A₀ ^ ((2 : ℝ) / 3)) := by
    rw [hA₀_pow]
    dsimp [A₀]
    dsimp [f] at hfu₀
    linarith
  refine ⟨A₀, ⟨hA₀_pos, hA₀_fp⟩, ?_⟩
  rintro A₁ ⟨hA₁_pos, hA₁_fp⟩
  obtain ⟨hu₁_pos, h2₁, h3₁⟩ := rpow_third_relations hA₁_pos
  set u₁ := A₁ ^ ((1 : ℝ) / 3)
  have hfu₁ : u₁ ^ 2 * (u₁ - c * p) = 2 * p := by
    rw [h2₁, h3₁] at hA₁_fp
    linarith
  have hfu₀' : u₀ ^ 2 * (u₀ - c * p) = 2 * p := by
    dsimp [f] at hfu₀
    linarith
  have hu₁_gt : c * p < u₁ := by
    by_contra hle
    push_neg at hle
    have : u₁ ^ 2 * (u₁ - c * p) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg u₁) (by linarith)
    linarith
  have hu₀_gt : c * p < u₀ := by
    by_contra hle
    push_neg at hle
    have : u₀ ^ 2 * (u₀ - c * p) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg u₀) (by linarith)
    linarith
  have hu_eq : u₁ = u₀ := by
    rcases lt_trichotomy u₁ u₀ with hlt | heq | hgt
    · have hsq_lt : u₁ ^ 2 < u₀ ^ 2 := sq_lt_sq' (by linarith) hlt
      have hsub_lt : u₁ - c * p < u₀ - c * p := by linarith
      have hprod_lt : u₁ ^ 2 * (u₁ - c * p) < u₀ ^ 2 * (u₀ - c * p) :=
        mul_lt_mul'' hsq_lt hsub_lt (sq_nonneg u₁) (by linarith)
      linarith
    · exact heq
    · have hsq_lt : u₀ ^ 2 < u₁ ^ 2 := sq_lt_sq' (by linarith) hgt
      have hsub_lt : u₀ - c * p < u₁ - c * p := by linarith
      have hprod_lt : u₀ ^ 2 * (u₀ - c * p) < u₁ ^ 2 * (u₁ - c * p) :=
        mul_lt_mul'' hsq_lt hsub_lt (sq_nonneg u₀) (by linarith)
      linarith
  rw [h3₁, hu_eq]

/-- **Master Proposition (`prop:beta-stability`):**
Bundles unique global minimisation of `E_A(Z)` at `p*(A) = betaStabilityLine A a_C a_A`,
exact fixed-point equivalence `p*(A) = p ↔ A = p (2 + (a_C / (2 a_A)) A^{2/3})`, and unique
positive fixed-point solvability `∃! A* > 0`. -/
theorem beta_stability_unique_minimiser_and_fixed_point
    (A p a_C a_A : ℝ) (hA : 0 < A) (hp : 0 < p) (hC : 0 ≤ a_C) (haA : 0 < a_A) :
    (∀ Z : ℝ,
      bindingCostEA A a_C a_A Z - bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) =
        (a_C / A ^ ((1 : ℝ) / 3) + 4 * a_A / A) * (Z - betaStabilityLine A a_C a_A) ^ 2) ∧
      (∀ Z : ℝ, bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) ≤ bindingCostEA A a_C a_A Z) ∧
      (∀ Z : ℝ,
        bindingCostEA A a_C a_A Z = bindingCostEA A a_C a_A (betaStabilityLine A a_C a_A) ↔
          Z = betaStabilityLine A a_C a_A) ∧
      (betaStabilityLine A a_C a_A = p ↔
        A = p * (2 + (a_C / (2 * a_A)) * A ^ ((2 : ℝ) / 3))) ∧
      (∃! A_star : ℝ, 0 < A_star ∧
        A_star = p * (2 + (a_C / (2 * a_A)) * A_star ^ ((2 : ℝ) / 3))) := by
  obtain ⟨hsq, hmin, huniq⟩ := betaStabilityLine_unique_minimiser A a_C a_A hA hC haA
  obtain ⟨heq, hexu⟩ := betaStability_fixed_point_exists_unique p a_C a_A hp hC haA
  exact ⟨hsq, hmin, huniq, heq A hA, hexu⟩

end QOU.Braiding

/-!
## The stability line as the unique isobar minimiser (`prop:beta-stability`, Steps 1–4)

`betaStabilityLine` above is a definition. The theorems below prove the
proposition's content under hypothesis (H):

* `isobar_gap` / `isobar_unique_min` (any strictly ordered commutative ring):
  for `E(Z) = k Z² + m (A - 2Z)²` with `k ≥ 0`, `m > 0` and `(k + 4m) Z* = 2 m A`,
  `E(Z) - E(Z*) = (k + 4m)(Z - Z*)²`, so `Z*` is the unique minimiser
  (Steps 1–2 without derivatives);
* `beta_stability` (`ℝ`, `rpow`): with `k = a_C / A^{1/3}`, `m = a_A / A`, the
  point `betaStabilityLine A a_C a_A` is the unique minimiser of `isobarEnergy`;
* `fixed_point_unique` / `fixed_point_exists` (Step 4): for `p > 0`, `c ≥ 0` the
  equation `A = p (2 + c A^{2/3})` has exactly one positive solution.

`Z` ranges over the reals, as in the proof; the integer-`Z` rounding and the
`q`-integer coefficient assignments for `a_C`, `a_A` are not formalised (the
latter are adopted, not derived).
-/

namespace QOU.Nuclear.BetaStability

section RingCore

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Completing the square along the isobar.** -/
theorem isobar_gap (k m A Z Zs : R) (hZ : (k + 4 * m) * Zs = 2 * m * A) :
    (k * Z ^ 2 + m * (A - 2 * Z) ^ 2) - (k * Zs ^ 2 + m * (A - 2 * Zs) ^ 2)
      = (k + 4 * m) * (Z - Zs) ^ 2 := by
  linear_combination 2 * (Z - Zs) * hZ

/-- **The critical point is the unique minimiser** when `k ≥ 0`, `m > 0`. -/
theorem isobar_unique_min (k m A Z Zs : R) (hk : 0 ≤ k) (hm : 0 < m)
    (hZ : (k + 4 * m) * Zs = 2 * m * A) (hne : Z ≠ Zs) :
    k * Zs ^ 2 + m * (A - 2 * Zs) ^ 2 < k * Z ^ 2 + m * (A - 2 * Z) ^ 2 := by
  have hgap := isobar_gap k m A Z Zs hZ
  have hsq : 0 < (Z - Zs) ^ 2 := by
    have : Z - Zs ≠ 0 := sub_ne_zero.mpr hne
    positivity
  have hpos : 0 < (k + 4 * m) * (Z - Zs) ^ 2 := mul_pos (by linarith) hsq
  linarith

/-- **Step 4, uniqueness (cubic form).** With `t = A^{1/3}`, two positive solutions
of `t³ = p (2 + c t²)` coincide (`p > 0`; no sign condition on `c` is needed). -/
theorem cubic_root_unique (p c t u : R) (hp : 0 < p) (ht : 0 < t) (hu : 0 < u)
    (htt : t ^ 3 = p * (2 + c * t ^ 2)) (huu : u ^ 3 = p * (2 + c * u ^ 2)) : t = u := by
  have ht' : p * c < t := by nlinarith [sq_nonneg t, mul_pos ht ht]
  have hu' : p * c < u := by nlinarith [sq_nonneg u, mul_pos hu hu]
  have key : (t - u) * (t ^ 2 + t * u + u ^ 2 - p * c * (t + u)) = 0 := by
    linear_combination htt - huu
  rcases mul_eq_zero.mp key with h | h
  · linarith
  · nlinarith [mul_pos ht hu, mul_pos hu hu]

end RingCore

open Real

/-- The `Z`-dependent binding cost along an isobar, hypothesis (H). -/
noncomputable def isobarEnergy (A a_C a_A Z : ℝ) : ℝ :=
  a_C * Z ^ 2 / A ^ ((1 : ℝ) / 3) + a_A * (A - 2 * Z) ^ 2 / A

/-- **`prop:beta-stability`, Steps 1–2.** For `A > 0`, `a_C ≥ 0`, `a_A > 0`, the line
`p*(A) = A / (2 + a_C A^{2/3}/(2 a_A))` is the unique minimiser of the isobar energy. -/
theorem beta_stability (A a_C a_A : ℝ) (hA : 0 < A) (hC : 0 ≤ a_C) (haA : 0 < a_A)
    (Z : ℝ) (hne : Z ≠ QOU.Braiding.betaStabilityLine A a_C a_A) :
    isobarEnergy A a_C a_A (QOU.Braiding.betaStabilityLine A a_C a_A)
      < isobarEnergy A a_C a_A Z := by
  set c := A ^ ((1 : ℝ) / 3) with hc
  set c2 := A ^ ((2 : ℝ) / 3) with hc2
  have hcpos : 0 < c := Real.rpow_pos_of_pos hA _
  have hc2pos : 0 < c2 := Real.rpow_pos_of_pos hA _
  have hcc : c * c2 = A := by
    rw [hc, hc2, ← Real.rpow_add hA]; norm_num
  set D := 2 + a_C * c2 / (2 * a_A) with hD
  have hDpos : 0 < D := by
    have : 0 ≤ a_C * c2 / (2 * a_A) := div_nonneg (mul_nonneg hC hc2pos.le) (by linarith)
    linarith
  have hci : c * c⁻¹ = 1 := mul_inv_cancel₀ hcpos.ne'
  have hAi : A * A⁻¹ = 1 := mul_inv_cancel₀ hA.ne'
  have hDi : D * D⁻¹ = 1 := mul_inv_cancel₀ hDpos.ne'
  have hti : (2 * a_A) * (2 * a_A)⁻¹ = 1 := mul_inv_cancel₀ (by linarith)
  have hline : QOU.Braiding.betaStabilityLine A a_C a_A = A * D⁻¹ := by
    unfold QOU.Braiding.betaStabilityLine; rw [div_eq_mul_inv]
  have hDe : 2 * a_A * D = 4 * a_A + a_C * c2 := by
    rw [hD]; linear_combination a_C * c2 * hti
  have hZ : (a_C * c⁻¹ + 4 * (a_A * A⁻¹)) * (A * D⁻¹) = 2 * (a_A * A⁻¹) * A := by
    have e1 : (a_C * c⁻¹ + 4 * (a_A * A⁻¹)) * A = a_C * c2 + 4 * a_A := by
      rw [← hcc]
      linear_combination (a_C * c2) * hci + 4 * a_A * (hcc ▸ hAi : c * c2 * (c * c2)⁻¹ = 1)
    calc (a_C * c⁻¹ + 4 * (a_A * A⁻¹)) * (A * D⁻¹)
        = (a_C * c2 + 4 * a_A) * D⁻¹ := by rw [← e1]; ring
      _ = 2 * a_A * (D * D⁻¹) := by linear_combination (-D⁻¹) * hDe
      _ = 2 * (a_A * A⁻¹) * A := by linear_combination 2 * a_A * hDi - 2 * a_A * hAi
  have hmin := isobar_unique_min (a_C * c⁻¹) (a_A * A⁻¹) A Z (A * D⁻¹)
    (mul_nonneg hC (inv_nonneg.mpr hcpos.le)) (mul_pos haA (inv_pos.mpr hA)) hZ
    (by rw [← hline]; exact hne)
  unfold isobarEnergy
  rw [hline, ← hc]
  simp only [div_eq_mul_inv]
  linarith [hmin, show a_C * (A * D⁻¹) ^ 2 * c⁻¹ + a_A * (A - 2 * (A * D⁻¹)) ^ 2 * A⁻¹
      = a_C * c⁻¹ * (A * D⁻¹) ^ 2 + a_A * A⁻¹ * (A - 2 * (A * D⁻¹)) ^ 2 by ring,
    show a_C * Z ^ 2 * c⁻¹ + a_A * (A - 2 * Z) ^ 2 * A⁻¹
      = a_C * c⁻¹ * Z ^ 2 + a_A * A⁻¹ * (A - 2 * Z) ^ 2 by ring]

/-- **Step 4, uniqueness.** For `p > 0`, two positive solutions of
`A = p (2 + c A^{2/3})` coincide. -/
theorem fixed_point_unique (p c A B : ℝ) (hp : 0 < p) (hA : 0 < A) (hB : 0 < B)
    (hAA : A = p * (2 + c * A ^ ((2 : ℝ) / 3))) (hBB : B = p * (2 + c * B ^ ((2 : ℝ) / 3))) :
    A = B := by
  have cube : ∀ X : ℝ, 0 < X → (X ^ ((1 : ℝ) / 3)) ^ 3 = X ∧
      (X ^ ((1 : ℝ) / 3)) ^ 2 = X ^ ((2 : ℝ) / 3) := by
    intro X hX
    constructor
    · rw [← Real.rpow_natCast, ← Real.rpow_mul hX.le]; norm_num
    · rw [← Real.rpow_natCast, ← Real.rpow_mul hX.le]; norm_num
  obtain ⟨hA3, hA2⟩ := cube A hA
  obtain ⟨hB3, hB2⟩ := cube B hB
  have htu := cubic_root_unique p c (A ^ ((1 : ℝ) / 3)) (B ^ ((1 : ℝ) / 3)) hp
    (Real.rpow_pos_of_pos hA _) (Real.rpow_pos_of_pos hB _)
    (by rw [hA3, hA2]; exact hAA) (by rw [hB3, hB2]; exact hBB)
  rw [← hA3, ← hB3, htu]

/-- **Step 4, existence.** For `p > 0`, `c ≥ 0` there is a positive solution of
`A = p (2 + c A^{2/3})` (intermediate value theorem on `t³ - p c t² - 2p`, `A = t³`). -/
theorem fixed_point_exists (p c : ℝ) (hp : 0 < p) (hc : 0 ≤ c) :
    ∃ A : ℝ, 0 < A ∧ A = p * (2 + c * A ^ ((2 : ℝ) / 3)) := by
  set T := p * c + 2 * p + 1 with hT
  have hT1 : 1 ≤ T := by nlinarith [mul_nonneg hp.le hc]
  have hcont : ContinuousOn (fun t : ℝ => t ^ 3 - p * c * t ^ 2 - 2 * p) (Set.Icc 0 T) := by
    fun_prop
  have hmem : (0 : ℝ) ∈ Set.Icc ((fun t : ℝ => t ^ 3 - p * c * t ^ 2 - 2 * p) 0)
      ((fun t : ℝ => t ^ 3 - p * c * t ^ 2 - 2 * p) T) := by
    constructor
    · simp only; nlinarith
    · simp only
      have : T ^ 3 - p * c * T ^ 2 - 2 * p = T ^ 2 * (T - p * c) - 2 * p := by ring
      rw [this]
      have hTp : T - p * c = 2 * p + 1 := by rw [hT]; ring
      rw [hTp]
      nlinarith [sq_nonneg T]
  obtain ⟨t, ⟨ht0, _⟩, hteq⟩ := intermediate_value_Icc (by linarith) hcont hmem
  simp only at hteq
  have htpos : 0 < t := by
    rcases lt_or_eq_of_le ht0 with h | h
    · exact h
    · rw [← h] at hteq; nlinarith
  refine ⟨t ^ 3, by positivity, ?_⟩
  have h2 : (t ^ 3) ^ ((2 : ℝ) / 3) = t ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul htpos.le, ← Real.rpow_natCast]; norm_num
  rw [h2]
  linear_combination hteq

end QOU.Nuclear.BetaStability
