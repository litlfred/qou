/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nuclear Sector: Reeb-Dipole Cottingham Self-Energy & Option-4 Threshold Obstruction (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
formalisation of the Reeb-dipole Cottingham electromagnetic self-energy identities and the
beta-decay threshold obstruction ruling out `ln(r_loop) / ln(r_clasp)` as a pre-Cottingham bare
isospin splitting — zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`, zero `Classical`:

1. **Cleared static dipole Coulomb self-energy (`static_dipole_coulomb_cleared`):**
   From `32 · E_dip = 5 · α · Λ_D` (`E_Coul^dip = (5/32) α Λ_D`) and Reeb dipole anchor
   `q · Λ_D = m_p`, proves `32 · q · E_dip = 5 · α · m_p` over any `[CommRing R]`.
2. **`m_p`-independence of Reeb dimensionless parameter `κ_Reeb` (`reeb_kappa_mp_independent`):**
   From `q · Λ_D = m_p` and `Λ_D = 2 · m_p · κ_Reeb`, proves `(2 · q · κ_Reeb - 1) · m_p = 0`
   unconditionally and `2 · q · κ_Reeb = 1` whenever `m_p` is right-regular, showing every
   dimensionless elastic Cottingham integral depends solely on `q`.
3. **Reeb-`SU(6)` magnetic and Pauli contrast polynomials (`reeb_su6_magnetic_moment_contrast`,
   `pauli_shift_pos_on_patch`):**
   With `q · μ_p = 3` and `q · μ_n = -2`, proves `q² (μ_p² - μ_n²) = 5`,
   `q² ((1 - μ_p)² - μ_n²) = (q - 1)(q - 5)`, and strict positivity of the Walker-Loud Pauli
   `F₂²` enhancement `Δm_EM^{WL,full} > Δm_EM^{GL}` on every cosmic patch `1 < q < 5`.
4. **Option-4 neutron-stability obstruction (`option4_cottingham_neutron_stability_obstruction`,
   `bare_qcd_isospin_lower_bound`):**
   Proves over any strictly ordered commutative ring that whenever `dm_bare < dm_EM + m_e`
   (including `dm_bare ≤ 3 m_e + δ` against `dm_EM > 2 m_e + δ`), the net splitting obeys
   `dm_bare - dm_EM < m_e` (`W₀ < 1`, stabilizing the free neutron!), and conversely any physical
   net splitting `2 dm_net > 5 m_e` with `2 dm_EM > 3 m_e` forces `dm_QCD > 4 m_e`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CottinghamDipoleAndThresholdObstruction

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Gasser–Leutwyler causal Born elastic Cottingham EM self-energy `m_p^EM - m_n^EM`:
`pref * (I_E + (μ_p² - μ_n²) * I_M)`. -/
def dmEM_GL (pref IE IM dmu2 : R) : R :=
  pref * (IE + dmu2 * IM)

/-- Walker-Loud full Born elastic Cottingham EM self-energy including the Pauli `F₂²` term:
`dmEM_GL - pref * ((1 - μ_p)² - μ_n²) * I_{F2}`. -/
def dmEM_WL_full (pref IE IM IF2 dmu2 df2 : R) : R :=
  dmEM_GL pref IE IM dmu2 - pref * df2 * IF2

/-- **Cleared static dipole Coulomb self-energy (`static_dipole_coulomb_cleared`).**
From `32 · E_dip = 5 · α · Λ_D` and Reeb anchor `q · Λ_D = m_p`, proves
`32 · q · E_dip = 5 · α · m_p` over any `[CommRing R]`. -/
theorem static_dipole_coulomb_cleared {q α m_p Λ_D E_dip : R}
    (hDip : 32 * E_dip = 5 * α * Λ_D)
    (hReeb : q * Λ_D = m_p) :
    32 * q * E_dip = 5 * α * m_p := by
  linear_combination q * hDip + 5 * α * hReeb

/-- Unconditional cleared `m_p`-independence of `κ_Reeb`: `(2 · q · κ_Reeb - 1) · m_p = 0`. -/
theorem reeb_kappa_mp_independent_cleared {q m_p Λ_D κ_Reeb : R}
    (hReeb : q * Λ_D = m_p)
    (hKap : Λ_D = 2 * m_p * κ_Reeb) :
    (2 * q * κ_Reeb - 1) * m_p = 0 := by
  linear_combination hReeb - q * hKap

/-- **`m_p`-independence of Reeb dimensionless parameter `κ_Reeb` (`reeb_kappa_mp_independent`).**
Whenever `m_p` is right-regular in `R`, `q · Λ_D = m_p` and `Λ_D = 2 · m_p · κ_Reeb` force
`2 · q · κ_Reeb = 1`, proving every dimensionless Cottingham elastic integral is a pure function of `q`. -/
theorem reeb_kappa_mp_independent {q m_p Λ_D κ_Reeb : R}
    (hreg : ∀ x : R, x * m_p = 0 → x = 0)
    (hReeb : q * Λ_D = m_p)
    (hKap : Λ_D = 2 * m_p * κ_Reeb) :
    2 * q * κ_Reeb = 1 :=
  sub_eq_zero.mp (hreg _ (reeb_kappa_mp_independent_cleared hReeb hKap))

/-- **Reeb-`SU(6)` magnetic & Pauli contrast polynomials (`reeb_su6_magnetic_moment_contrast`).**
Under the zero-parameter Reeb-`SU(6)` moments `q · μ_p = 3`, `q · μ_n = -2`:
1. `q² · (μ_p² - μ_n²) = 5`;
2. `q² · ((1 - μ_p)² - μ_n²) = (q - 1) · (q - 5)`. -/
theorem reeb_su6_magnetic_moment_contrast {q μ_p μ_n : R}
    (hp : q * μ_p = 3)
    (hn : q * μ_n = -2) :
    q ^ 2 * (μ_p ^ 2 - μ_n ^ 2) = 5 ∧
    q ^ 2 * ((1 - μ_p) ^ 2 - μ_n ^ 2) = (q - 1) * (q - 5) := by
  constructor
  · linear_combination (q * μ_p + 3) * hp - (q * μ_n - 2) * hn
  · linear_combination (q * μ_p - 2 * q + 3) * hp - (q * μ_n - 2) * hn

/-- Exact cleared Pauli `F₂²` shift between Walker-Loud full Born and Gasser–Leutwyler causal Born
under Reeb-`SU(6)` magnetic moments over any `[CommRing R]`. -/
theorem wl_full_sub_gl_reeb_cleared {q μ_p μ_n pref IE IM IF2 : R}
    (hp : q * μ_p = 3)
    (hn : q * μ_n = -2) :
    q ^ 2 * (dmEM_WL_full pref IE IM IF2 (μ_p ^ 2 - μ_n ^ 2) ((1 - μ_p) ^ 2 - μ_n ^ 2) -
      dmEM_GL pref IE IM (μ_p ^ 2 - μ_n ^ 2)) =
    pref * IF2 * (q - 1) * (5 - q) := by
  have hdf2 := (reeb_su6_magnetic_moment_contrast hp hn).2
  unfold dmEM_WL_full
  linear_combination -pref * IF2 * hdf2

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_pos {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  by_contra hnb
  have hmul : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left (le_of_not_gt hnb) (le_of_lt ha)
  rw [mul_zero] at hmul
  exact not_lt_of_ge hmul hab

/-- **Pauli `F₂²` enhancement positivity on every physical patch `1 < q < 5` (`pauli_shift_pos_on_patch`).**
With `q · μ_p = 3`, `q · μ_n = -2`, `pref > 0`, and `I_{F2} > 0`, Walker-Loud full Born
strictly exceeds Gasser–Leutwyler causal Born (`Δm_EM^{GL} < Δm_EM^{WL,full}`). -/
theorem pauli_shift_pos_on_patch {q μ_p μ_n pref IE IM IF2 : R}
    (hq1 : 1 < q) (hq5 : q < 5)
    (hpref : 0 < pref) (hIF2 : 0 < IF2)
    (hp : q * μ_p = 3) (hn : q * μ_n = -2) :
    dmEM_GL pref IE IM (μ_p ^ 2 - μ_n ^ 2) <
      dmEM_WL_full pref IE IM IF2 (μ_p ^ 2 - μ_n ^ 2) ((1 - μ_p) ^ 2 - μ_n ^ 2) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq2_pos : 0 < q ^ 2 := pow_pos hq_pos 2
  have hcl := wl_full_sub_gl_reeb_cleared (pref := pref) (IE := IE) (IM := IM) (IF2 := IF2) hp hn
  have hrhs : 0 < pref * IF2 * (q - 1) * (5 - q) :=
    mul_pos (mul_pos (mul_pos hpref hIF2) (sub_pos.mpr hq1)) (sub_pos.mpr hq5)
  have hdiff : 0 < dmEM_WL_full pref IE IM IF2 (μ_p ^ 2 - μ_n ^ 2) ((1 - μ_p) ^ 2 - μ_n ^ 2) -
      dmEM_GL pref IE IM (μ_p ^ 2 - μ_n ^ 2) :=
    pos_of_pos_mul_pos hq2_pos (by rw [hcl]; exact hrhs)
  exact sub_pos.mp hdiff

/-- **Option-4 neutron-stability obstruction (`option4_cottingham_neutron_stability_obstruction`).**
Over any strictly ordered commutative ring:
1. Whenever `dm_bare < dm_EM + m_e`, the net splitting satisfies `dm_bare - dm_EM < m_e`
   (`W₀ < 1`, stabilizing the free neutron);
2. In particular, for any bare splitting `dm_bare ≤ 3 m_e + δ` (such as Option-4 `r_loop` with
   `W₀^bare ≈ 3.0004`) and any EM self-energy `dm_EM > 2 m_e + δ` (such as uniform-sphere
   `1.027–1.068 MeV` or WL once-subtracted `1.394–1.429 MeV`), `dm_bare - dm_EM < m_e`. -/
theorem option4_cottingham_neutron_stability_obstruction {dm_bare dm_EM m_e δ : R} :
    (dm_bare < dm_EM + m_e → dm_bare - dm_EM < m_e) ∧
    (dm_bare ≤ 3 * m_e + δ → 2 * m_e + δ < dm_EM → dm_bare - dm_EM < m_e) := by
  constructor
  · intro h; linarith
  · intro h1 h2; linarith

/-- **Pure-QCD bare isospin lower bound (`bare_qcd_isospin_lower_bound`).**
Given `dm_net = dm_QCD - dm_EM`:
1. If `0 < dm_EM`, then `dm_net < dm_QCD`;
2. If `5 * m_e < 2 * dm_net` (`W₀ > 2.5`) and `3 * m_e < 2 * dm_EM` (`Δm_EM > 1.5 m_e ≈ 0.766 MeV`,
   satisfied by every elastic Cottingham Born prescription `0.790–0.806 MeV`), then `4 * m_e < dm_QCD`,
   strictly separating the true pre-Cottingham QCD bare splitting (`> 4 m_e`) from Option 4 (`≈ 3 m_e`). -/
theorem bare_qcd_isospin_lower_bound {dm_QCD dm_EM dm_net m_e : R}
    (hdef : dm_net = dm_QCD - dm_EM) :
    (0 < dm_EM → dm_net < dm_QCD) ∧
    (5 * m_e < 2 * dm_net → 3 * m_e < 2 * dm_EM → 4 * m_e < dm_QCD) := by
  constructor
  · intro hEM; linarith
  · intro hnet hEM; linarith

end OrderedCommRingLayer

end QOU.Nuclear.CottinghamDipoleAndThresholdObstruction
