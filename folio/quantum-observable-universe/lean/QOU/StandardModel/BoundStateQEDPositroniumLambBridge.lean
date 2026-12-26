import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-7 Zero-Fit Bound-State Precision QED: Positronium Decays, Muonium HFS & Hydrogen/Muonic-Hydrogen Lamb Shift

Pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]` formalization of the exact algebraic,
sign, monotonicity, and bracket-enclosure theorems underpinning QOU's Wave-7 bound-state QED bridge:

1. **Positronium Decay Widths (`§1`):**
   - Exact Ore–Powell tree ratio `9 π Γ_0(o-Ps) = 4 (π² - 9) α Γ_0(p-Ps)`, strict positivity
     and 3-photon suppression `0 < Γ_0(o-Ps) < Γ_0(p-Ps)`.
   - 1-loop QED width reduction (`Γ_1L < Γ_0`) for both Harris–Brown `p-Ps` and
     Caswell–Lepage–Sapirstein `o-Ps`, plus opposite signs of the 2-loop `α² ln(1/α)` logs.
2. **Muonium & Hydrogen Ground-State Hyperfine Splitting (`§2`):**
   - Exact calculus-free difference identity
     `x₂ (1 + x₁)³ - x₁ (1 + x₂)³ = (x₂ - x₁) (1 - x₁ x₂ (3 + x₁ + x₂))`,
     proving strict anti-monotonicity of `Δν_F(Mu)` in `m_μ/m_e` (`R2 > R1 ⟹ Δν_Mu(R2) < Δν_Mu(R1)`).
   - Recoil attenuation of the mass-ratio elasticity `0 < (1 - 2 x)/(1 + x) < 1`, Breit vs
     Kroll–Pollock sign opposition, and exact linear scaling of hydrogen 21 cm HFS in `μ_p`.
3. **Muonic-Hydrogen & Electronic-Hydrogen `2S-2P` Lamb Shift (`§3`):**
   - Exact cubic reduced-mass amplification `m_{r,H}³ C_FS(μH) = m_{r,μH}³ C_FS(H)` and
     strict ordering `0 < m_{r,H} < m_{r,μH} ⟹ C_FS(H) < C_FS(μH)`.
   - Opposite finite-size monotonicity in `r_E^p` (`E_L(μH)` decreases, `E_L(H)` increases),
     exact Cloudy Bag bracket transfer to both `2P - 2S` (`μH`) and `2S - 2P` (`H`),
     and exact rational QED constant checks (`11/24 + 3/8 = 5/6`, `139/32 + 5/48 = 427/96`).
4. **Unified Wave-7 Conditional Bridge (`§4`):**
   - `Wave7BoundStateQEDModel` (`§3b-cond`, NO global instance) unifying all three pillars.

Zero `sorry`, zero `[Field]` / `ℝ` / `ℂ` / `ℚ`, zero custom axioms.
-/

namespace QOU.StandardModel.BoundStateQEDPositroniumLambBridge

/-! ## §1. Positronium Decay Widths (`p-Ps → 2γ` & `o-Ps → 3γ`) -/

section PositroniumRing

variable {R : Type*} [CommRing R]

/-- **Exact Ore–Powell / Pirenne–Wheeler tree-level positronium width ratio:**
Under `2 ħ Γ_{p0} = α⁵ m` and `9 π ħ Γ_{o0} = 2 (π² - 9) α⁶ m`, the cleared ratio
`9 π ħ Γ_{o0} = 4 (π² - 9) α ħ Γ_{p0}` holds identically over any commutative ring `R`. -/
theorem positronium_tree_ratio_identity (p ħ m α Γp0 Γo0 : R)
    (hp0 : 2 * ħ * Γp0 = α ^ 5 * m)
    (ho0 : 9 * p * ħ * Γo0 = 2 * (p ^ 2 - 9) * α ^ 6 * m) :
    9 * p * ħ * Γo0 = 4 * (p ^ 2 - 9) * α * (ħ * Γp0) := by
  linear_combination ho0 - 2 * (p ^ 2 - 9) * α * hp0

end PositroniumRing

section PositroniumOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict positivity and 3-photon suppression `0 < Γ_0(o-Ps) < Γ_0(p-Ps)`:**
Since `3 < π` (`π² - 9 > 0`) and `4 (π² - 9) α < 9 π`, the tree-level `o-Ps → 3γ` width
is strictly positive and strictly smaller than `p-Ps → 2γ`. -/
theorem positronium_ops_positive_and_suppressed (p ħ m α Γp0 Γo0 : K)
    (hp3 : 3 < p) (hħ : 0 < ħ) (hm : 0 < m) (hα : 0 < α)
    (hsupp : 4 * (p ^ 2 - 9) * α < 9 * p)
    (hp0 : 2 * ħ * Γp0 = α ^ 5 * m)
    (ho0 : 9 * p * ħ * Γo0 = 2 * (p ^ 2 - 9) * α ^ 6 * m) :
    0 < Γo0 ∧ Γo0 < Γp0 := by
  have hp_pos : 0 < p := by linarith
  have hpi2 : 0 < p ^ 2 - 9 := by
    have hfac : p ^ 2 - 9 = (p - 3) * (p + 3) := by ring
    rw [hfac]
    exact mul_pos (by linarith) (by linarith)
  have hΓp_pos : 0 < Γp0 := by
    have hden : 0 < 2 * ħ := by linarith
    have hprod : 0 < 2 * ħ * Γp0 := by rw [hp0]; exact mul_pos (pow_pos hα 5) hm
    rcases le_or_gt Γp0 0 with hle | hgt
    · have hnp : 2 * ħ * Γp0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  have h9pħ : 0 < 9 * p * ħ := mul_pos (by linarith) hħ
  have hΓo_pos : 0 < Γo0 := by
    have hprod : 0 < 9 * p * ħ * Γo0 := by
      rw [ho0]
      exact mul_pos (mul_pos (by linarith) (pow_pos hα 6)) hm
    rcases le_or_gt Γo0 0 with hle | hgt
    · have hnp : 9 * p * ħ * Γo0 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h9pħ.le hle
      linarith
    · exact hgt
  have hrat := positronium_tree_ratio_identity p ħ m α Γp0 Γo0 hp0 ho0
  have hlt : Γo0 < Γp0 := by
    have hsub : 9 * p * ħ * (Γp0 - Γo0) = (9 * p - 4 * (p ^ 2 - 9) * α) * (ħ * Γp0) := by
      linear_combination -hrat
    have hpos : 0 < 9 * p * ħ * (Γp0 - Γo0) := by
      rw [hsub]
      exact mul_pos (sub_pos.mpr hsupp) (mul_pos hħ hΓp_pos)
    rcases le_or_gt (Γp0 - Γo0) 0 with hle | hgt
    · have hnp : 9 * p * ħ * (Γp0 - Γo0) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h9pħ.le hle
      linarith
    · linarith
  exact ⟨hΓo_pos, hlt⟩

/-- **1-loop QED radiative reduction of both `p-Ps` (Harris–Brown) and `o-Ps` (CLS) widths:**
Whenever `c₁ < 0` and `-c₁ α < π`, the 1-loop width `π Γ_1 = Γ_0 (π + c₁ α)` satisfies
`0 < Γ_1 < Γ_0`. (For `p-Ps`, `4 c₁ = p² - 20 < 0` since `p < 4`.) -/
theorem positronium_1L_qed_reduces_width (p α c1 Γ0 Γ1 : K)
    (hp : 0 < p) (hα : 0 < α) (hc1 : c1 < 0) (hΓ0 : 0 < Γ0)
    (hpert : -c1 * α < p)
    (h1 : p * Γ1 = Γ0 * (p + c1 * α)) :
    0 < Γ1 ∧ Γ1 < Γ0 := by
  have hfac_pos : 0 < p + c1 * α := by
    have hrew : p + c1 * α = p - (-c1 * α) := by ring
    linarith
  have hΓ1_pos : 0 < Γ1 := by
    have hprod : 0 < p * Γ1 := by rw [h1]; exact mul_pos hΓ0 hfac_pos
    rcases le_or_gt Γ1 0 with hle | hgt
    · have hnp : p * Γ1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hp.le hle
      linarith
    · exact hgt
  have hlt : Γ1 < Γ0 := by
    have hsub : p * (Γ0 - Γ1) = Γ0 * ((-c1) * α) := by linear_combination -h1
    have hpos : 0 < p * (Γ0 - Γ1) := by
      rw [hsub]
      exact mul_pos hΓ0 (mul_pos (by linarith) hα)
    rcases le_or_gt (Γ0 - Γ1) 0 with hle | hgt
    · have hnp : p * (Γ0 - Γ1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hp.le hle
      linarith
    · linarith
  exact ⟨hΓ1_pos, hlt⟩

/-- **Opposite signs of the 2-loop `α² ln(1/α)` logarithms in `p-Ps` (`+2`) vs `o-Ps` (`-1/3`):** -/
theorem positronium_2L_log_opposite_signs (α L δp δo : K)
    (hα : 0 < α) (hL : 0 < L)
    (hp : δp = 2 * α ^ 2 * L)
    (ho : 3 * δo = -(α ^ 2 * L)) :
    0 < δp ∧ δo < 0 := by
  have hα2L : 0 < α ^ 2 * L := mul_pos (sq_pos_of_pos hα) hL
  exact ⟨by linarith, by linarith⟩

end PositroniumOrdered

/-! ## §2. Muonium & Hydrogen Ground-State Hyperfine Splitting -/

section HyperfineRing

variable {R : Type*} [CommRing R]

/-- **Exact calculus-free difference identity for the Fermi hyperfine recoil factor `x / (1 + x)³`:**
`x₂ (1 + x₁)³ - x₁ (1 + x₂)³ = (x₂ - x₁) (1 - x₁ x₂ (3 + x₁ + x₂))`.
For all physical lepton mass ratios `0 < x₁, x₂ < 1/2`, the second factor is manifestly positive. -/
theorem fermi_hfs_recoil_difference_identity (x1 x2 : R) :
    x2 * (1 + x1) ^ 3 - x1 * (1 + x2) ^ 3 =
      (x2 - x1) * (1 - x1 * x2 * (3 + x1 + x2)) := by
  ring

/-- **Exact cleared scaling of Fermi HFS with inverse mass ratio `r = m_μ / m_e` (`r * x = 1`):**
Under `r * x = 1`, `3 (1 + x)³ ν_F = 16 α² R x ↔ 3 (r + 1)³ ν_F = 16 α² R r²`. -/
theorem fermi_hfs_mass_ratio_rewrite (α Rinf r x νF : R) (hrx : r * x = 1) :
    (3 * (1 + x) ^ 3 * νF = 16 * α ^ 2 * Rinf * x) ↔
    (3 * (r + 1) ^ 3 * νF = 16 * α ^ 2 * Rinf * r ^ 2) := by
  have hpow : r ^ 3 * (1 + x) ^ 3 = (r + 1) ^ 3 := by
    linear_combination (r ^ 2 * (1 + x) ^ 2 + r * (1 + x) * (r + 1) + (r + 1) ^ 2) * hrx
  have hpow_inv : x ^ 3 * (r + 1) ^ 3 = (1 + x) ^ 3 := by
    linear_combination (x ^ 2 * (r + 1) ^ 2 + x * (r + 1) * (1 + x) + (1 + x) ^ 2) * hrx
  constructor
  · intro h
    linear_combination r ^ 3 * h - 3 * νF * hpow + 16 * α ^ 2 * Rinf * r ^ 2 * hrx
  · intro h
    linear_combination x ^ 3 * h - 3 * νF * hpow_inv + 16 * α ^ 2 * Rinf * x * (r * x + 1) * hrx

end HyperfineRing

section HyperfineOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict anti-monotonicity of Muonium Fermi HFS in `m_μ / m_e` (`R2 > R1 ⟹ ν_F(R2) < ν_F(R1)`):**
With `x = m_e / m_μ`, whenever `0 < x₂ < x₁ < 1/2` (equivalently `2 < r₁ < r₂`), the Fermi HFS
frequency satisfies `0 < ν₂ < ν₁`. Directly proves the negative sign of QOU's `-928.9 Hz`
(`-208.1 ppb`) muonium shift under the `+211.2 ppb` muon mass residual. -/
theorem muonium_hfs_strictly_decreasing_in_mass_ratio (α Rinf x1 x2 ν1 ν2 : K)
    (hα : 0 < α) (hR : 0 < Rinf)
    (hx2 : 0 < x2) (hlt : x2 < x1) (hx1 : 2 * x1 < 1)
    (h1 : 3 * (1 + x1) ^ 3 * ν1 = 16 * α ^ 2 * Rinf * x1)
    (h2 : 3 * (1 + x2) ^ 3 * ν2 = 16 * α ^ 2 * Rinf * x2) :
    0 < ν2 ∧ ν2 < ν1 := by
  have hx1_pos : 0 < x1 := lt_trans hx2 hlt
  have h1px1 : 0 < 1 + x1 := by linarith
  have h1px2 : 0 < 1 + x2 := by linarith
  have hden1 : 0 < 3 * (1 + x1) ^ 3 := by positivity
  have hden2 : 0 < 3 * (1 + x2) ^ 3 := by positivity
  have hν2_pos : 0 < ν2 := by
    have hprod : 0 < 3 * (1 + x2) ^ 3 * ν2 := by
      rw [h2]; exact mul_pos (mul_pos (mul_pos (by norm_num) (sq_pos_of_pos hα)) hR) hx2
    rcases le_or_gt ν2 0 with hle | hgt
    · have hnp : 3 * (1 + x2) ^ 3 * ν2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden2.le hle
      linarith
    · exact hgt
  have hprod_lt : x1 * x2 * (3 + x1 + x2) < 1 := by
    have h4x1x2 : 4 * (x1 * x2) < 1 := by
      have h2x2 : 2 * x2 < 1 := by linarith
      have hm : (2 * x1) * (2 * x2) < 1 * 1 := mul_lt_mul hx1 h2x2.le (by linarith) (by norm_num)
      linarith
    have hsum : 3 + x1 + x2 < 4 := by linarith
    have hx1x2_pos : 0 < x1 * x2 := mul_pos hx1_pos hx2
    have hm2 : (x1 * x2) * (3 + x1 + x2) < (x1 * x2) * 4 := mul_lt_mul_of_pos_left hsum hx1x2_pos
    linarith
  have hsub_eq :
      3 * (1 + x1) ^ 3 * (1 + x2) ^ 3 * (ν1 - ν2) =
        16 * α ^ 2 * Rinf * ((x1 - x2) * (1 - x1 * x2 * (3 + x1 + x2))) := by
    have hdiff := fermi_hfs_recoil_difference_identity x2 x1
    linear_combination (1 + x2) ^ 3 * h1 - (1 + x1) ^ 3 * h2 + 16 * α ^ 2 * Rinf * hdiff
  have hsub_pos : 0 < 3 * (1 + x1) ^ 3 * (1 + x2) ^ 3 * (ν1 - ν2) := by
    rw [hsub_eq]
    have hpref : 0 < 16 * α ^ 2 * Rinf := mul_pos (mul_pos (by norm_num) (sq_pos_of_pos hα)) hR
    exact mul_pos hpref (mul_pos (sub_pos.mpr hlt) (sub_pos.mpr hprod_lt))
  have hden12 : 0 < 3 * (1 + x1) ^ 3 * (1 + x2) ^ 3 := by positivity
  have hν_lt : ν2 < ν1 := by
    rcases le_or_gt (ν1 - ν2) 0 with hle | hgt
    · have hnp : 3 * (1 + x1) ^ 3 * (1 + x2) ^ 3 * (ν1 - ν2) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hden12.le hle
      linarith
    · linarith
  exact ⟨hν2_pos, hν_lt⟩

/-- **Exact recoil attenuation of the Muonium HFS mass-ratio elasticity `e = (1 - 2 x) / (1 + x)`:**
For `0 < x < 1/2`, `0 < e < 1` (at `x = m_e/m_μ`, `e ≈ 0.9854`, turning `+211.2 ppb` into `-208.1 ppb`). -/
theorem muonium_hfs_elasticity_attenuation (x e : K)
    (hx0 : 0 < x) (hx1 : 2 * x < 1)
    (he : (1 + x) * e = 1 - 2 * x) :
    0 < e ∧ e < 1 := by
  have h1px : 0 < 1 + x := by linarith
  have he_pos : 0 < e := by
    rcases le_or_gt e 0 with hle | hgt
    · have hnp : (1 + x) * e ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h1px.le hle
      linarith
    · exact hgt
  have he_lt : e < 1 := by
    have hsub : (1 + x) * (1 - e) = 3 * x := by linear_combination -he
    rcases le_or_gt (1 - e) 0 with hle | hgt
    · have hnp : (1 + x) * (1 - e) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h1px.le hle
      linarith
    · linarith
  exact ⟨he_pos, he_lt⟩

/-- **Breit relativistic shift (`+3/2 α²`) vs Kroll–Pollock 1-loop bound QED (`α² (ln 2 - 5/2)`):**
For `0 < ln2 < 1`, Breit is strictly positive, Kroll–Pollock is strictly negative, and their sum
`α² (ln 2 - 1)` is strictly negative. -/
theorem muonium_breit_vs_kroll_pollock_signs (α ln2 b kp : K)
    (hα : 0 < α) (hln : ln2 < 1)
    (hb : 2 * b = 3 * α ^ 2)
    (hkp : 2 * kp = α ^ 2 * (2 * ln2 - 5)) :
    0 < b ∧ kp < 0 ∧ b + kp < 0 := by
  have hα2 : 0 < α ^ 2 := sq_pos_of_pos hα
  have hb_pos : 0 < b := by linarith
  have hkp_neg : kp < 0 := by
    have hprod : α ^ 2 * (2 * ln2 - 5) < 0 := mul_neg_of_pos_of_neg hα2 (by linarith)
    linarith
  have hsum_neg : b + kp < 0 := by
    have hsum : 2 * (b + kp) = 2 * α ^ 2 * (ln2 - 1) := by linear_combination hb + hkp
    have hprod : 2 * α ^ 2 * (ln2 - 1) < 0 := mul_neg_of_pos_of_neg (by linarith) (by linarith)
    linarith
  exact ⟨hb_pos, hkp_neg, hsum_neg⟩

/-- **Exact linear proportionality of Hydrogen 21 cm HFS in the proton magnetic moment `μ_p`:** -/
theorem hydrogen_hfs_linear_in_mu_p (C μ1 μ2 ν1 ν2 : K)
    (hC : 0 < C) (hlt : μ1 < μ2)
    (h1 : ν1 = C * μ1) (h2 : ν2 = C * μ2) :
    ν1 < ν2 := by
  rw [h1, h2]
  exact mul_lt_mul_of_pos_left hlt hC

end HyperfineOrdered

/-! ## §3. Muonic-Hydrogen & Electronic-Hydrogen `2S-2P` Lamb Shift -/

section LambShiftRing

variable {R : Type*} [CommRing R]

/-- **Exact cubic reduced-mass scaling of the finite-proton-size Lamb shift slope `C_FS`:**
Under `12 hc² C_H = α⁴ m_{r,H}³` and `12 hc² C_{μH} = α⁴ m_{r,μH}³`,
`12 hc² (m_{r,H}³ C_{μH} - m_{r,μH}³ C_H) = 0` identically. -/
theorem finite_size_slope_cubic_reduced_mass_ratio (α hc mrH mrmuH CH CmuH : R)
    (hH : 12 * hc ^ 2 * CH = α ^ 4 * mrH ^ 3)
    (hmuH : 12 * hc ^ 2 * CmuH = α ^ 4 * mrmuH ^ 3) :
    12 * hc ^ 2 * (mrH ^ 3 * CmuH) = 12 * hc ^ 2 * (mrmuH ^ 3 * CH) := by
  linear_combination mrH ^ 3 * hmuH - mrmuH ^ 3 * hH

/-- **Exact quadratic difference factorization for finite-proton-size Lamb shifts:**
`E_L(r₁) - E_L(r₂) = C * (r₂ - r₁) * (r₂ + r₁)` when `E_L(r) = E_0 - C r²`. -/
theorem muonic_lamb_finite_size_diff_factorization (E0 C r1 r2 : R) :
    (E0 - C * r1 ^ 2) - (E0 - C * r2 ^ 2) = C * (r2 - r1) * (r2 + r1) := by
  ring

/-- **Exact rational QED Lamb-shift constant identities (cleared integers):**
1. Dirac slope + Pauli moment in `2S_{1/2}`: `11/24 + 3/8 = 5/6` (`11 + 9 = 20`).
2. `2S_{1/2}` self-energy + Uehling VP: `5/6 - 1/5 = 19/30` (`25 - 6 = 19`).
3. Baranger–Bethe–Feynman `O(α⁶)` SE + Uehling VP: `139/32 + 5/48 = 427/96` (`417 + 10 = 427`). -/
theorem hydrogen_1L_and_bbf_rational_identities :
    (11 : R) + 3 * 3 = 4 * 5 ∧
    (5 : R) * 5 - 6 * 1 = 19 ∧
    (139 : R) * 3 + 5 * 2 = 427 := by
  refine ⟨by ring, by ring, by ring⟩

end LambShiftRing

section LambShiftOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Muonic-hydrogen reduced mass strictly exceeds electronic-hydrogen reduced mass (`m_{r,H} < m_{r,μH}`):**
Follows from `(m_e + m_p) (m_μ + m_p) (m_{r,μH} - m_{r,H}) = m_p² (m_μ - m_e) > 0`, implying
the cubic finite-size slope amplification `C_FS(H) < C_FS(μH)` (factor `6.44 × 10⁶`). -/
theorem reduced_mass_ordering_and_slope_amplification (α hc me mmu mp mrH mrmuH CH CmuH : K)
    (hα : 0 < α) (hhc : 0 < hc) (hme : 0 < me) (hmp : 0 < mp) (hlt : me < mmu)
    (hmrH : (me + mp) * mrH = me * mp)
    (hmrmu : (mmu + mp) * mrmuH = mmu * mp)
    (hCH : 12 * hc ^ 2 * CH = α ^ 4 * mrH ^ 3)
    (hCmu : 12 * hc ^ 2 * CmuH = α ^ 4 * mrmuH ^ 3) :
    0 < mrH ∧ mrH < mrmuH ∧ CH < CmuH := by
  have hmmu : 0 < mmu := lt_trans hme hlt
  have h1 : 0 < me + mp := by linarith
  have h2 : 0 < mmu + mp := by linarith
  have hmrH_pos : 0 < mrH := by
    have hprod : 0 < (me + mp) * mrH := by rw [hmrH]; exact mul_pos hme hmp
    rcases le_or_gt mrH 0 with hle | hgt
    · have hnp : (me + mp) * mrH ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h1.le hle
      linarith
    · exact hgt
  have hmr_lt : mrH < mrmuH := by
    have hdiff : (me + mp) * (mmu + mp) * (mrmuH - mrH) = mp ^ 2 * (mmu - me) := by
      linear_combination (me + mp) * hmrmu - (mmu + mp) * hmrH
    have hpos : 0 < (me + mp) * (mmu + mp) * (mrmuH - mrH) := by
      rw [hdiff]; exact mul_pos (sq_pos_of_pos hmp) (sub_pos.mpr hlt)
    have h12 : 0 < (me + mp) * (mmu + mp) := mul_pos h1 h2
    rcases le_or_gt (mrmuH - mrH) 0 with hle | hgt
    · have hnp : (me + mp) * (mmu + mp) * (mrmuH - mrH) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos h12.le hle
      linarith
    · linarith
  have hmrmu_pos : 0 < mrmuH := lt_trans hmrH_pos hmr_lt
  have hcub : mrH ^ 3 < mrmuH ^ 3 := by
    have hfac : mrmuH ^ 3 - mrH ^ 3 = (mrmuH - mrH) * (mrmuH ^ 2 + mrmuH * mrH + mrH ^ 2) := by ring
    have hq : 0 < mrmuH ^ 2 + mrmuH * mrH + mrH ^ 2 := by
      have t1 : 0 < mrmuH ^ 2 := sq_pos_of_pos hmrmu_pos
      have t2 : 0 < mrmuH * mrH := mul_pos hmrmu_pos hmrH_pos
      have t3 : 0 < mrH ^ 2 := sq_pos_of_pos hmrH_pos
      linarith
    have hpos : 0 < mrmuH ^ 3 - mrH ^ 3 := by rw [hfac]; exact mul_pos (sub_pos.mpr hmr_lt) hq
    linarith
  have hC_lt : CH < CmuH := by
    have hden : 0 < 12 * hc ^ 2 := by positivity
    have hdiff : 12 * hc ^ 2 * (CmuH - CH) = α ^ 4 * (mrmuH ^ 3 - mrH ^ 3) := by
      linear_combination hCmu - hCH
    have hpos : 0 < 12 * hc ^ 2 * (CmuH - CH) := by
      rw [hdiff]; exact mul_pos (pow_pos hα 4) (sub_pos.mpr hcub)
    rcases le_or_gt (CmuH - CH) 0 with hle | hgt
    · have hnp : 12 * hc ^ 2 * (CmuH - CH) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · linarith
  exact ⟨hmrH_pos, hmr_lt, hC_lt⟩

/-- **Muonic-hydrogen `2P - 2S` Lamb shift strictly decreases with proton charge radius `r_E^p`:** -/
theorem muonic_hydrogen_lamb_decreases_with_radius (E0 C r1 r2 : K)
    (hC : 0 < C) (hr1 : 0 < r1) (hlt : r1 < r2) :
    E0 - C * r2 ^ 2 < E0 - C * r1 ^ 2 := by
  have hpos : 0 < C * (r2 - r1) * (r2 + r1) :=
    mul_pos (mul_pos hC (sub_pos.mpr hlt)) (by linarith)
  have hid := muonic_lamb_finite_size_diff_factorization E0 C r1 r2
  linarith

/-- **Electronic-hydrogen `2S - 2P` Lamb shift strictly increases with proton charge radius `r_E^p`:** -/
theorem electronic_hydrogen_lamb_increases_with_radius (E0 C r1 r2 : K)
    (hC : 0 < C) (hr1 : 0 < r1) (hlt : r1 < r2) :
    E0 + C * r1 ^ 2 < E0 + C * r2 ^ 2 := by
  have hdiff : (E0 + C * r2 ^ 2) - (E0 + C * r1 ^ 2) = C * (r2 - r1) * (r2 + r1) := by ring
  have hpos : 0 < C * (r2 - r1) * (r2 + r1) :=
    mul_pos (mul_pos hC (sub_pos.mpr hlt)) (by linarith)
  linarith

/-- **Cloudy Bag bracket enclosure of Muonic-Hydrogen `2P - 2S` Lamb shift (order-reversing):**
If `0 < r_lo ≤ r ≤ r_hi`, then `E_L(r_hi) ≤ E_L(r) ≤ E_L(r_lo)`. -/
theorem cloudy_bag_bracket_encloses_muonic_lamb_shift (E0 C rlo r rhi : K)
    (hC : 0 < C) (hlo0 : 0 < rlo) (h1 : rlo ≤ r) (h2 : r ≤ rhi) :
    E0 - C * rhi ^ 2 ≤ E0 - C * r ^ 2 ∧ E0 - C * r ^ 2 ≤ E0 - C * rlo ^ 2 := by
  have hr0 : 0 < r := lt_of_lt_of_le hlo0 h1
  have hd1 : 0 ≤ C * (r - rlo) * (r + rlo) :=
    mul_nonneg (mul_nonneg hC.le (sub_nonneg.mpr h1)) (by linarith)
  have hd2 : 0 ≤ C * (rhi - r) * (rhi + r) :=
    mul_nonneg (mul_nonneg hC.le (sub_nonneg.mpr h2)) (by linarith)
  have hid1 := muonic_lamb_finite_size_diff_factorization E0 C rlo r
  have hid2 := muonic_lamb_finite_size_diff_factorization E0 C r rhi
  exact ⟨by linarith, by linarith⟩

/-- **Cloudy Bag bracket enclosure of Electronic-Hydrogen `2S - 2P` Lamb shift (order-preserving):**
If `0 < r_lo ≤ r ≤ r_hi`, then `E_L^H(r_lo) ≤ E_L^H(r) ≤ E_L^H(r_hi)`. -/
theorem cloudy_bag_bracket_encloses_electronic_lamb_shift (E0 C rlo r rhi : K)
    (hC : 0 < C) (hlo0 : 0 < rlo) (h1 : rlo ≤ r) (h2 : r ≤ rhi) :
    E0 + C * rlo ^ 2 ≤ E0 + C * r ^ 2 ∧ E0 + C * r ^ 2 ≤ E0 + C * rhi ^ 2 := by
  have hr0 : 0 < r := lt_of_lt_of_le hlo0 h1
  have hd1 : 0 ≤ C * (r - rlo) * (r + rlo) :=
    mul_nonneg (mul_nonneg hC.le (sub_nonneg.mpr h1)) (by linarith)
  have hd2 : 0 ≤ C * (rhi - r) * (rhi + r) :=
    mul_nonneg (mul_nonneg hC.le (sub_nonneg.mpr h2)) (by linarith)
  have hid1 : (E0 + C * r ^ 2) - (E0 + C * rlo ^ 2) = C * (r - rlo) * (r + rlo) := by ring
  have hid2 : (E0 + C * rhi ^ 2) - (E0 + C * r ^ 2) = C * (rhi - r) * (rhi + r) := by ring
  exact ⟨by linarith, by linarith⟩

end LambShiftOrdered

/-! ## §4. Unified Wave-7 Conditional Bridge Carrier (`§3b-cond`, NO global instance) -/

section UnifiedWave7Bridge

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Conditional Wave-7 Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles Positronium 2γ/3γ decay widths, Muonium `R1`/`R2` hyperfine splitting,
muonic/electronic hydrogen reduced-mass slope amplification, and Cloudy Bag `r_E^p`
bracket enclosure over an ordered commutative ring `K`. -/
class Wave7BoundStateQEDModel
    (p ħ me mmu mp α hc Γp0 Γo0 Rinf x1 x2 ν1 ν2 mrH mrmuH CH CmuH E0mu E0H rlo r rhi : K) : Prop where
  p_gt_3 : 3 < p
  ħ_pos : 0 < ħ
  me_pos : 0 < me
  me_lt_mmu : me < mmu
  mp_pos : 0 < mp
  α_pos : 0 < α
  hc_pos : 0 < hc
  ops_supp : 4 * (p ^ 2 - 9) * α < 9 * p
  Γp0_eq : 2 * ħ * Γp0 = α ^ 5 * me
  Γo0_eq : 9 * p * ħ * Γo0 = 2 * (p ^ 2 - 9) * α ^ 6 * me
  Rinf_pos : 0 < Rinf
  x2_pos : 0 < x2
  x2_lt_x1 : x2 < x1
  x1_lt_half : 2 * x1 < 1
  ν1_eq : 3 * (1 + x1) ^ 3 * ν1 = 16 * α ^ 2 * Rinf * x1
  ν2_eq : 3 * (1 + x2) ^ 3 * ν2 = 16 * α ^ 2 * Rinf * x2
  mrH_eq : (me + mp) * mrH = me * mp
  mrmuH_eq : (mmu + mp) * mrmuH = mmu * mp
  CH_eq : 12 * hc ^ 2 * CH = α ^ 4 * mrH ^ 3
  CmuH_eq : 12 * hc ^ 2 * CmuH = α ^ 4 * mrmuH ^ 3
  rlo_pos : 0 < rlo
  rlo_le_r : rlo ≤ r
  r_le_rhi : r ≤ rhi

/-- **Unified Wave-7 Consequences (`Wave7BoundStateQEDModel`):**
Every model satisfying `Wave7BoundStateQEDModel` obeys:
1. `0 < Γ_0(o-Ps) < Γ_0(p-Ps)` (3-photon positronium suppression),
2. `0 < ν_2 < ν_1` (Muonium HFS strictly lower at larger `m_μ/m_e`, `R2 < R1`),
3. `0 < C_FS(H) < C_FS(μH)` (cubic reduced-mass amplification in muonic hydrogen),
4. Cloudy Bag `r_E^p` bracket simultaneously encloses both `E_L(μH)` (order-reversing)
   and `E_L(H)` (order-preserving). -/
theorem wave7_bound_state_qed_consequences
    (p ħ me mmu mp α hc Γp0 Γo0 Rinf x1 x2 ν1 ν2 mrH mrmuH CH CmuH E0mu E0H rlo r rhi : K)
    [h : Wave7BoundStateQEDModel
      p ħ me mmu mp α hc Γp0 Γo0 Rinf x1 x2 ν1 ν2 mrH mrmuH CH CmuH E0mu E0H rlo r rhi] :
    (0 < Γo0 ∧ Γo0 < Γp0) ∧
    (0 < ν2 ∧ ν2 < ν1) ∧
    (0 < CH ∧ CH < CmuH) ∧
    (E0mu - CmuH * rhi ^ 2 ≤ E0mu - CmuH * r ^ 2 ∧
      E0mu - CmuH * r ^ 2 ≤ E0mu - CmuH * rlo ^ 2) ∧
    (E0H + CH * rlo ^ 2 ≤ E0H + CH * r ^ 2 ∧
      E0H + CH * r ^ 2 ≤ E0H + CH * rhi ^ 2) := by
  have hPs := positronium_ops_positive_and_suppressed p ħ me α Γp0 Γo0
    h.p_gt_3 h.ħ_pos h.me_pos h.α_pos h.ops_supp h.Γp0_eq h.Γo0_eq
  have hMu := muonium_hfs_strictly_decreasing_in_mass_ratio α Rinf x1 x2 ν1 ν2
    h.α_pos h.Rinf_pos h.x2_pos h.x2_lt_x1 h.x1_lt_half h.ν1_eq h.ν2_eq
  have hRed := reduced_mass_ordering_and_slope_amplification α hc me mmu mp mrH mrmuH CH CmuH
    h.α_pos h.hc_pos h.me_pos h.mp_pos h.me_lt_mmu h.mrH_eq h.mrmuH_eq h.CH_eq h.CmuH_eq
  have hCH_pos : 0 < CH := by
    have hden : 0 < 12 * hc ^ 2 := by have := h.hc_pos; positivity
    have hprod : 0 < 12 * hc ^ 2 * CH := by
      rw [h.CH_eq]; exact mul_pos (pow_pos h.α_pos 4) (pow_pos hRed.1 3)
    rcases le_or_gt CH 0 with hle | hgt
    · have hnp : 12 * hc ^ 2 * CH ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  have hCmu_pos : 0 < CmuH := lt_trans hCH_pos hRed.2.2
  have hBmu := cloudy_bag_bracket_encloses_muonic_lamb_shift E0mu CmuH rlo r rhi
    hCmu_pos h.rlo_pos h.rlo_le_r h.r_le_rhi
  have hBH := cloudy_bag_bracket_encloses_electronic_lamb_shift E0H CH rlo r rhi
    hCH_pos h.rlo_pos h.rlo_le_r h.r_le_rhi
  exact ⟨hPs, hMu, ⟨hCH_pos, hRed.2.2⟩, hBmu, hBH⟩

end UnifiedWave7Bridge

end QOU.StandardModel.BoundStateQEDPositroniumLambBridge
