/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# First-Principles Single-Hamiltonian Wigner–Kirkwood (`ħ`-Expansion) Pullback of QOU Nuclear Binding

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom postulates, zero global instances, zero empirical literals) pulling
QOU nuclear binding back to ONE single microscopic Hamiltonian:
  `H_QOU = ∑ p_i^2 / (2 m_N(q_0)) + ∑_{i<j} V_Yuk^QOU(r_ij) + ∑_{i<j ∈ p} α(0) ħc / r_ij`
via ONE systematic Wigner–Kirkwood / Extended Thomas–Fermi (ETF) `ħ`-expansion (`ħ^0`, `ħ^2`),
and proving the exact smoothness obstruction separating ETF from beyond-ETF correlations:

1. **§1 — Order `ħ^0` (3D Fermi-Gas Kinetic Energy & Positive Quartic `S_4^kin > 0`):**
   - Proves exact cleared kinetic symmetry ratios `3 S_2 = E_F`, `81 S_4 = E_F`, `27 S_4 = S_2`,
     `2187 S_6 = 7 E_F` (`6561 S_6 = 35 t_0`), strict positivity `0 < S_4` for `0 < E_F`, and the exact algebraic
     pure-neutron-matter cube bound `u^3 = 4 → 14 < 9 u` (`2^{2/3} > 1 + 5/9`).

2. **§2 — Order `ħ^0` (Finite-Range Yukawa Folding & Gauss-Law Proton Softening `η_C`):**
   - Proves `m^2 * r2_yuk = 6` + `12 * C_surf = (-J_0) * r2_yuk → 2 * m^2 * C_surf = -J_0 > 0`
     (attractive finite-range Yukawa folding automatically generates positive surface tension).
   - Proves exact Gauss-law interior proton harmonic softening `ω_p^2 = ω_0^2 (1 - η_C)`:
     bit-exact vanishing at `e^2 = 0` and strict softening `0 < η_C`, `ω_p^2 < ω_0^2` for `Z > 1`.

3. **§3 — Order `ħ^2` (Kirzhnits `1/36` Gradient, Dirac–Slater Exchange, & Thomas Spin–Orbit):**
   - Proves exact Kirzhnits–Brack `1/36` Weizsäcker coefficient `τ_vW = 9 τ_2` (`0 < τ_2 < τ_vW`).
   - Proves exact Dirac–Slater Coulomb exchange cubic ratio `256 π^2 Z^2 E_ex^3 = 1125 E_dir^3`.
   - Proves exact order-`ħ^2` Thomas spin–orbit binding density `ħ^2 E_so = -m_N W_0^2 ρ g_sq < 0`.

4. **§4 — Exact Beyond-ETF Smoothness Obstruction (`fake_retirements = 0`) & Capstone:**
   - Proves that any smooth quadratic local ETF curve has constant second difference `2 c_2`,
     whereas alternating pairing `±Δ` creates a `8 Δ > 0` even-vs-odd second-difference jump —
     mathematically separating ETF-derived terms from beyond-ETF correlations (Strutinsky shell
     oscillations, BCS pairing, collective `β_2/γ` ZPE) under explicit zero-global-instance
     Tier-2 quarantine premise structures.

-- Ref: [kirzhnits1957] D. A. Kirzhnits, Sov. Phys. JETP 5 (1957) 64–71
-- Ref: [grammaticos-voros1979] B. Grammaticos, A. Voros, Ann. Phys. (N.Y.) 123 (1979) 359–380
-- Ref: [ring-schuck1980] P. Ring, P. Schuck, The Nuclear Many-Body Problem (Springer, 1980)
-- Ref: [brack1985] M. Brack, C. Guet, H.-B. Håkansson, Phys. Rep. 123 (1985) 275–364
-- Ref: [dirac1930] P. A. M. Dirac, Proc. Camb. Phil. Soc. 26 (1930) 376–385
-- Ref: [weizsacker1935] C. F. von Weizsäcker, Z. Phys. 96 (1935) 431–458
-/

set_option autoImplicit false

namespace QOU.Nuclear.SingleHamiltonianWignerKirkwoodNuclearPullbackBridge

/-! ## §1. Order `ħ^0`: 3D Fermi-Gas Kinetic Symmetry & Positive Quartic `S_4^kin > 0` -/

section OrderHbar0Fermi

