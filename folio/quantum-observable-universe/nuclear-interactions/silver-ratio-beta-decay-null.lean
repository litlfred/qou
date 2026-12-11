import Mathlib.Tactic
import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal

/-!
# QOU.ParticleInteractions.SilverRatioBetaDecayNull

Complete formalization of [`prop:silver-ratio-beta-decay-null`](silver-ratio-beta-decay-null.md)
and [`silver-ratio-beta-decay-null-proof.md`](silver-ratio-beta-decay-null-proof.md):

1. Defines `heckeSkein q = q - 1/q`, `crossingEnergy q = h/2`, `netProton q = 1 - h/2`,
   `netNeutron q = 1 - 3h/2 + h²/2`, and `deltaNet q = netNeutron q - netProton q`.
2. Proves all three boxed forms of `Δ(net)`:
   `deltaNet q = h(h - 2)/2 = (q² - 1)(q² - 2q - 1)/(2q²) = 2 E_× (E_× - 1)` for `q ≠ 0`.
3. Proves the zero-locus equivalences `Δ(net) = 0 ↔ h ∈ {0, 2} ↔ E_× ∈ {0, 1} ↔ E_×² = E_×`,
   and on the positive aether range `q > 0` proves `Δ(net) = 0 ↔ q = 1 ∨ q = 1 + √2`, with
   the conjugate root `1 - √2 < 0` excluded from `q > 0`.
4. At the silver mean `q = 1 + √2`:
   - Item 1: `h = 2`, so the Hecke quadratic `σ² = h σ + 1` becomes `σ² = 2σ + 1`, whose roots
     are `{1 + √2, 1 - √2}`, agreeing with the Hecke eigenvalues `{q, -q⁻¹}` since
     `-(1 + √2)⁻¹ = 1 - √2`;
   - Item 2: `net(p) = net(n) = 1 - h/2 = 1 - E_× = 0`;
   - Mass-formula denominator `ℏ_q² = (1 - q⁻¹)²`: vanishes at `q = 1`, equals `6 - 4√2 ∈ (0, 1)`
     at `q = 1 + √2`, and `|1 + √2| = 1 + √2 ≠ 1`.

-- Ref: [leitner2026] prop:silver-ratio-beta-decay-null
-- Ref: [leitner2026] prop:neutron-qvalue-symbolic
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349-383
-- Ref: [hoefsmit1974] Hoefsmit, Representations of Hecke algebras of finite groups with BN-pairs
-/

namespace QOU.ParticleInteractions

/-- Hecke skein parameter `h = q - q⁻¹`. -/
noncomputable def heckeSkein (q : ℝ) : ℝ := q - 1 / q

/-- Per-crossing energy `E_×(q) = h/2 = (q - q⁻¹)/2`. -/
noncomputable def crossingEnergy (q : ℝ) : ℝ := heckeSkein q / 2

/-- Single-wrap proton coordinate-sum trace `net(p) = 1 - h/2`. -/
noncomputable def netProton (q : ℝ) : ℝ := 1 - heckeSkein q / 2

/-- Single-wrap neutron coordinate-sum trace `net(n) = 1 - 3h/2 + h²/2`. -/
noncomputable def netNeutron (q : ℝ) : ℝ :=
  1 - 3 * heckeSkein q / 2 + (heckeSkein q) ^ 2 / 2

/-- Neutron-minus-proton coordinate-sum difference `Δ(net) = net(n) - net(p)`. -/
noncomputable def deltaNet (q : ℝ) : ℝ :=
  netNeutron q - netProton q

/-- The silver mean `1 + √2`. -/
noncomputable def silverMean : ℝ := 1 + Real.sqrt 2

/-- The silver conjugate `1 - √2`. -/
noncomputable def silverConjugate : ℝ := 1 - Real.sqrt 2

/-- Equivalence of all three boxed expressions for `Δ(net)` on `q ≠ 0`. -/
theorem deltaNet_three_boxed_forms (q : ℝ) (hq : q ≠ 0) :
    deltaNet q = heckeSkein q * (heckeSkein q - 2) / 2 ∧
      deltaNet q = (q ^ 2 - 1) * (q ^ 2 - 2 * q - 1) / (2 * q ^ 2) ∧
      deltaNet q = 2 * crossingEnergy q * (crossingEnergy q - 1) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold deltaNet netNeutron netProton
    ring
  · unfold deltaNet netNeutron netProton heckeSkein
    field_simp
    ring
  · unfold deltaNet netNeutron netProton crossingEnergy
    ring

