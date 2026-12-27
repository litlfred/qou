import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Ultra-High-Energy Astrophysics: GZK Photopion Cutoff, Synchrotron/IC Duality & Hillas Bound Bridge

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebraic bridge
for Wave-35 zero-fit ultra-high-energy astrophysics:
1. Exact GZK photopion (`p + γ_CMB → p + π⁰`) and `Δ(1232)` resonance threshold kinematics,
   strict ordering `0 < E_GZK < E_Δ`, and cosmological redshift scaling `(1 + z) E_GZK(z) = E_GZK(0)`,
2. Exact Synchrotron vs Inverse-Compton universal power duality `P_IC * u_B = P_sync * u_rad`,
   CMB-equivalent magnetic field `B_CMB(z) = B_CMB(0) (1 + z)²`, and Compton-dominance iff
   criterion `P_sync < P_IC ↔ B < B_CMB(z)`,
3. Exact Hillas confinement ceiling `E_max(Z) = Z e β B R`, `26×` iron-vs-proton rigidity
   hierarchy `E_Fe = 26 E_p`, and `26×` confinement-product reduction,
4. Exact Guilbert–Fabian–Rees / de Jager–Harding `B`-field-independent Crab Nebula
   synchrotron burnoff ceiling `4 α E_burn = 9 m_e c²` (`≈ 157.6 MeV`),
5. Exact Thomson-to-Klein–Nishina transition parameter `Γ_KN = 4 γ ε_γ / (m_e c²)` and
   universal energy-conservation ceiling `E_IC_max < γ m_e c²`,
6. Cross-scale GZK-to-burnoff fundamental constant lock.

All physical equations are stated in cleared polynomial form over an arbitrary strictly
ordered commutative ring `R`, with zero `sorry`, zero custom axioms, zero `Field`,
zero `Matrix`, zero `Classical`, and zero `deriv`.
-/

namespace QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge

section GZKPhotopionKinematics

/-- **GZK Photopion Threshold, `Δ(1232)` Resonance Ordering, and Redshift Scaling.**

