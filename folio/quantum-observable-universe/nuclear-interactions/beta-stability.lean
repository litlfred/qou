import Mathlib.Analysis.SpecialFunctions.Pow.Real


/-!
# QOU.Braiding.beta_stability — Beta-stability line from ∂L_bind/∂p = 0

The stable proton number for a nucleus of mass number A is
p*(A) = A / (2 + a_C·A^{2/3}/(2·a_A)), derived from extremizing
the Skein binding Lagrangian under beta variation.

LaTeX label: `prop:beta-stability`

## References
- [leitner2026] §4/beta-stability

**Ground ring (Lean sibling): archimedean specialisation over `ℝ`**
(AGENTS.md §7c) — the stability line uses `rpow` (`A^{2/3}`), division,
and strict ordering, all of which are archimedean. The underlying
combinatorial `q`-data stays generic over a commutative ring; only this
numerical-evaluation slice is specialised to `ℝ`.
-/

namespace QOU.Braiding

open Real

/-- Beta-stability line: p*(A) = A / (2 + a_C·A^{2/3}/(2·a_A)). -/
-- Ref: [leitner2026] §4/beta-stability
noncomputable def betaStabilityLine (A a_C a_A : ℝ) : ℝ :=
  A / (2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A))

/-- At a_C = 0 (no Coulomb repulsion), all nuclei have p = A/2:
    symmetric nuclear matter. -/
-- Ref: [leitner2026] §4/beta-stability
theorem classical_limit_symmetric (A a_A : ℝ) :
    betaStabilityLine A 0 a_A = A / 2 := by
  unfold betaStabilityLine
  simp

/-- The denominator of the stability line is > 2 when a_C > 0 and A > 0,
    so p*(A) < A/2: heavy nuclei have more neutrons than protons. -/
-- Ref: [leitner2026] §4/beta-stability
theorem neutron_excess (A a_C a_A : ℝ) (hA : 0 < A) (hC : 0 < a_C) (haA : 0 < a_A) :
    betaStabilityLine A a_C a_A < A / 2 := by
  unfold betaStabilityLine
  have hpow : 0 < A ^ ((2 : ℝ) / 3) := Real.rpow_pos_of_pos hA _
  have h1 : 0 < a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) := by
    apply div_pos (mul_pos hC hpow)
    linarith
  have hden : (2 : ℝ) < 2 + a_C * A ^ ((2 : ℝ) / 3) / (2 * a_A) := by linarith
  exact div_lt_div_of_pos_left hA (by norm_num) hden

/-- Stable neutron number: n*(p) = A*(p) - p where A*(p) is the
    fixed point of A = p·(2 + a_C·A^{2/3}/(2·a_A)). -/
-- Ref: [leitner2026] §4/beta-stability
noncomputable def stableNeutronNumber (p : ℕ) (A_stable : ℝ) : ℝ :=
  A_stable - p

/-- The n/p ratio is 1 when the stable mass number is 2p (the
    symmetric a_C = 0 fixed point). -/
-- Ref: [leitner2026] §4/beta-stability
theorem nOverP_classical (p : ℕ) (hp : 0 < p) :
    stableNeutronNumber p (2 * p) / p = 1 := by
  unfold stableNeutronNumber
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  field_simp
  ring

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