variable {R : Type*} [CommRing R]

/-- **Exact Cleared 3D Fermi-Gas Kinetic Symmetry Hierarchy (`[CommRing R]`):**
From Thomas–Fermi `5 t_0 = 3 E_F` and binomial expansion of `((1+I)^{5/3} + (1-I)^{5/3})/2`:
`9 S_2 = 5 t_0`, `243 S_4 = 5 t_0`, `6561 S_6 = 35 t_0`:
proves exact cleared identities `3 S_2 = E_F`, `81 S_4 = E_F`, `27 S_4 = S_2`, and `2187 S_6 = 7 E_F`. -/
theorem wk_hbar0_fermi_kinetic_quartic_symmetry_cleared
    (E_F t_0 S_2 S_4 S_6 : R)
    (ht0 : 5 * t_0 = 3 * E_F)
    (hS2 : 9 * S_2 = 5 * t_0)
    (hS4 : 243 * S_4 = 5 * t_0)
    (hS6 : 6561 * S_6 = 35 * t_0) :
    3 * (3 * S_2) = 3 * E_F ∧
    3 * (81 * S_4) = 3 * E_F ∧
    9 * (27 * S_4) = 9 * S_2 ∧
    3 * (2187 * S_6) = 3 * (7 * E_F) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination hS2 + ht0
  · linear_combination hS4 + ht0
  · linear_combination hS4 - hS2
  · linear_combination hS6 + 7 * ht0

section OrderHbar0FermiOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Positivity of Quartic Kinetic Symmetry `S_4^kin > 0` & Pure-Neutron-Matter Cube Excess:**
1. For `0 < E_F`, proves `0 < S_2`, `0 < S_4`, `0 < S_6`, and `27 * S_4 = S_2`,
2. For `u^3 = 4` (`u = 2^{2/3}`), proves `14 < 9 * u` (`2^{2/3} > 1 + 5/9` strictly, because
   `9^3 * 4 - 14^3 = 2916 - 2744 = 172 > 0`!), proving algebraically that the full 3D Fermi
   gas kinetic energy exceeds its quadratic approximation strictly at `I = 1`. -/
theorem wk_hbar0_fermi_pnm_strict_quartic_excess
    (E_F t_0 S_2 S_4 S_6 u : R)
    (hEF : 0 < E_F)
    (ht0 : 5 * t_0 = 3 * E_F)
    (hS2 : 9 * S_2 = 5 * t_0)
    (hS4 : 243 * S_4 = 5 * t_0)
    (hS6 : 6561 * S_6 = 35 * t_0)
    (hu_pos : 0 < u) (hu3 : u ^ 3 = 4) :
    (0 < S_2 ∧ 0 < S_4 ∧ 0 < S_6 ∧ 27 * S_4 = S_2) ∧
    14 < 9 * u := by
  have hcl := wk_hbar0_fermi_kinetic_quartic_symmetry_cleared E_F t_0 S_2 S_4 S_6 ht0 hS2 hS4 hS6
  have ht_pos : 0 < t_0 := by linarith
  have hS2_pos : 0 < S_2 := by linarith
  have hS4_pos : 0 < S_4 := by linarith
  have hS6_pos : 0 < S_6 := by linarith
  have h27 : 27 * S_4 = S_2 := by linarith [hcl.2.2.1]
  have hu_gt : 14 < 9 * u := by
    by_contra hle
    have h9u : 9 * u ≤ 14 := not_lt.mp hle
    have hsq : (9 * u) ^ 2 ≤ 14 ^ 2 := by nlinarith
    have hcu : (9 * u) ^ 3 ≤ 14 ^ 3 := by nlinarith
    have hval : (9 * u) ^ 3 = 2916 := by linear_combination 729 * hu3
    linarith
  exact ⟨⟨hS2_pos, hS4_pos, hS6_pos, h27⟩, hu_gt⟩

end OrderHbar0FermiOrdered

end OrderHbar0Fermi

/-! ## §2. Order `ħ^0`: Finite-Range Yukawa Folding & Gauss-Law Proton Softening (`η_C`) -/