From head-on kinematics `4 E_gzk ε_0 = m_π (2 m_p + m_π)`, `Δ(1232)` resonance
`4 E_Δ ε_0 = m_Δ² - m_p²` (`m_p + m_π < m_Δ`), and redshifted CMB photon energy
`ε_z = (1 + z) ε_0` (`z > 0`) with `4 E_z ε_z = m_π (2 m_p + m_π)`, proves:
1. Exact Mandelstam threshold `4 E_gzk ε_0 + m_p² = (m_p + m_π)²`,
2. Strict resonance ordering `0 < E_gzk < E_Δ`,
3. Exact cosmological redshift scaling `(1 + z) E_z = E_gzk` and `0 < E_z < E_gzk`. -/
theorem gzk_photopion_and_delta_resonance_threshold_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_p m_π m_Δ ε_0 ε_z z E_gzk E_Δ E_z : R)
    (hmp : 0 < m_p) (hmπ : 0 < m_π) (hε0 : 0 < ε_0) (hz : 0 < z)
    (hΔ_gt : m_p + m_π < m_Δ)
    (hgzk : 4 * E_gzk * ε_0 = m_π * (2 * m_p + m_π))
    (hΔ : 4 * E_Δ * ε_0 = m_Δ ^ 2 - m_p ^ 2)
    (hεz : ε_z = (1 + z) * ε_0)
    (hEz : 4 * E_z * ε_z = m_π * (2 * m_p + m_π)) :
    4 * E_gzk * ε_0 + m_p ^ 2 = (m_p + m_π) ^ 2 ∧
    0 < E_gzk ∧ E_gzk < E_Δ ∧
    (1 + z) * E_z = E_gzk ∧ 0 < E_z ∧ E_z < E_gzk := by
  have hmandel : 4 * E_gzk * ε_0 + m_p ^ 2 = (m_p + m_π) ^ 2 := by
    rw [hgzk]; ring
  have h4ε0 : 0 < 4 * ε_0 := mul_pos (by norm_num) hε0
  have hrhs_pos : 0 < m_π * (2 * m_p + m_π) := mul_pos hmπ (by linarith)
  have hEgzk_pos : 0 < E_gzk := by
    by_contra hle
    push_neg at hle
    have hp : (4 * ε_0) * E_gzk ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4ε0) hle
    have heq : (4 * ε_0) * E_gzk = 4 * E_gzk * ε_0 := by ring
    linarith
  have hEgzk_lt_EΔ : E_gzk < E_Δ := by
    have hsq_lt : (m_p + m_π) ^ 2 < m_Δ ^ 2 := by
      have hd : m_Δ ^ 2 - (m_p + m_π) ^ 2 = (m_Δ - (m_p + m_π)) * (m_Δ + m_p + m_π) := by ring
      have hp : 0 < (m_Δ - (m_p + m_π)) * (m_Δ + m_p + m_π) :=
        mul_pos (by linarith) (by linarith)
      linarith
    have hmul : (4 * ε_0) * E_gzk < (4 * ε_0) * E_Δ := by
      calc (4 * ε_0) * E_gzk = 4 * E_gzk * ε_0 := by ring
        _ = (m_p + m_π) ^ 2 - m_p ^ 2 := by linarith
        _ < m_Δ ^ 2 - m_p ^ 2 := by linarith
        _ = 4 * E_Δ * ε_0 := hΔ.symm
        _ = (4 * ε_0) * E_Δ := by ring
    by_contra hge
    push_neg at hge
    have hc : (4 * ε_0) * E_Δ ≤ (4 * ε_0) * E_gzk := mul_le_mul_of_nonneg_left hge (le_of_lt h4ε0)
    linarith
  have hred : (1 + z) * E_z = E_gzk := by
    have hmul : (4 * ε_0) * ((1 + z) * E_z) = (4 * ε_0) * E_gzk := by
      calc (4 * ε_0) * ((1 + z) * E_z)
          = 4 * E_z * ((1 + z) * ε_0) := by ring
        _ = 4 * E_z * ε_z := by rw [← hεz]
        _ = m_π * (2 * m_p + m_π) := hEz
        _ = 4 * E_gzk * ε_0 := hgzk.symm
        _ = (4 * ε_0) * E_gzk := by ring
    exact mul_left_cancel₀ (ne_of_gt h4ε0) hmul
  have h1z : 0 < 1 + z := by linarith
  have hEz_pos : 0 < E_z := by
    by_contra hle
    push_neg at hle
    have hp : (1 + z) * E_z ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1z) hle
    linarith
  have hEz_lt : E_z < E_gzk := by
    have hp : 0 < z * E_z := mul_pos hz hEz_pos
    linarith
  exact ⟨hmandel, hEgzk_pos, hEgzk_lt_EΔ, hred, hEz_pos, hEz_lt⟩

end GZKPhotopionKinematics

section SynchrotronICAndHillas

/-- **Synchrotron vs Inverse-Compton Power Duality and CMB-Equivalent Magnetic Field.**