/-- The silver ratio conjugates `1 ± √2` are the exact roots of `x² - 2x - 1 = 0`. -/
theorem silver_ratio_polynomial_root :
    silverMean ^ 2 - 2 * silverMean - 1 = 0 ∧
      silverConjugate ^ 2 - 2 * silverConjugate - 1 = 0 := by
  unfold silverMean silverConjugate
  refine ⟨?_, ?_⟩ <;> (
    ring_nf
    rw [Real.sq_sqrt (by norm_num : (2 : ℝ) ≥ 0)]
    ring
  )

/-- Exact root factorization `x² - 2x - 1 = 0 ↔ x = 1 + √2 ∨ x = 1 - √2`. -/
theorem sq_sub_two_mul_sub_one_eq_zero_iff (x : ℝ) :
    x ^ 2 - 2 * x - 1 = 0 ↔ x = silverMean ∨ x = silverConjugate := by
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hfac : x ^ 2 - 2 * x - 1 = (x - silverMean) * (x - silverConjugate) := by
    unfold silverMean silverConjugate
    symm
    calc (x - (1 + Real.sqrt 2)) * (x - (1 - Real.sqrt 2))
        = (x - 1) ^ 2 - Real.sqrt 2 ^ 2 := by ring
      _ = x ^ 2 - 2 * x - 1 := by rw [hs]; ring
  rw [hfac, mul_eq_zero, sub_eq_zero, sub_eq_zero]

/-- `1 - √2 < 0 < 1 + √2`: the silver conjugate lies outside the positive aether range `q > 0`. -/
theorem silverConjugate_neg_and_silverMean_pos :
    silverConjugate < 0 ∧ 0 < silverMean := by
  unfold silverConjugate silverMean
  have hgt1 : (1 : ℝ) < Real.sqrt 2 := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  exact ⟨by linarith, by linarith⟩

/-- **β-decay null condition**: `Δ(net)` vanishes iff `h = 0` or `h = 2`. -/
theorem beta_decay_null_iff_h_zero_or_two (q : ℝ) (_hq : q > 0) :
    deltaNet q = 0 ↔ heckeSkein q = 0 ∨ heckeSkein q = 2 := by
  have heq : deltaNet q = heckeSkein q * (heckeSkein q - 2) / 2 := by
    unfold deltaNet netNeutron netProton; ring
  rw [heq]
  constructor
  · intro h
    have h' : heckeSkein q * (heckeSkein q - 2) = 0 := by linarith
    rcases mul_eq_zero.mp h' with h1 | h2
    · exact Or.inl h1
    · exact Or.inr (by linarith)
  · rintro (h1 | h2)
    · simp [h1]
    · rw [h2]; norm_num

/-- Crossing-energy and squaring-idempotent characterization of `Δ(net) = 0`. -/
theorem deltaNet_eq_zero_iff_crossingEnergy (q : ℝ) :
    (deltaNet q = 0 ↔ crossingEnergy q = 0 ∨ crossingEnergy q = 1) ∧
      ((crossingEnergy q) ^ 2 = crossingEnergy q ↔
        crossingEnergy q = 0 ∨ crossingEnergy q = 1) := by
  have heq : deltaNet q = 2 * crossingEnergy q * (crossingEnergy q - 1) := by
    unfold deltaNet netNeutron netProton crossingEnergy; ring
  refine ⟨?_, ?_⟩
  · rw [heq]
    constructor
    · intro h
      have h' : crossingEnergy q * (crossingEnergy q - 1) = 0 := by linarith
      rcases mul_eq_zero.mp h' with h0 | h1
      · exact Or.inl h0
      · exact Or.inr (sub_eq_zero.mp h1)
    · rintro (h0 | h1)
      · simp [h0]
      · simp [h1]
  · constructor
    · intro h
      have h' : crossingEnergy q * (crossingEnergy q - 1) = 0 := by linear_combination h
      rcases mul_eq_zero.mp h' with h0 | h1
      · exact Or.inl h0
      · exact Or.inr (sub_eq_zero.mp h1)
    · rintro (h0 | h1)
      · rw [h0]; ring
      · rw [h1]; ring