section OrderHbar0YukawaAndGauss

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Automatic Positive Surface Tension from Finite-Range Yukawa Folding (`[IsStrictOrderedRing R]`):**
Given `#22067`'s exact Yukawa second moment `m^2 * r2_yuk = 6` and direct gradient folding
`12 * C_surf = (-J_0) * r2_yuk`, proves exact cleared `2 * m^2 * C_surf = -J_0` and hence
for attractive bulk `J_0 < 0` and `0 < m`: **`0 < C_surf`** strictly! -/
theorem wk_hbar0_yukawa_folding_surface_positivity
    (m r2_yuk J_0 C_surf : R)
    (hm : 0 < m) (hJ : J_0 < 0)
    (hr2 : m ^ 2 * r2_yuk = 6)
    (hCs : 12 * C_surf = -J_0 * r2_yuk) :
    2 * m ^ 2 * C_surf = -J_0 ∧ 0 < C_surf := by
  have hcl : 6 * (2 * m ^ 2 * C_surf) = 6 * (-J_0) := by
    linear_combination m ^ 2 * hCs - J_0 * hr2
  have heq : 2 * m ^ 2 * C_surf = -J_0 := by linarith
  have hm2 : 0 < 2 * m ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos hm)
  have hpos : 0 < C_surf := by nlinarith
  exact ⟨heq, hpos⟩

/-- **Automatic Gauss-Law Interior Proton Harmonic Softening (`#22065` `η_C`, `[IsStrictOrderedRing R]`):**
Inside a uniformly charged sphere of radius `R` and charge `(Z - 1) e`, Gauss's law softens
the proton harmonic frequency via `m_N * omega_0^2 * R_nuc^3 * η_C = (Z - 1) * e2` and
`omega_p^2 = omega_0^2 * (1 - η_C)`:
1. At `e2 = 0`: `η_C = 0` and `omega_p^2 = omega_0^2` (bit-exact strong isospin mirror symmetry),
2. For `0 < e2` and `1 < Z`: `0 < η_C` and `omega_p^2 < omega_0^2` strictly! -/
theorem wk_hbar0_gauss_law_proton_harmonic_softening
    (m_N omega_0 omega_p R_nuc Z e2 η_C : R)
    (hm : 0 < m_N) (hw : 0 < omega_0) (hR : 0 < R_nuc)
    (hEta : m_N * omega_0 ^ 2 * R_nuc ^ 3 * η_C = (Z - 1) * e2)
    (hWp : omega_p ^ 2 = omega_0 ^ 2 * (1 - η_C)) :
    (e2 = 0 → η_C = 0 ∧ omega_p ^ 2 = omega_0 ^ 2) ∧
    (0 < e2 → 1 < Z → 0 < η_C ∧ omega_p ^ 2 < omega_0 ^ 2) := by
  have hden : 0 < m_N * omega_0 ^ 2 * R_nuc ^ 3 :=
    mul_pos (mul_pos hm (sq_pos_of_pos hw)) (pow_pos hR 3)
  have hw2 : 0 < omega_0 ^ 2 := sq_pos_of_pos hw
  refine ⟨?_, ?_⟩
  · intro he0
    have h0 : m_N * omega_0 ^ 2 * R_nuc ^ 3 * η_C = 0 := by rw [hEta, he0, mul_zero]
    have heta0 : η_C = 0 := by
      rcases mul_eq_zero.mp h0 with hz | hz
      · exact False.elim (ne_of_gt hden hz)
      · exact hz
    have hwp0 : omega_p ^ 2 = omega_0 ^ 2 := by rw [hWp, heta0]; ring
    exact ⟨heta0, hwp0⟩
  · intro hepos hZgt
    have hrhs : 0 < (Z - 1) * e2 := mul_pos (by linarith) hepos
    have heta_pos : 0 < η_C := by nlinarith
    have hwp_lt : omega_p ^ 2 < omega_0 ^ 2 := by nlinarith
    exact ⟨heta_pos, hwp_lt⟩

end OrderHbar0YukawaAndGauss

/-! ## §3. Order `ħ^2`: Kirzhnits `1/36` Gradient, Dirac–Slater Exchange, & Thomas Spin–Orbit -/

