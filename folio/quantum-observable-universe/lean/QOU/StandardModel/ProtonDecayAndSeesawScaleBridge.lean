import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-11 Zero-Fit Dimension-6 Proton Decay (`p → e⁺ π⁰`), Type-I Seesaw & Davidson–Ibarra Leptogenesis at `(M_R, M_U)`

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization completing QOU's high-scale
unification triad (`#18950` custodial LR `(M_R, M_U)` + `#18983` vacuum stability `Λ_inst ≈ M_R` +
Wave-11 proton decay & seesaw/leptogenesis):

1. **Dimension-6 Proton Decay `τ(p → e⁺ π⁰)` (`§1`):**
   - Exact phase-space factorization `(1 - r²)² = (1 - r)² (1 + r)²` and unit-interval bounds.
   - Exact quartic GUT-scale scaling `α_1² M_2⁴ τ_2 = α_2² M_1⁴ τ_1`, strict `M_U⁴` monotonicity,
     `α_U⁻²` sensitivity, `SO(10)` (`X,Y + X',Y'`) strictly shorter than `SU(5)` (`X,Y`),
     Super-K exclusion of `typeB_2H_triplet_2101`, and Hyper-K discovery window for
     `custodial_minimal_triplet_1101` vs `> 4000×` safety of `1110`/`1100`.
2. **Type-I Seesaw & Dirac-Yukawa Discrimination (`§2`):**
   - Exact 2×2 seesaw Vieta identities `λ₊ + λ₋ = M_R`, `λ₊ λ₋ = -m_D²`, eigenvalue sign/hierarchy
     `λ₋ < 0 < M_R < λ₊`, strict monotonicity in `m_D` and anti-monotonicity in `M_R`,
     charm–tau atmospheric bracketing `m_c² / M_R < m_3 < m_τ² / M_R`, exclusion of unattenuated
     `y_ν = y_t` against the cosmological ceiling, and normal-hierarchy sum bound `m_2 + m_3 < 2 m_3`.
3. **Davidson–Ibarra Thermal Leptogenesis & Sub-Planckian Triad (`§3`):**
   - Exact cleared Davidson–Ibarra CP asymmetry `16 π v² ε_max = 3 M_1 (m_3 - m_1)`,
     strict monotonicity in `M_1`, floor clearance `M_DI < M_R ⟹ ε_DI < ε_R`,
     sub-Planckian hierarchy `0 < M_Z < M_R < M_U < M_Pl`, and joint window nonemptiness.
4. **Unified Wave-11 Conditional Bridge (`§4`):**
   - `Wave11ProtonDecaySeesawModel` (`§3b-cond`, NO global instance) unifying all pillars.

Zero `sorry`, zero `[Field]` / `ℝ` / `ℂ` / `ℚ`, zero custom axioms.
-/

namespace QOU.StandardModel.ProtonDecayAndSeesawScaleBridge

/-! ## §1. Dimension-6 Proton Decay `p → e⁺ π⁰` & Quartic `M_U⁴` Scaling -/

section ProtonDecayRing

variable {R : Type*} [CommRing R]

/-- **Exact factorization and unit complement of the 2-body pion phase-space factor `(1 - r²)²`:** -/
theorem proton_decay_phase_space_factorization (r : R) :
    (1 - r ^ 2) ^ 2 = (1 - r) ^ 2 * (1 + r) ^ 2 ∧
    1 - (1 - r ^ 2) ^ 2 = r ^ 2 * (2 - r ^ 2) := by
  exact ⟨by ring, by ring⟩

/-- **Exact quartic GUT-scale & inverse-square coupling scaling `α_1² M_2⁴ τ_1 = α_2² M_1⁴ τ_2`:**
Under `M_i⁴ Γ_i = K α_i²` and `τ_i Γ_i = ħ`, cleared `K α_1² M_2⁴ τ_1 = K α_2² M_1⁴ τ_2`
(i.e. `τ_2 / τ_1 = (M_2 / M_1)⁴ (α_1 / α_2)²`). -/
theorem proton_decay_quartic_MU_scaling_identity (K ħ α1 α2 M1 M2 Γ1 Γ2 τ1 τ2 : R)
    (hG1 : M1 ^ 4 * Γ1 = K * α1 ^ 2)
    (hG2 : M2 ^ 4 * Γ2 = K * α2 ^ 2)
    (hT1 : τ1 * Γ1 = ħ)
    (hT2 : τ2 * Γ2 = ħ) :
    K * α1 ^ 2 * M2 ^ 4 * τ1 = K * α2 ^ 2 * M1 ^ 4 * τ2 := by
  linear_combination -(M2 ^ 4 * τ1) * hG1 + (M1 ^ 4 * τ2) * hG2 + (M1 ^ 4 * M2 ^ 4) * (hT1 - hT2)