/-- On the positive aether range `q > 0`, `Δ(net) = 0` holds if and only if `q = 1` or
`q = 1 + √2`. -/
theorem deltaNet_eq_zero_iff_one_or_silverMean {q : ℝ} (hq : 0 < q) :
    deltaNet q = 0 ↔ q = 1 ∨ q = silverMean := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  rw [(deltaNet_three_boxed_forms q hq0).2.1]
  have hden : 2 * q ^ 2 ≠ 0 := by positivity
  rw [div_eq_zero_iff, or_iff_left hden, mul_eq_zero]
  constructor
  · rintro (hq2 | hquad)
    · have hfac : (q - 1) * (q + 1) = 0 := by linear_combination hq2
      rcases mul_eq_zero.mp hfac with hm | hp
      · exact Or.inl (sub_eq_zero.mp hm)
      · exfalso; linarith
    · rcases (sq_sub_two_mul_sub_one_eq_zero_iff q).mp hquad with hsm | hsc
      · exact Or.inr hsm
      · exfalso
        have hneg := silverConjugate_neg_and_silverMean_pos.1
        linarith
  · rintro (rfl | rfl)
    · left; ring
    · right; exact silver_ratio_polynomial_root.1

/-- **Item 1 (Hecke relation & eigenvalues at the silver mean):** at `q = 1 + √2`, `h = 2`,
the Hecke eigenvalue pair `{q, -q⁻¹}` equals `{1 + √2, 1 - √2}`, and the Hecke quadratic
`σ² = h σ + 1` becomes `σ² = 2σ + 1`, whose roots are `1 ± √2`. -/
theorem hecke_quadratic_silver_ratio_self_referential :
    heckeSkein silverMean = 2 ∧
      crossingEnergy silverMean = 1 ∧
      -silverMean⁻¹ = silverConjugate ∧
      ∀ x : ℝ, (x ^ 2 = heckeSkein silverMean * x + 1 ↔
        x = silverMean ∨ x = silverConjugate) := by
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hpos : silverMean ≠ 0 := ne_of_gt silverConjugate_neg_and_silverMean_pos.2
  have hprod : silverMean * (-silverConjugate) = 1 := by
    unfold silverMean silverConjugate
    calc (1 + Real.sqrt 2) * -(1 - Real.sqrt 2)
        = Real.sqrt 2 ^ 2 - 1 := by ring
      _ = 1 := by rw [hs]; ring
  have hinv : silverMean⁻¹ = -silverConjugate := by
    rw [inv_eq_iff_eq_inv]
    exact eq_inv_of_mul_eq_one_right (by linear_combination hprod)
  have hh : heckeSkein silverMean = 2 := by
    unfold heckeSkein
    rw [one_div, hinv]
    unfold silverMean silverConjugate
    ring
  refine ⟨hh, ?_, ?_, ?_⟩
  · unfold crossingEnergy; rw [hh]; norm_num
  · rw [hinv, neg_neg]
  · intro x
    rw [hh, ← sq_sub_two_mul_sub_one_eq_zero_iff]
    constructor <;> intro h <;> linarith