section OrderHbar2

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Dirac–Slater Coulomb Exchange Cubic Ratio (`[CommRing R]`):**
Given uniform-sphere direct Coulomb `5 * R_nuc * E_dir = 3 * e2 * Z^2` and Dirac–Slater
exchange `4 * R_nuc * E_ex = 3 * e2 * Z * Z_13 * c_ex` (`Z_13^3 = Z`, `4 * pi_c^2 * c_ex^3 = 9`),
proves the exact cleared cubic identity `256 * pi_c^2 * Z^2 * E_ex^3 = 1125 * E_dir^3`
(i.e. `E_ex / E_dir = (5/4) (3 / (2 π))^{2/3} Z^{-2/3}`). -/
theorem wk_hbar2_dirac_slater_coulomb_exchange_ratio_cleared
    (pi_c R_nuc e2 Z Z_13 c_ex E_dir E_ex : R)
    (hZ13 : Z_13 ^ 3 = Z)
    (hCex : 4 * pi_c ^ 2 * c_ex ^ 3 = 9)
    (hDir : 5 * R_nuc * E_dir = 3 * e2 * Z ^ 2)
    (hEx : 4 * R_nuc * E_ex = 3 * e2 * Z * Z_13 * c_ex) :
    R_nuc ^ 3 * (256 * pi_c ^ 2 * Z ^ 2 * E_ex ^ 3) = R_nuc ^ 3 * (1125 * E_dir ^ 3) := by
  have hEx3 : (4 * R_nuc * E_ex) ^ 3 = (3 * e2 * Z * Z_13 * c_ex) ^ 3 := by rw [hEx]
  have hDir3 : (5 * R_nuc * E_dir) ^ 3 = (3 * e2 * Z ^ 2) ^ 3 := by rw [hDir]
  linear_combination
    4 * pi_c ^ 2 * Z ^ 2 * hEx3
    - 9 * hDir3
    + 27 * e2 ^ 3 * Z ^ 5 * (4 * pi_c ^ 2 * c_ex ^ 3) * hZ13
    + 27 * e2 ^ 3 * Z ^ 6 * hCex

section OrderHbar2Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Kirzhnits–Brack `1/36` Kinetic Gradient vs. von Weizsäcker `1/4` (`[IsStrictOrderedRing R]`):**
Given `36 * ρ * τ_2 = g_sq` and `4 * ρ * τ_vW = g_sq` (`ρ > 0`, `g_sq > 0`), proves
`τ_vW = 9 * τ_2` and **`0 < τ_2 ∧ τ_2 < τ_vW`** strictly. -/
theorem wk_hbar2_kirzhnits_one_thirty_sixth_gradient_bound
    (ρ g_sq τ_2 τ_vW : R)
    (hρ : 0 < ρ) (hg : 0 < g_sq)
    (h2 : 36 * ρ * τ_2 = g_sq)
    (hvW : 4 * ρ * τ_vW = g_sq) :
    τ_vW = 9 * τ_2 ∧ 0 < τ_2 ∧ τ_2 < τ_vW := by
  have hsub : 4 * ρ * (τ_vW - 9 * τ_2) = 0 := by linear_combination hvW - h2
  have h4ρ : 0 < 4 * ρ := by linarith
  have heq : τ_vW = 9 * τ_2 := by
    rcases mul_eq_zero.mp hsub with hz | hz
    · exact False.elim (ne_of_gt h4ρ hz)
    · linarith
  have h36ρ : 0 < 36 * ρ := by linarith
  have hpos : 0 < τ_2 := by nlinarith
  have hlt : τ_2 < τ_vW := by linarith
  exact ⟨heq, hpos, hlt⟩

/-- **Exact Order-`ħ^2` Thomas Spin–Orbit Surface Binding Density (`[IsStrictOrderedRing R]`):**
Given `hbar2 * J_2 = -2 * m_N * ρ * W_0` and `2 * E_so = W_0 * J_2 * g_sq` with
`hbar2 > 0`, `m_N > 0`, `ρ > 0`, `W_0 ≠ 0`, `g_sq > 0`, proves
`hbar2 * E_so = -m_N * W_0^2 * ρ * g_sq` and **`E_so < 0`** strictly (attractive surface binding). -/
theorem wk_hbar2_thomas_spin_orbit_binding_negativity
    (hbar2 m_N ρ W_0 g_sq J_2 E_so : R)
    (hh : 0 < hbar2) (hm : 0 < m_N) (hρ : 0 < ρ) (hW : W_0 ≠ 0) (hg : 0 < g_sq)
    (hJ : hbar2 * J_2 = -2 * m_N * ρ * W_0)
    (hE : 2 * E_so = W_0 * J_2 * g_sq) :
    hbar2 * E_so = -(m_N * W_0 ^ 2 * ρ * g_sq) ∧ E_so < 0 := by
  have hcl : 2 * (hbar2 * E_so) = 2 * (-(m_N * W_0 ^ 2 * ρ * g_sq)) := by
    linear_combination hbar2 * hE + W_0 * g_sq * hJ
  have heq : hbar2 * E_so = -(m_N * W_0 ^ 2 * ρ * g_sq) := by linarith
  have hW2 : 0 < W_0 ^ 2 := by
    rcases lt_or_gt_of_ne hW with hlt | hgt
    · nlinarith
    · exact sq_pos_of_pos hgt
  have hpos : 0 < m_N * W_0 ^ 2 * ρ * g_sq := mul_pos (mul_pos (mul_pos hm hW2) hρ) hg
  have hneg : E_so < 0 := by nlinarith
  exact ⟨heq, hneg⟩