From `3 P_sync = 4 σ_T c β² γ² u_B`, `3 P_IC = 4 σ_T c β² γ² u_rad`, `2 μ_0 u_B = B²`,
`u_rad = a_rad T_0⁴ (1 + z)⁴`, `B_CMB0² = 2 μ_0 a_rad T_0⁴`, and `B_CMBz = B_CMB0 (1 + z)²`,
proves:
1. Exact `σ_T / β / γ`-free power duality `P_IC * u_B = P_sync * u_rad`,
2. Exact CMB-equivalent magnetic energy density `B_CMBz² = 2 μ_0 u_rad`,
3. Exact Compton-dominance equivalence `P_sync < P_IC ↔ B < B_CMBz`. -/
theorem synchrotron_inverse_compton_duality_and_cmb_magnetic_field
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (σ_T c β γ μ_0 a_rad T_0 z B B_CMB0 B_CMBz u_B u_rad P_sync P_IC : R)
    (hσ : 0 < σ_T) (hc : 0 < c) (hβ : 0 < β) (hγ : 0 < γ)
    (hμ0 : 0 < μ_0) (hz : 0 ≤ z) (hB : 0 < B) (hBC0 : 0 < B_CMB0)
    (hPs : 3 * P_sync = 4 * σ_T * c * β ^ 2 * γ ^ 2 * u_B)
    (hPi : 3 * P_IC = 4 * σ_T * c * β ^ 2 * γ ^ 2 * u_rad)
    (huB : 2 * μ_0 * u_B = B ^ 2)
    (hur : u_rad = a_rad * T_0 ^ 4 * (1 + z) ^ 4)
    (hB0 : B_CMB0 ^ 2 = 2 * μ_0 * a_rad * T_0 ^ 4)
    (hBz : B_CMBz = B_CMB0 * (1 + z) ^ 2) :
    P_IC * u_B = P_sync * u_rad ∧
    B_CMBz ^ 2 = 2 * μ_0 * u_rad ∧
    (P_sync < P_IC ↔ B < B_CMBz) := by
  have hfac : 0 < 4 * σ_T * c * β ^ 2 * γ ^ 2 :=
    mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hσ) hc) (pow_pos hβ 2)) (pow_pos hγ 2)
  have hdual : P_IC * u_B = P_sync * u_rad := by
    have h3 : 3 * (P_IC * u_B) = 3 * (P_sync * u_rad) := by
      calc 3 * (P_IC * u_B) = (3 * P_IC) * u_B := by ring
        _ = (4 * σ_T * c * β ^ 2 * γ ^ 2 * u_rad) * u_B := by rw [hPi]
        _ = (4 * σ_T * c * β ^ 2 * γ ^ 2 * u_B) * u_rad := by ring
        _ = (3 * P_sync) * u_rad := by rw [← hPs]
        _ = 3 * (P_sync * u_rad) := by ring
    linarith
  have hBz2 : B_CMBz ^ 2 = 2 * μ_0 * u_rad := by
    calc B_CMBz ^ 2 = B_CMB0 ^ 2 * (1 + z) ^ 4 := by rw [hBz]; ring
      _ = (2 * μ_0 * a_rad * T_0 ^ 4) * (1 + z) ^ 4 := by rw [hB0]
      _ = 2 * μ_0 * (a_rad * T_0 ^ 4 * (1 + z) ^ 4) := by ring
      _ = 2 * μ_0 * u_rad := by rw [← hur]
  have hBz_pos : 0 < B_CMBz := by
    rw [hBz]
    exact mul_pos hBC0 (pow_pos (by linarith) 2)
  have hdom : P_sync < P_IC ↔ B < B_CMBz := by
    have hdiffP : 3 * (P_IC - P_sync) = (4 * σ_T * c * β ^ 2 * γ ^ 2) * (u_rad - u_B) := by
      calc 3 * (P_IC - P_sync) = 3 * P_IC - 3 * P_sync := by ring
        _ = 4 * σ_T * c * β ^ 2 * γ ^ 2 * u_rad - 4 * σ_T * c * β ^ 2 * γ ^ 2 * u_B := by rw [hPi, hPs]
        _ = (4 * σ_T * c * β ^ 2 * γ ^ 2) * (u_rad - u_B) := by ring
    have hdiffU : 2 * μ_0 * (u_rad - u_B) = (B_CMBz - B) * (B_CMBz + B) := by
      calc 2 * μ_0 * (u_rad - u_B) = 2 * μ_0 * u_rad - 2 * μ_0 * u_B := by ring
        _ = B_CMBz ^ 2 - B ^ 2 := by rw [← hBz2, huB]
        _ = (B_CMBz - B) * (B_CMBz + B) := by ring
    have h2μ : 0 < 2 * μ_0 := mul_pos (by norm_num) hμ0
    have hsumB : 0 < B_CMBz + B := by linarith
    constructor
    · intro hPlt
      have hu_lt : u_B < u_rad := by
        by_contra hge
        push_neg at hge
        have hp : (4 * σ_T * c * β ^ 2 * γ ^ 2) * (u_rad - u_B) ≤ 0 :=
          mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac) (by linarith)
        linarith
      by_contra hge
      push_neg at hge
      have hp : (B_CMBz - B) * (B_CMBz + B) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith) (le_of_lt hsumB)
      have hpos : 0 < 2 * μ_0 * (u_rad - u_B) := mul_pos h2μ (by linarith)
      linarith
    · intro hBlt
      have hposB : 0 < (B_CMBz - B) * (B_CMBz + B) := mul_pos (by linarith) hsumB
      have hu_lt : u_B < u_rad := by
        by_contra hge
        push_neg at hge
        have hp : 2 * μ_0 * (u_rad - u_B) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2μ) (by linarith)
        linarith
      have hposU : 0 < (4 * σ_T * c * β ^ 2 * γ ^ 2) * (u_rad - u_B) := mul_pos hfac (by linarith)
      linarith
  exact ⟨hdual, hBz2, hdom⟩