/-- **Item 2 & mass-formula denominator remarks:** at `q = 1 + √2`, `net(p) = net(n) = 0`, while
`ℏ_q² = (1 - q⁻¹)²` vanishes at `q = 1` and equals `6 - 4√2 ∈ (0, 1)` at `q = 1 + √2`, with
`|1 + √2| = 1 + √2 ≠ 1`. -/
theorem silver_ratio_nets_and_planck_denominator :
    netProton silverMean = 0 ∧
      netNeutron silverMean = 0 ∧
      1 - heckeSkein silverMean / 2 = 0 ∧
      1 - crossingEnergy silverMean = 0 ∧
      (1 - (1 : ℝ)⁻¹) ^ 2 = 0 ∧
      (1 - silverMean⁻¹) ^ 2 = 6 - 4 * Real.sqrt 2 ∧
      0 < (1 - silverMean⁻¹) ^ 2 ∧
      (1 - silverMean⁻¹) ^ 2 < 1 ∧
      |silverMean| = silverMean ∧
      |silverMean| ≠ 1 := by
  have h1 := hecke_quadratic_silver_ratio_self_referential
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hinv : silverMean⁻¹ = Real.sqrt 2 - 1 := by
    have := h1.2.2.1
    unfold silverConjugate at this
    linarith
  have hhbar_sq : (1 - silverMean⁻¹) ^ 2 = 6 - 4 * Real.sqrt 2 := by
    rw [hinv]
    calc (1 - (Real.sqrt 2 - 1)) ^ 2
        = 4 - 4 * Real.sqrt 2 + Real.sqrt 2 ^ 2 := by ring
      _ = 6 - 4 * Real.sqrt 2 := by rw [hs]; ring
  have hgt54 : (5 / 4 : ℝ) < Real.sqrt 2 := by
    have : ((5 / 4 : ℝ) ^ 2) < 2 := by norm_num
    calc (5 / 4 : ℝ) = Real.sqrt ((5 / 4 : ℝ) ^ 2) := (Real.sqrt_sq (by norm_num)).symm
      _ < Real.sqrt 2 := Real.sqrt_lt_sqrt (by norm_num) this
  have hlt32 : Real.sqrt 2 < 3 / 2 := by
    have : (2 : ℝ) < (3 / 2 : ℝ) ^ 2 := by norm_num
    calc Real.sqrt 2 < Real.sqrt ((3 / 2 : ℝ) ^ 2) := Real.sqrt_lt_sqrt (by norm_num) this
      _ = 3 / 2 := Real.sqrt_sq (by norm_num)
  refine ⟨?_, ?_, ?_, ?_, by norm_num, hhbar_sq, ?_, ?_, ?_, ?_⟩
  · unfold netProton; rw [h1.1]; norm_num
  · unfold netNeutron; rw [h1.1]; norm_num
  · rw [h1.1]; norm_num
  · rw [h1.2.1]; norm_num
  · rw [hhbar_sq]; linarith
  · rw [hhbar_sq]; linarith
  · exact abs_of_pos silverConjugate_neg_and_silverMean_pos.2
  · rw [abs_of_pos silverConjugate_neg_and_silverMean_pos.2]
    unfold silverMean; linarith