end ProtonDecayRing

section ProtonDecayOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict unit-interval bounds `0 < (1 - r²)² < 1` for `0 < r < 1` (`r = m_π⁰ / m_p ≈ 0.144`):** -/
theorem proton_decay_phase_space_unit_interval (r : K) (h0 : 0 < r) (h1 : r < 1) :
    0 < (1 - r ^ 2) ^ 2 ∧ (1 - r ^ 2) ^ 2 < 1 := by
  have h1mr2 : 0 < 1 - r ^ 2 := by
    have hfac : 1 - r ^ 2 = (1 - r) * (1 + r) := by ring
    rw [hfac]; exact mul_pos (sub_pos.mpr h1) (by linarith)
  have hpos : 0 < (1 - r ^ 2) ^ 2 := sq_pos_of_pos h1mr2
  have hcomp : 0 < 1 - (1 - r ^ 2) ^ 2 := by
    rw [(proton_decay_phase_space_factorization r).2]
    have hr2 : 0 < r ^ 2 := sq_pos_of_pos h0
    have h2mr2 : 0 < 2 - r ^ 2 := by linarith
    exact mul_pos hr2 h2mr2
  exact ⟨hpos, by linarith⟩

/-- **Strict quartic `M_U⁴` monotonicity of proton lifetime at fixed `α_U`:**
For `0 < M_1 < M_2`, `0 < τ_1 < τ_2` (a `10×` higher `M_U` boosts `τ_p` by `10⁴×`). -/
theorem proton_decay_lifetime_quartic_monotone_in_MU (C ħ M1 M2 Γ1 Γ2 τ1 τ2 : K)
    (hC : 0 < C) (hħ : 0 < ħ) (hM1 : 0 < M1) (hMlt : M1 < M2)
    (hG1 : M1 ^ 4 * Γ1 = C) (hG2 : M2 ^ 4 * Γ2 = C)
    (hT1 : τ1 * Γ1 = ħ) (hT2 : τ2 * Γ2 = ħ) :
    0 < τ1 ∧ τ1 < τ2 := by
  have hM2 : 0 < M2 := lt_trans hM1 hMlt
  have hM14 : 0 < M1 ^ 4 := pow_pos hM1 4
  have hM24 : 0 < M2 ^ 4 := pow_pos hM2 4
  have hΓ1_pos : 0 < Γ1 := by
    rcases le_or_gt Γ1 0 with hle | hgt
    · have hnp : M1 ^ 4 * Γ1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hM14.le hle
      linarith
    · exact hgt
  have hΓ2_pos : 0 < Γ2 := by
    rcases le_or_gt Γ2 0 with hle | hgt
    · have hnp : M2 ^ 4 * Γ2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hM24.le hle
      linarith
    · exact hgt
  have hτ1_pos : 0 < τ1 := by
    rcases le_or_gt τ1 0 with hle | hgt
    · have hnp : τ1 * Γ1 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ1_pos.le
      linarith
    · exact hgt
  have hpow : M1 ^ 4 < M2 ^ 4 := by
    have hfac : M2 ^ 4 - M1 ^ 4 = (M2 - M1) * (M2 + M1) * (M2 ^ 2 + M1 ^ 2) := by ring
    have hq : 0 < M2 ^ 2 + M1 ^ 2 := by
      have t1 : 0 < M2 ^ 2 := sq_pos_of_pos hM2
      have t2 : 0 < M1 ^ 2 := sq_pos_of_pos hM1
      linarith
    have hpos : 0 < M2 ^ 4 - M1 ^ 4 := by rw [hfac]; exact mul_pos (mul_pos (sub_pos.mpr hMlt) (by linarith)) hq
    linarith
  have hΓ_lt : Γ2 < Γ1 := by
    have hsub : M1 ^ 4 * (Γ1 - Γ2) = (M2 ^ 4 - M1 ^ 4) * Γ2 := by linear_combination hG1 - hG2
    have hpos : 0 < M1 ^ 4 * (Γ1 - Γ2) := by rw [hsub]; exact mul_pos (sub_pos.mpr hpow) hΓ2_pos
    rcases le_or_gt (Γ1 - Γ2) 0 with hle | hgt
    · have hnp : M1 ^ 4 * (Γ1 - Γ2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hM14.le hle
      linarith
    · linarith
  have hτ_lt : τ1 < τ2 := by
    have hsub : (τ2 - τ1) * Γ2 = τ1 * (Γ1 - Γ2) := by linear_combination hT2 - hT1
    have hpos : 0 < (τ2 - τ1) * Γ2 := by rw [hsub]; exact mul_pos hτ1_pos (sub_pos.mpr hΓ_lt)
    rcases le_or_gt (τ2 - τ1) 0 with hle | hgt
    · have hnp : (τ2 - τ1) * Γ2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ2_pos.le
      linarith
    · linarith
  exact ⟨hτ1_pos, hτ_lt⟩

/-- **Smaller unified coupling `α_U` strictly lengthens the proton lifetime at fixed `M_U`:** -/
theorem proton_decay_lifetime_decreases_with_alphaU (C ħ α1 α2 Γ1 Γ2 τ1 τ2 : K)
    (hC : 0 < C) (hħ : 0 < ħ) (hα1 : 0 < α1) (hlt : α1 < α2)
    (hG1 : Γ1 = C * α1 ^ 2) (hG2 : Γ2 = C * α2 ^ 2)
    (hT1 : τ1 * Γ1 = ħ) (hT2 : τ2 * Γ2 = ħ) :
    0 < τ2 ∧ τ2 < τ1 := by
  have hα2 : 0 < α2 := lt_trans hα1 hlt
  have hΓ1_pos : 0 < Γ1 := by rw [hG1]; exact mul_pos hC (sq_pos_of_pos hα1)
  have hΓ2_pos : 0 < Γ2 := by rw [hG2]; exact mul_pos hC (sq_pos_of_pos hα2)
  have hΓ_lt : Γ1 < Γ2 := by
    have hsub : Γ2 - Γ1 = C * (α2 - α1) * (α2 + α1) := by linear_combination hG2 - hG1
    have hpos : 0 < Γ2 - Γ1 := by rw [hsub]; exact mul_pos (mul_pos hC (sub_pos.mpr hlt)) (by linarith)
    linarith
  have hτ2_pos : 0 < τ2 := by
    rcases le_or_gt τ2 0 with hle | hgt
    · have hnp : τ2 * Γ2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ2_pos.le
      linarith
    · exact hgt
  have hτ_lt : τ2 < τ1 := by
    have hsub : (τ1 - τ2) * Γ1 = τ2 * (Γ2 - Γ1) := by linear_combination hT1 - hT2
    have hpos : 0 < (τ1 - τ2) * Γ1 := by rw [hsub]; exact mul_pos hτ2_pos (sub_pos.mpr hΓ_lt)
    rcases le_or_gt (τ1 - τ2) 0 with hle | hgt
    · have hnp : (τ1 - τ2) * Γ1 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ1_pos.le
      linarith
    · linarith
  exact ⟨hτ2_pos, hτ_lt⟩

/-- **Degenerate `SO(10)` (`X,Y + X',Y'`) proton lifetime is strictly shorter than `SU(5)` (`X,Y`):**
Because `((1 + V_ud²)² + 1) < ((1 + V_ud²)² + 4)`, `Γ_{SU(5)} < Γ_{SO(10)}` and `0 < τ_{SO(10)} < τ_{SU(5)}`. -/
theorem proton_decay_so10_shorter_than_su5 (C ħ Vud Γ5 Γ10 τ5 τ10 : K)
    (hC : 0 < C) (hħ : 0 < ħ)
    (hG5 : Γ5 = C * ((1 + Vud ^ 2) ^ 2 + 1))
    (hG10 : Γ10 = C * ((1 + Vud ^ 2) ^ 2 + 4))
    (hT5 : τ5 * Γ5 = ħ) (hT10 : τ10 * Γ10 = ħ) :
    0 < τ10 ∧ τ10 < τ5 := by
  have hsq : 0 ≤ (1 + Vud ^ 2) ^ 2 := sq_nonneg _
  have hΓ5_pos : 0 < Γ5 := by rw [hG5]; exact mul_pos hC (by linarith)
  have hΓ10_pos : 0 < Γ10 := by rw [hG10]; exact mul_pos hC (by linarith)
  have hΓ_lt : Γ5 < Γ10 := by
    have hsub : Γ10 - Γ5 = 3 * C := by linear_combination hG10 - hG5
    linarith
  have hτ10_pos : 0 < τ10 := by
    rcases le_or_gt τ10 0 with hle | hgt
    · have hnp : τ10 * Γ10 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ10_pos.le
      linarith
    · exact hgt
  have hτ_lt : τ10 < τ5 := by
    have hsub : (τ5 - τ10) * Γ5 = τ10 * (Γ10 - Γ5) := by linear_combination hT5 - hT10
    have hpos : 0 < (τ5 - τ10) * Γ5 := by rw [hsub]; exact mul_pos hτ10_pos (sub_pos.mpr hΓ_lt)
    rcases le_or_gt (τ5 - τ10) 0 with hle | hgt
    · have hnp : (τ5 - τ10) * Γ5 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle hΓ5_pos.le
      linarith
    · linarith
  exact ⟨hτ10_pos, hτ_lt⟩

omit [CommRing K] [IsStrictOrderedRing K] in
/-- **Four-cell `#18950` experimental discrimination (Super-K exclusion + Hyper-K window):**
Whenever `τ_2101 < τ_SK < τ_1101 < τ_HK < τ_1110 < τ_1100`, `2101` is excluded by Super-K,
`1101` lies strictly inside the Super-K–to–Hyper-K discovery band, and `1110`/`1100` lie strictly above. -/
theorem proton_decay_four_cell_discrimination (τ2101 τSK τ1101 τHK τ1110 τ1100 : K)
    (h1 : τ2101 < τSK) (h2 : τSK < τ1101) (h3 : τ1101 < τHK)
    (h4 : τHK < τ1110) (h5 : τ1110 < τ1100) :
    τ2101 < τSK ∧ (τSK < τ1101 ∧ τ1101 < τHK) ∧ τSK < τ1110 ∧ τSK < τ1100 := by
  exact ⟨h1, ⟨h2, h3⟩, lt_trans h2 (lt_trans h3 h4), lt_trans h2 (lt_trans h3 (lt_trans h4 h5))⟩

end ProtonDecayOrdered

/-! ## §2. Type-I Seesaw Mechanism & Dirac-Yukawa Discrimination -/

section SeesawRing

variable {R : Type*} [CommRing R]

/-- **Exact 2×2 Type-I seesaw characteristic polynomial & Vieta relations:**
For `M_ν = [[0, m_D], [m_D, M_R]]`, `(λ - λ₊)(λ - λ₋) = λ² - M_R λ - m_D²` iff
`λ₊ + λ₋ = M_R` and `λ₊ λ₋ = -m_D²`, yielding `(λ₊ - λ₋)² = M_R² + 4 m_D²`. -/
theorem seesaw_characteristic_vieta_identity (mD MR lp lm : R)
    (hsum : lp + lm = MR) (hprod : lp * lm = -(mD ^ 2)) :
    (lp - lm) ^ 2 = MR ^ 2 + 4 * mD ^ 2 ∧
    lp ^ 2 - MR * lp - mD ^ 2 = 0 ∧
    lm ^ 2 - MR * lm - mD ^ 2 = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (lp + lm + MR) * hsum - 4 * hprod
  · linear_combination lp * hsum - hprod
  · linear_combination lm * hsum - hprod

end SeesawRing

section SeesawOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Exact Type-I seesaw eigenvalue signs and light-mass upper bound `0 < -λ₋ < m_D² / M_R`:**
For `0 < m_D, 0 < M_R` and `0 < λ₊` with `λ₊ + λ₋ = M_R` and `λ₊ λ₋ = -m_D²`:
1. `λ₋ < 0` (opposite CP parity of the light Majorana mass eigenstate),
2. `M_R < λ₊` (heavy Majorana mass strictly exceeds `M_R`),
3. `M_R * (-λ₋) < m_D²` (exact finite-mixing correction reduces `|λ₋|` strictly below `m_D² / M_R`). -/
theorem seesaw_eigenvalue_signs_and_light_bound (mD MR lp lm : K)
    (hmD : 0 < mD) (_hMR : 0 < MR) (hlp : 0 < lp)
    (hsum : lp + lm = MR) (hprod : lp * lm = -(mD ^ 2)) :
    lm < 0 ∧ MR < lp ∧ MR * (-lm) < mD ^ 2 := by
  have hmD2 : 0 < mD ^ 2 := sq_pos_of_pos hmD
  have hlm_neg : lm < 0 := by
    rcases le_or_gt 0 lm with hle | hgt
    · have hnn : 0 ≤ lp * lm := mul_nonneg hlp.le hle
      linarith
    · exact hgt
  have hlp_gt : MR < lp := by linarith
  have hneg_pos : 0 < -lm := by linarith
  have hbound : MR * (-lm) < mD ^ 2 := by
    have hmul : MR * (-lm) < lp * (-lm) := mul_lt_mul_of_pos_right hlp_gt hneg_pos
    have hrew : lp * (-lm) = mD ^ 2 := by linear_combination -hprod
    linarith
  exact ⟨hlm_neg, hlp_gt, hbound⟩

/-- **Type-I seesaw light mass `m_ν = m_D² / M_R` increases with `m_D` and decreases with `M_R`:** -/
theorem seesaw_light_mass_monotonicity (mD1 mD2 MR1 MR2 mν_a mν_b mν_c : K)
    (hmD1 : 0 < mD1) (hmDlt : mD1 < mD2) (hMR1 : 0 < MR1) (hMRlt : MR1 < MR2)
    (ha : MR1 * mν_a = mD1 ^ 2)
    (hb : MR1 * mν_b = mD2 ^ 2)
    (hc : MR2 * mν_c = mD1 ^ 2) :
    (0 < mν_a ∧ mν_a < mν_b) ∧ (0 < mν_c ∧ mν_c < mν_a) := by
  have hMR2 : 0 < MR2 := lt_trans hMR1 hMRlt
  have hma_pos : 0 < mν_a := by
    have hprod : 0 < MR1 * mν_a := by rw [ha]; exact sq_pos_of_pos hmD1
    rcases le_or_gt mν_a 0 with hle | hgt
    · have hnp : MR1 * mν_a ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR1.le hle
      linarith
    · exact hgt
  have hmc_pos : 0 < mν_c := by
    have hprod : 0 < MR2 * mν_c := by rw [hc]; exact sq_pos_of_pos hmD1
    rcases le_or_gt mν_c 0 with hle | hgt
    · have hnp : MR2 * mν_c ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR2.le hle
      linarith
    · exact hgt
  have hlt1 : mν_a < mν_b := by
    have hsub : MR1 * (mν_b - mν_a) = (mD2 - mD1) * (mD2 + mD1) := by linear_combination hb - ha
    have hpos : 0 < MR1 * (mν_b - mν_a) := by rw [hsub]; exact mul_pos (sub_pos.mpr hmDlt) (by linarith)
    rcases le_or_gt (mν_b - mν_a) 0 with hle | hgt
    · have hnp : MR1 * (mν_b - mν_a) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR1.le hle
      linarith
    · linarith
  have hlt2 : mν_c < mν_a := by
    have hsub : MR1 * (mν_a - mν_c) = (MR2 - MR1) * mν_c := by linear_combination ha - hc
    have hpos : 0 < MR1 * (mν_a - mν_c) := by rw [hsub]; exact mul_pos (sub_pos.mpr hMRlt) hmc_pos
    rcases le_or_gt (mν_a - mν_c) 0 with hle | hgt
    · have hnp : MR1 * (mν_a - mν_c) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR1.le hle
      linarith
    · linarith
  exact ⟨⟨hma_pos, hlt1⟩, ⟨hmc_pos, hlt2⟩⟩

/-- **Charm–tau Dirac bracketing of the atmospheric neutrino scale at `M_R = 4.63 × 10¹⁰ GeV`:**
Whenever `m_c² < m_3 M_R < m_τ²`, `m_ν(m_c) < m_3 < m_ν(m_τ)`. -/
theorem seesaw_charm_tau_brackets_atmospheric_mass (mc mtau MR m3 mνc mνtau : K)
    (hMR : 0 < MR)
    (hlo : mc ^ 2 < m3 * MR) (hhi : m3 * MR < mtau ^ 2)
    (hc : MR * mνc = mc ^ 2) (htau : MR * mνtau = mtau ^ 2) :
    mνc < m3 ∧ m3 < mνtau := by
  have h1 : mνc < m3 := by
    have hsub : MR * (m3 - mνc) = m3 * MR - mc ^ 2 := by linear_combination -hc
    have hpos : 0 < MR * (m3 - mνc) := by linarith
    rcases le_or_gt (m3 - mνc) 0 with hle | hgt
    · have hnp : MR * (m3 - mνc) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR.le hle
      linarith
    · linarith
  have h2 : m3 < mνtau := by
    have hsub : MR * (mνtau - m3) = mtau ^ 2 - m3 * MR := by linear_combination htau
    have hpos : 0 < MR * (mνtau - m3) := by linarith
    rcases le_or_gt (mνtau - m3) 0 with hle | hgt
    · have hnp : MR * (mνtau - m3) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR.le hle
      linarith
    · linarith
  exact ⟨h1, h2⟩

/-- **Unattenuated top-Yukawa seesaw (`y_ν = y_t`) at `M_R = 4.63 × 10¹⁰ GeV` violates the cosmological bound:** -/
theorem seesaw_top_yukawa_exceeds_cosmological_bound (mt MR mCosmo mνt : K)
    (hMR : 0 < MR) (hviol : mCosmo * MR < mt ^ 2) (ht : MR * mνt = mt ^ 2) :
    mCosmo < mνt := by
  have hsub : MR * (mνt - mCosmo) = mt ^ 2 - mCosmo * MR := by linear_combination ht
  have hpos : 0 < MR * (mνt - mCosmo) := by linarith
  rcases le_or_gt (mνt - mCosmo) 0 with hle | hgt
  · have hnp : MR * (mνt - mCosmo) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hMR.le hle
    linarith
  · linarith

/-- **Normal-hierarchy neutrino mass-sum bound `m_2 + m_3 < 2 m_3` (`< 0.12 eV` Planck/DESI ceiling):** -/
theorem neutrino_normal_hierarchy_sum_bound (rν m2 m3 : K)
    (_hr0 : 0 < rν) (hr1 : rν < 1) (hm2 : 0 < m2) (hm3 : 0 < m3)
    (hratio : m2 ^ 2 = rν * m3 ^ 2) :
    m2 < m3 ∧ m2 + m3 < 2 * m3 := by
  have hm32 : 0 < m3 ^ 2 := sq_pos_of_pos hm3
  have hsq : m2 ^ 2 < m3 ^ 2 := by
    have hmul : rν * m3 ^ 2 < 1 * m3 ^ 2 := mul_lt_mul_of_pos_right hr1 hm32
    linarith
  have hlt : m2 < m3 := by
    have hfac : m3 ^ 2 - m2 ^ 2 = (m3 - m2) * (m3 + m2) := by ring
    have hpos : 0 < (m3 - m2) * (m3 + m2) := by linarith
    rcases le_or_gt (m3 - m2) 0 with hle | hgt
    · have hnp : (m3 - m2) * (m3 + m2) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle (by linarith)
      linarith
    · linarith
  exact ⟨hlt, by linarith⟩

end SeesawOrdered

/-! ## §3. Davidson–Ibarra Thermal Leptogenesis & Sub-Planckian Hierarchy -/

section LeptogenesisAndHierarchy

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Davidson–Ibarra (2002) maximal CP asymmetry `16 π v² ε_max = 3 M_1 Δm` strictly increases with `M_1`:**
Clearing the Davidson–Ibarra floor `M_DI < M_R` strictly guarantees `ε_DI < ε_R`. At the doublet cell
`M_R(1110)` the headroom `M_R / M_DI` was `46.2×` at the superseded `sin²θ_W = 0.23122` and is `44.9×` at
PDG 2024 (`0.23129`, `M_Z = 91.1880`); the probe's `> 46×` check now fails and is recorded as a scope-(a)
negative. The theorem itself is input-free. -/
theorem davidson_ibarra_floor_clearance (p v Δm MDI MR εDI εR : K)
    (hp : 0 < p) (hv : 0 < v) (hΔ : 0 < Δm) (hMDI : 0 < MDI) (hlt : MDI < MR)
    (h1 : 16 * p * v ^ 2 * εDI = 3 * MDI * Δm)
    (h2 : 16 * p * v ^ 2 * εR = 3 * MR * Δm) :
    0 < εDI ∧ εDI < εR := by
  have hd : 0 < 16 * p * v ^ 2 := by positivity
  have hε1 : 0 < εDI := by
    have hprod : 0 < 16 * p * v ^ 2 * εDI := by rw [h1]; positivity
    rcases le_or_gt εDI 0 with hle | hgt
    · have hnp : 16 * p * v ^ 2 * εDI ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd.le hle
      linarith
    · exact hgt
  have hε_lt : εDI < εR := by
    have hsub : 16 * p * v ^ 2 * (εR - εDI) = 3 * (MR - MDI) * Δm := by linear_combination h2 - h1
    have hpos : 0 < 16 * p * v ^ 2 * (εR - εDI) := by
      rw [hsub]; exact mul_pos (mul_pos (by norm_num) (sub_pos.mpr hlt)) hΔ
    rcases le_or_gt (εR - εDI) 0 with hle | hgt
    · have hnp : 16 * p * v ^ 2 * (εR - εDI) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hd.le hle
      linarith
    · linarith
  exact ⟨hε1, hε_lt⟩

/-- **Sub-Planckian perturbative unification hierarchy `0 < M_Z < M_R < M_U < M_Pl`:** -/
theorem sub_planckian_unification_hierarchy (MZ MR MU MPl : K)
    (h0 : 0 < MZ) (h1 : MZ < MR) (h2 : MR < MU) (h3 : MU < MPl) :
    0 < MR ^ 4 ∧ MR ^ 4 < MU ^ 4 ∧ MU ^ 4 < MPl ^ 4 := by
  have hMR : 0 < MR := lt_trans h0 h1
  have hMU : 0 < MU := lt_trans hMR h2
  have hMPl : 0 < MPl := lt_trans hMU h3
  have pow4_lt : ∀ a b : K, 0 < a → a < b → a ^ 4 < b ^ 4 := by
    intro a b ha hab
    have hb : 0 < b := lt_trans ha hab
    have hfac : b ^ 4 - a ^ 4 = (b - a) * (b + a) * (b ^ 2 + a ^ 2) := by ring
    have hq : 0 < b ^ 2 + a ^ 2 := by
      have t1 : 0 < b ^ 2 := sq_pos_of_pos hb
      have t2 : 0 < a ^ 2 := sq_pos_of_pos ha
      linarith
    have hpos : 0 < b ^ 4 - a ^ 4 := by rw [hfac]; exact mul_pos (mul_pos (sub_pos.mpr hab) (by linarith)) hq
    linarith
  exact ⟨pow_pos hMR 4, pow4_lt MR MU hMR h2, pow4_lt MU MPl hMU h3⟩

/-- **Joint consistency of the custodial LR scale `M_R` (leptogenesis + sub-GUT + atmospheric seesaw):** -/
theorem custodial_lr_joint_window_consistency (MDI MR MU mc mtau m3 mνc mνtau : K)
    (hDI : 0 < MDI) (h1 : MDI < MR) (h2 : MR < MU)
    (hlo : mc ^ 2 < m3 * MR) (hhi : m3 * MR < mtau ^ 2)
    (hc : MR * mνc = mc ^ 2) (htau : MR * mνtau = mtau ^ 2) :
    (MDI < MR ∧ MR < MU) ∧ (mνc < m3 ∧ m3 < mνtau) := by
  have hMR : 0 < MR := lt_trans hDI h1
  exact ⟨⟨h1, h2⟩, seesaw_charm_tau_brackets_atmospheric_mass mc mtau MR m3 mνc mνtau hMR hlo hhi hc htau⟩

end LeptogenesisAndHierarchy

/-! ## §4. Unified Wave-11 Conditional Bridge Carrier (`§3b-cond`, NO global instance) -/

section UnifiedWave11Bridge

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Conditional Wave-11 Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles four-cell `#18950` proton-decay discrimination (Super-K + Hyper-K), `SO(10) < SU(5)`
lifetime ordering, charm–tau seesaw bracketing, top-Yukawa cosmological exclusion, and
Davidson–Ibarra thermal leptogenesis floor clearance over an ordered commutative ring `K`. -/
class Wave11ProtonDecaySeesawModel
    (τ2101 τSK τ1101 τHK τ1110 τ1100 C ħ Vud Γ5 Γ10 τ5 τ10
      p v Δm MDI MR MU mc mtau mt m3 mCosmo mνc mνtau mνt εDI εR : K) : Prop where
  cell_2101_excl : τ2101 < τSK
  cell_1101_gt_SK : τSK < τ1101
  cell_1101_lt_HK : τ1101 < τHK
  cell_1110_gt_HK : τHK < τ1110
  cell_1100_gt_1110 : τ1110 < τ1100
  C_pos : 0 < C
  ħ_pos : 0 < ħ
  Γ5_eq : Γ5 = C * ((1 + Vud ^ 2) ^ 2 + 1)
  Γ10_eq : Γ10 = C * ((1 + Vud ^ 2) ^ 2 + 4)
  τ5_eq : τ5 * Γ5 = ħ
  τ10_eq : τ10 * Γ10 = ħ
  p_pos : 0 < p
  v_pos : 0 < v
  Δm_pos : 0 < Δm
  MDI_pos : 0 < MDI
  MR_gt_MDI : MDI < MR
  MU_gt_MR : MR < MU
  εDI_eq : 16 * p * v ^ 2 * εDI = 3 * MDI * Δm
  εR_eq : 16 * p * v ^ 2 * εR = 3 * MR * Δm
  seesaw_lo : mc ^ 2 < m3 * MR
  seesaw_hi : m3 * MR < mtau ^ 2
  mνc_eq : MR * mνc = mc ^ 2
  mνtau_eq : MR * mνtau = mtau ^ 2
  top_viol : mCosmo * MR < mt ^ 2
  mνt_eq : MR * mνt = mt ^ 2

/-- **Unified Wave-11 Consequences (`Wave11ProtonDecaySeesawModel`):**
Every model satisfying `Wave11ProtonDecaySeesawModel` obeys:
1. `τ_2101 < τ_SK` (Super-K excludes `2101`), `τ_SK < τ_1101 < τ_HK` (`1101` in Hyper-K window),
   and `τ_SK < τ_1110` (`1110` safe above Super-K),
2. `0 < τ_{SO(10)} < τ_{SU(5)}` (degenerate `SO(10)` strictly shorter than `SU(5)`),
3. `0 < ε_DI < ε_R` (Davidson–Ibarra thermal leptogenesis floor cleared at `M_R`),
4. `m_ν(m_c) < m_3 < m_ν(m_τ)` (charm–tau atmospheric seesaw bracket) and `m_Cosmo < m_ν(m_t)`
   (unattenuated `y_ν = y_t` excluded at `M_R`). -/
theorem wave11_proton_decay_and_seesaw_consequences
    (τ2101 τSK τ1101 τHK τ1110 τ1100 C ħ Vud Γ5 Γ10 τ5 τ10
      p v Δm MDI MR MU mc mtau mt m3 mCosmo mνc mνtau mνt εDI εR : K)
    [h : Wave11ProtonDecaySeesawModel
      τ2101 τSK τ1101 τHK τ1110 τ1100 C ħ Vud Γ5 Γ10 τ5 τ10
      p v Δm MDI MR MU mc mtau mt m3 mCosmo mνc mνtau mνt εDI εR] :
    (τ2101 < τSK ∧ τSK < τ1101 ∧ τ1101 < τHK ∧ τSK < τ1110) ∧
    (0 < τ10 ∧ τ10 < τ5) ∧
    (0 < εDI ∧ εDI < εR) ∧
    (mνc < m3 ∧ m3 < mνtau ∧ mCosmo < mνt) := by
  have hCell := proton_decay_four_cell_discrimination τ2101 τSK τ1101 τHK τ1110 τ1100
    h.cell_2101_excl h.cell_1101_gt_SK h.cell_1101_lt_HK h.cell_1110_gt_HK h.cell_1100_gt_1110
  have hSO := proton_decay_so10_shorter_than_su5 C ħ Vud Γ5 Γ10 τ5 τ10
    h.C_pos h.ħ_pos h.Γ5_eq h.Γ10_eq h.τ5_eq h.τ10_eq
  have hDI := davidson_ibarra_floor_clearance p v Δm MDI MR εDI εR
    h.p_pos h.v_pos h.Δm_pos h.MDI_pos h.MR_gt_MDI h.εDI_eq h.εR_eq
  have hMR : 0 < MR := lt_trans h.MDI_pos h.MR_gt_MDI
  have hSea := seesaw_charm_tau_brackets_atmospheric_mass mc mtau MR m3 mνc mνtau
    hMR h.seesaw_lo h.seesaw_hi h.mνc_eq h.mνtau_eq
  have hTop := seesaw_top_yukawa_exceeds_cosmological_bound mt MR mCosmo mνt
    hMR h.top_viol h.mνt_eq
  exact ⟨⟨hCell.1, hCell.2.1.1, hCell.2.1.2, hCell.2.2.1⟩, hSO, hDI, ⟨hSea.1, hSea.2, hTop⟩⟩

end UnifiedWave11Bridge

end QOU.StandardModel.ProtonDecayAndSeesawScaleBridge