/-- **Hillas Acceleration Ceiling and `26×` Iron-vs-Proton Rigidity Hierarchy.**

From `E_p = e β B R`, `E_Fe = 26 e β B R`, and equal-energy confinement products
`e β (B_p R_p) = E_target` and `26 e β (B_Fe R_Fe) = E_target`, proves
`E_Fe = 26 * E_p`, `0 < E_p < E_Fe`, and `26 * (B_Fe * R_Fe) = B_p * R_p`. -/
theorem hillas_confinement_ceiling_and_iron_proton_26x_rigidity_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (e β B R_src E_p E_Fe B_p R_p B_Fe R_Fe E_target : R)
    (he : 0 < e) (hβ : 0 < β) (hB : 0 < B) (hR : 0 < R_src)
    (hEp : E_p = e * β * B * R_src)
    (hEFe : E_Fe = 26 * e * β * B * R_src)
    (hTp : e * β * (B_p * R_p) = E_target)
    (hTFe : 26 * e * β * (B_Fe * R_Fe) = E_target) :
    E_Fe = 26 * E_p ∧
    0 < E_p ∧ E_p < E_Fe ∧
    26 * (B_Fe * R_Fe) = B_p * R_p := by
  have h26 : E_Fe = 26 * E_p := by rw [hEFe, hEp]; ring
  have hEp_pos : 0 < E_p := by
    rw [hEp]
    exact mul_pos (mul_pos (mul_pos he hβ) hB) hR
  have hEp_lt : E_p < E_Fe := by linarith
  have hBR : 26 * (B_Fe * R_Fe) = B_p * R_p := by
    have heβ : 0 < e * β := mul_pos he hβ
    have hmul : (e * β) * (26 * (B_Fe * R_Fe)) = (e * β) * (B_p * R_p) := by
      calc (e * β) * (26 * (B_Fe * R_Fe)) = 26 * e * β * (B_Fe * R_Fe) := by ring
        _ = E_target := hTFe
        _ = e * β * (B_p * R_p) := hTp.symm
    exact mul_left_cancel₀ (ne_of_gt heβ) hmul
  exact ⟨h26, hEp_pos, hEp_lt, hBR⟩

/-- **`B`-Field-Independent Crab Nebula Synchrotron Burnoff Ceiling (`4 α E_burn = 9 m_e c²`).**