/-- **At silver ratio, `b² = 7/8` exactly.** -/
theorem hoefsmit_b_squared_at_silver_ratio :
    let q : ℝ := 1 + Real.sqrt 2
    (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 = 7 / 8 := by
  have hs : Real.sqrt 2 * Real.sqrt 2 = 2 :=
    Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  show ((1 + Real.sqrt 2) ^ 4 + (1 + Real.sqrt 2) ^ 2 + 1) /
        ((1 + Real.sqrt 2) ^ 2 + 1) ^ 2 = 7 / 8
  have hq2 : (1 + Real.sqrt 2) ^ 2 = 3 + 2 * Real.sqrt 2 := by
    have h : (1 + Real.sqrt 2) ^ 2 =
        1 + 2 * Real.sqrt 2 + Real.sqrt 2 * Real.sqrt 2 := by ring
    rw [h, hs]; ring
  have hq4 : (1 + Real.sqrt 2) ^ 4 = 17 + 12 * Real.sqrt 2 := by
    have h1 : (1 + Real.sqrt 2) ^ 4 = ((1 + Real.sqrt 2) ^ 2) ^ 2 := by ring
    rw [h1, hq2]
    have h2 : (3 + 2 * Real.sqrt 2 : ℝ) ^ 2 =
        9 + 12 * Real.sqrt 2 + 4 * (Real.sqrt 2 * Real.sqrt 2) := by ring
    rw [h2, hs]; ring
  rw [hq2, hq4]
  have hden : ((3 + 2 * Real.sqrt 2 : ℝ) + 1) ^ 2 = 24 + 16 * Real.sqrt 2 := by
    have h : ((3 + 2 * Real.sqrt 2 : ℝ) + 1) ^ 2 =
        16 + 16 * Real.sqrt 2 + 4 * (Real.sqrt 2 * Real.sqrt 2) := by ring
    rw [h, hs]; ring
  rw [hden]
  have hden_pos : (24 + 16 * Real.sqrt 2 : ℝ) > 0 := by positivity
  rw [div_eq_div_iff (ne_of_gt hden_pos) (by norm_num : (8 : ℝ) ≠ 0)]
  ring

/-- **Complete Master Theorem for `prop:silver-ratio-beta-decay-null`.** -/
theorem silver_ratio_beta_decay_null_complete :
    -- 1. All three boxed expressions for Δ(net) = net(n) - net(p)
    (∀ q : ℝ, q ≠ 0 →
      deltaNet q = netNeutron q - netProton q ∧
      deltaNet q = heckeSkein q * (heckeSkein q - 2) / 2 ∧
      deltaNet q = (q ^ 2 - 1) * (q ^ 2 - 2 * q - 1) / (2 * q ^ 2) ∧
      deltaNet q = 2 * crossingEnergy q * (crossingEnergy q - 1)) ∧
    -- 2. Zero-set equivalences in h, E_×, idempotence E_×² = E_×, and positive roots q ∈ {1, 1 + √2}
    (∀ q : ℝ, 0 < q →
      (deltaNet q = 0 ↔ heckeSkein q = 0 ∨ heckeSkein q = 2) ∧
      (deltaNet q = 0 ↔ crossingEnergy q = 0 ∨ crossingEnergy q = 1) ∧
      ((crossingEnergy q) ^ 2 = crossingEnergy q ↔
        crossingEnergy q = 0 ∨ crossingEnergy q = 1) ∧
      (deltaNet q = 0 ↔ q = 1 ∨ q = silverMean)) ∧
    silverConjugate < 0 ∧
    -- 3. Item 1: Hecke quadratic σ² = 2σ + 1 and eigenvalue coincidence {q, -q⁻¹} = {1 ± √2}
    (heckeSkein silverMean = 2 ∧
      crossingEnergy silverMean = 1 ∧
      -silverMean⁻¹ = silverConjugate ∧
      ∀ x : ℝ, (x ^ 2 = heckeSkein silverMean * x + 1 ↔
        x = silverMean ∨ x = silverConjugate)) ∧
    -- 4. Item 2 & denominator remarks: net(p) = net(n) = 0, ℏ_q² behavior at q = 1 and q = 1 + √2
    (netProton silverMean = 0 ∧
      netNeutron silverMean = 0 ∧
      1 - heckeSkein silverMean / 2 = 0 ∧
      1 - crossingEnergy silverMean = 0 ∧
      (1 - (1 : ℝ)⁻¹) ^ 2 = 0 ∧
      (1 - silverMean⁻¹) ^ 2 = 6 - 4 * Real.sqrt 2 ∧
      0 < (1 - silverMean⁻¹) ^ 2 ∧
      (1 - silverMean⁻¹) ^ 2 < 1 ∧
      |silverMean| = silverMean ∧
      |silverMean| ≠ 1) ∧
    -- 5. Volume-conjecture limit separation: as q → ∞, ℏ_q → 1 and Vol / ℏ_q² → Vol
    (Filter.Tendsto SilverRatioBetaDecayNull.hbarQ Filter.atTop (nhds (1 : ℝ)) ∧
      ∀ V : ℝ, Filter.Tendsto (SilverRatioBetaDecayNull.volTerm V) Filter.atTop (nhds V)) := by
  refine ⟨?_, ?_, silverConjugate_neg_and_silverMean_pos.1,
    hecke_quadratic_silver_ratio_self_referential,
    silver_ratio_nets_and_planck_denominator,
    ⟨SilverRatioBetaDecayNull.tendsto_hbarQ_atTop,
      SilverRatioBetaDecayNull.tendsto_volTerm_atTop⟩⟩
  · intro q hq
    have hb := deltaNet_three_boxed_forms q hq
    exact ⟨rfl, hb.1, hb.2.1, hb.2.2⟩
  · intro q hq
    have hc := deltaNet_eq_zero_iff_crossingEnergy q
    exact ⟨beta_decay_null_iff_h_zero_or_two q hq,
      hc.1, hc.2, deltaNet_eq_zero_iff_one_or_silverMean hq⟩

end QOU.ParticleInteractions