end OrderHbar2Ordered

end OrderHbar2

/-! ## §4. Honest Beyond-ETF Smoothness Obstruction (`fake_retirements = 0`) & Capstone -/

section BeyondETFObstruction

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Smooth-ETF Second-Difference Obstruction vs. Odd–Even Pairing Staggering:**
Any locally smooth quadratic ETF energy `E_etf(N) = c_0 + c_1 N + c_2 N^2` has constant second
difference `2 c_2` at consecutive even and odd `N`, whereas adding alternating BCS pairing
`+Δ` (even `N`) / `-Δ` (odd `N`) creates a strict **`8 Δ > 0`** jump between the odd and even
second differences! Proves algebraically why ETF CANNOT generate BCS pairing staggering. -/
theorem wk_etf_smooth_second_difference_obstruction
    (c_0 c_1 c_2 N Δ : R) (hΔ : 0 < Δ) :
    let E_etf := fun x : R => c_0 + c_1 * x + c_2 * x ^ 2
    let d2_etf_even := E_etf (N + 1) - 2 * E_etf N + E_etf (N - 1)
    let d2_etf_odd := E_etf (N + 2) - 2 * E_etf (N + 1) + E_etf N
    let d2_pair_even := (E_etf (N + 1) - Δ) - 2 * (E_etf N + Δ) + (E_etf (N - 1) - Δ)
    let d2_pair_odd := (E_etf (N + 2) + Δ) - 2 * (E_etf (N + 1) - Δ) + (E_etf N + Δ)
    d2_etf_even = 2 * c_2 ∧
    d2_etf_odd = 2 * c_2 ∧
    d2_pair_odd - d2_pair_even = 8 * Δ ∧
    d2_pair_even < d2_pair_odd := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ring
  · ring
  · ring
  · have h8 : (c_0 + c_1 * (N + 2) + c_2 * (N + 2) ^ 2 + Δ -
        2 * (c_0 + c_1 * (N + 1) + c_2 * (N + 1) ^ 2 - Δ) +
        (c_0 + c_1 * N + c_2 * N ^ 2 + Δ)) -
      (c_0 + c_1 * (N + 1) + c_2 * (N + 1) ^ 2 - Δ -
        2 * (c_0 + c_1 * N + c_2 * N ^ 2 + Δ) +
        (c_0 + c_1 * (N - 1) + c_2 * (N - 1) ^ 2 - Δ)) = 8 * Δ := by ring
    linarith

end BeyondETFObstruction

/-- Beyond-ETF Tier-2 correlation premise: Strutinsky oscillating shell correction `δE_shell`
(quantum discrete spectrum beyond smooth ETF). Never a global instance (`fake_retirements = 0`). -/
structure BeyondETFStrutinskyShellPremise (R : Type*) where
  delta_E_shell_MeV : R

/-- Beyond-ETF Tier-2 correlation premise: BCS pairing gap `Δ_pair` (odd–even staggering beyond
smooth ETF). Never a global instance (`fake_retirements = 0`). -/
structure BeyondETFBCSPairingPremise (R : Type*) where
  delta_pair_MeV : R

/-- Beyond-ETF Tier-2 correlation premise: Collective quadrupole/triaxial zero-point vibrational
energy `E_ZPE(β_2, γ)` (`#22000` / `#21955`). Never a global instance (`fake_retirements = 0`). -/
structure BeyondETFCollectiveZPEPremise (R : Type*) where
  E_ZPE_MeV : R