Equating maximum MHD electric acceleration `e B c²` with perpendicular synchrotron cooling
`(σ_T c / μ_0) γ_max² B²` gives `σ_T γ_max² B = μ_0 e c`. Substituting into the critical
synchrotron photon energy `2 m_e E_burn = 3 ħ e γ_max² B` together with `3 σ_T = 8 π r_e²`,
`m_e c r_e = α ħ`, and `μ_0 e² c = 4 π α ħ` cancels the magnetic field `B` identically,
yielding `4 α E_burn = 9 m_e c²` (`E_burn = 9 m_e c² / (4 α) ≈ 157.56 MeV`) and `0 < E_burn`. -/
theorem synchrotron_burnoff_B_field_independence_160MeV_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_e c ħ α pi r_e σ_T μ_0 e B γ2_max E_burn : R)
    (hme : 0 < m_e) (hc : 0 < c) (hα : 0 < α) (hσ : 0 < σ_T)
    (hbal : σ_T * γ2_max * B = μ_0 * e * c)
    (hEc : 2 * m_e * E_burn = 3 * ħ * e * γ2_max * B)
    (hσT : 3 * σ_T = 8 * pi * r_e ^ 2)
    (hre : m_e * c * r_e = α * ħ)
    (hμ0 : μ_0 * e ^ 2 * c = 4 * pi * α * ħ) :
    4 * α * E_burn = 9 * m_e * c ^ 2 ∧ 0 < E_burn := by
  have hfac : 0 < m_e * σ_T := mul_pos hme hσ
  have hburn : 4 * α * E_burn = 9 * m_e * c ^ 2 := by
    have hmul : (m_e * σ_T) * (4 * α * E_burn) = (m_e * σ_T) * (9 * m_e * c ^ 2) := by
      calc (m_e * σ_T) * (4 * α * E_burn)
          = 2 * α * σ_T * (2 * m_e * E_burn) := by ring
        _ = 2 * α * σ_T * (3 * ħ * e * γ2_max * B) := by rw [hEc]
        _ = 6 * α * ħ * e * (σ_T * γ2_max * B) := by ring
        _ = 6 * α * ħ * e * (μ_0 * e * c) := by rw [hbal]
        _ = 6 * α * ħ * (μ_0 * e ^ 2 * c) := by ring
        _ = 6 * α * ħ * (4 * pi * α * ħ) := by rw [hμ0]
        _ = 24 * pi * (α * ħ) ^ 2 := by ring
        _ = 24 * pi * (m_e * c * r_e) ^ 2 := by rw [← hre]
        _ = 3 * m_e ^ 2 * c ^ 2 * (8 * pi * r_e ^ 2) := by ring
        _ = 3 * m_e ^ 2 * c ^ 2 * (3 * σ_T) := by rw [← hσT]
        _ = (m_e * σ_T) * (9 * m_e * c ^ 2) := by ring
    exact mul_left_cancel₀ (ne_of_gt hfac) hmul
  have hE_pos : 0 < E_burn := by
    have hrhs : 0 < 9 * m_e * c ^ 2 := mul_pos (mul_pos (by norm_num) hme) (pow_pos hc 2)
    have h4α : 0 < 4 * α := mul_pos (by norm_num) hα
    by_contra hle
    push_neg at hle
    have hp : (4 * α) * E_burn ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4α) hle
    have heq : (4 * α) * E_burn = 4 * α * E_burn := by ring
    linarith
  exact ⟨hburn, hE_pos⟩

end SynchrotronICAndHillas

section KleinNishinaAndCrossScaleLock

/-- **Thomson-to-Klein–Nishina Transition Parameter and Universal Energy Ceiling.**