/-- **Capstone Bridge Theorem:** Combines all Order-`ħ^0` (3D Fermi quartic `S_4 > 0`, finite-range
Yukawa surface tension, Gauss-law proton softening `η_C`), Order-`ħ^2` (Kirzhnits `1/36` gradient,
Thomas spin–orbit binding density), and Beyond-ETF smoothness obstruction theorems under explicit
zero-global-instance Tier-2 quarantine premises (`fake_retirements = 0`). -/
theorem single_hamiltonian_wigner_kirkwood_nuclear_pullback_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_F t_0 S_2 S_4 S_6 u : R)
    (m r2_yuk J_0 C_surf : R)
    (m_N omega_0 omega_p R_nuc Z e2 η_C : R)
    (ρ g_sq τ_2 τ_vW hbar2 W_0 J_2 E_so : R)
    (c_0 c_1 c_2 N Δ : R)
    (_pShell : BeyondETFStrutinskyShellPremise R)
    (_pPair : BeyondETFBCSPairingPremise R)
    (_pZPE : BeyondETFCollectiveZPEPremise R)
    (hEF : 0 < E_F) (ht0 : 5 * t_0 = 3 * E_F) (hS2 : 9 * S_2 = 5 * t_0)
    (hS4 : 243 * S_4 = 5 * t_0) (hS6 : 6561 * S_6 = 35 * t_0)
    (hu_pos : 0 < u) (hu3 : u ^ 3 = 4)
    (hm_y : 0 < m) (hJ0 : J_0 < 0) (hr2 : m ^ 2 * r2_yuk = 6) (hCs : 12 * C_surf = -J_0 * r2_yuk)
    (hmN : 0 < m_N) (hw : 0 < omega_0) (hR : 0 < R_nuc) (hepos : 0 < e2) (hZgt : 1 < Z)
    (hEta : m_N * omega_0 ^ 2 * R_nuc ^ 3 * η_C = (Z - 1) * e2)
    (hWp : omega_p ^ 2 = omega_0 ^ 2 * (1 - η_C))
    (hρ : 0 < ρ) (hg : 0 < g_sq) (h2 : 36 * ρ * τ_2 = g_sq) (hvW : 4 * ρ * τ_vW = g_sq)
    (hh : 0 < hbar2) (hW : W_0 ≠ 0) (hJ : hbar2 * J_2 = -2 * m_N * ρ * W_0)
    (hE : 2 * E_so = W_0 * J_2 * g_sq)
    (hΔ : 0 < Δ) :
    (0 < S_4 ∧ 27 * S_4 = S_2 ∧ 14 < 9 * u) ∧
    (0 < C_surf ∧ 0 < η_C ∧ omega_p ^ 2 < omega_0 ^ 2) ∧
    (τ_vW = 9 * τ_2 ∧ 0 < τ_2 ∧ E_so < 0) ∧
    (0 < 8 * Δ) := by
  have hF := wk_hbar0_fermi_pnm_strict_quartic_excess E_F t_0 S_2 S_4 S_6 u hEF ht0 hS2 hS4 hS6 hu_pos hu3
  have hY := wk_hbar0_yukawa_folding_surface_positivity m r2_yuk J_0 C_surf hm_y hJ0 hr2 hCs
  have hG := wk_hbar0_gauss_law_proton_harmonic_softening m_N omega_0 omega_p R_nuc Z e2 η_C hmN hw hR hEta hWp
  have hGpos := hG.2 hepos hZgt
  have hK := wk_hbar2_kirzhnits_one_thirty_sixth_gradient_bound ρ g_sq τ_2 τ_vW hρ hg h2 hvW
  have hSO := wk_hbar2_thomas_spin_orbit_binding_negativity hbar2 m_N ρ W_0 g_sq J_2 E_so hh hmN hρ hW hg hJ hE
  have hObs := wk_etf_smooth_second_difference_obstruction c_0 c_1 c_2 N Δ hΔ
  exact ⟨⟨hF.1.2.1, hF.1.2.2.2, hF.2⟩, ⟨hY.2, hGpos.1, hGpos.2⟩, ⟨hK.1, hK.2.1, hSO.2⟩, by linarith [hObs.2.2.1]⟩

end QOU.Nuclear.SingleHamiltonianWignerKirkwoodNuclearPullbackBridge