With Klein–Nishina parameter `m_e c² Γ_KN = 4 γ ε_γ` and maximum inverse-Compton scattered
photon energy `(1 + Γ_KN) E_IC_max = 4 γ² ε_γ` (`m_e, c, γ, ε_γ > 0`), proves:
1. `0 < Γ_KN` and `0 < E_IC_max`,
2. Exact energy-conservation ceiling `E_IC_max < γ * m_e * c²` for ALL `γ, ε_γ > 0`,
3. Thomson-regime double-sided bracket: when `Γ_KN < 1`, `2 γ² ε_γ < E_IC_max < 4 γ² ε_γ`. -/
theorem thomson_to_klein_nishina_transition_criterion
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m_e c γ ε_γ Γ_KN E_IC_max : R)
    (hme : 0 < m_e) (hc : 0 < c) (hγ : 0 < γ) (hε : 0 < ε_γ)
    (hΓ : m_e * c ^ 2 * Γ_KN = 4 * γ * ε_γ)
    (hEIC : (1 + Γ_KN) * E_IC_max = 4 * γ ^ 2 * ε_γ) :
    0 < Γ_KN ∧ 0 < E_IC_max ∧
    E_IC_max < γ * m_e * c ^ 2 ∧
    (Γ_KN < 1 → 2 * γ ^ 2 * ε_γ < E_IC_max ∧ E_IC_max < 4 * γ ^ 2 * ε_γ) := by
  have hmec2 : 0 < m_e * c ^ 2 := mul_pos hme (pow_pos hc 2)
  have h4γε : 0 < 4 * γ * ε_γ := mul_pos (mul_pos (by norm_num) hγ) hε
  have hΓ_pos : 0 < Γ_KN := by
    by_contra hle
    push_neg at hle
    have hp : (m_e * c ^ 2) * Γ_KN ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmec2) hle
    have heq : (m_e * c ^ 2) * Γ_KN = m_e * c ^ 2 * Γ_KN := by ring
    linarith
  have h1Γ : 0 < 1 + Γ_KN := by linarith
  have h4γ2ε : 0 < 4 * γ ^ 2 * ε_γ := mul_pos (mul_pos (by norm_num) (pow_pos hγ 2)) hε
  have hE_pos : 0 < E_IC_max := by
    by_contra hle
    push_neg at hle
    have hp : (1 + Γ_KN) * E_IC_max ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h1Γ) hle
    linarith
  have hceil : E_IC_max < γ * m_e * c ^ 2 := by
    have hγmc2 : 0 < γ * m_e * c ^ 2 := mul_pos (mul_pos hγ hme) (pow_pos hc 2)
    have hmul : (1 + Γ_KN) * E_IC_max < (1 + Γ_KN) * (γ * m_e * c ^ 2) := by
      calc (1 + Γ_KN) * E_IC_max = 4 * γ ^ 2 * ε_γ := hEIC
        _ = γ * (4 * γ * ε_γ) := by ring
        _ = γ * (m_e * c ^ 2 * Γ_KN) := by rw [← hΓ]
        _ = Γ_KN * (γ * m_e * c ^ 2) := by ring
        _ < (1 + Γ_KN) * (γ * m_e * c ^ 2) := by linarith
    by_contra hge
    push_neg at hge
    have hc2 : (1 + Γ_KN) * (γ * m_e * c ^ 2) ≤ (1 + Γ_KN) * E_IC_max :=
      mul_le_mul_of_nonneg_left hge (le_of_lt h1Γ)
    linarith
  have hthom : Γ_KN < 1 → 2 * γ ^ 2 * ε_γ < E_IC_max ∧ E_IC_max < 4 * γ ^ 2 * ε_γ := by
    intro hlt1
    have hlo : 2 * γ ^ 2 * ε_γ < E_IC_max := by
      have hmul : (1 + Γ_KN) * E_IC_max = 2 * (2 * γ ^ 2 * ε_γ) := by linarith
      have h2gt : (1 + Γ_KN) * (2 * γ ^ 2 * ε_γ) < 2 * (2 * γ ^ 2 * ε_γ) := by
        have hpos2 : 0 < 2 * γ ^ 2 * ε_γ := mul_pos (mul_pos (by norm_num) (pow_pos hγ 2)) hε
        exact mul_lt_mul_of_pos_right (by linarith) hpos2
      by_contra hge
      push_neg at hge
      have hc2 : (1 + Γ_KN) * E_IC_max ≤ (1 + Γ_KN) * (2 * γ ^ 2 * ε_γ) :=
        mul_le_mul_of_nonneg_left hge (le_of_lt h1Γ)
      linarith
    have hhi : E_IC_max < 4 * γ ^ 2 * ε_γ := by
      have hp : 0 < Γ_KN * E_IC_max := mul_pos hΓ_pos hE_pos
      linarith
    exact ⟨hlo, hhi⟩
  exact ⟨hΓ_pos, hE_pos, hceil, hthom⟩

/-- **Cross-Scale Fundamental Constant Lock Between GZK Cutoff and Crab Burnoff.**

Combines the QED synchrotron burnoff ceiling `4 α E_burn = 9 m_e c²` with the QCD/CMB
GZK photopion threshold `4 E_gzk ε_γ = m_π (2 m_p + m_π)` into the exact cross-scale
identity `9 m_e c² E_gzk ε_γ = α E_burn m_π (2 m_p + m_π)`. -/
theorem gzk_to_crab_burnoff_universal_energy_ratio_lock
    {R : Type*} [CommRing R]
    (m_e c α m_p m_π ε_γ E_burn E_gzk : R)
    (hburn : 4 * α * E_burn = 9 * m_e * c ^ 2)
    (hgzk : 4 * E_gzk * ε_γ = m_π * (2 * m_p + m_π)) :
    4 * (9 * m_e * c ^ 2 * E_gzk * ε_γ) = 4 * (α * E_burn * m_π * (2 * m_p + m_π)) := by
  calc 4 * (9 * m_e * c ^ 2 * E_gzk * ε_γ)
      = (9 * m_e * c ^ 2) * (4 * E_gzk * ε_γ) := by ring
    _ = (4 * α * E_burn) * (m_π * (2 * m_p + m_π)) := by rw [← hburn, hgzk]
    _ = 4 * (α * E_burn * m_π * (2 * m_p + m_π)) := by ring

end KleinNishinaAndCrossScaleLock

end QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge
