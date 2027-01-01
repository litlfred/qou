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
# Unified Nuclear Symmetry Energy (`J, L, K_sym`), `S_{2n}` Magic Shell Gaps (`N = 50, 82, 126`), & r-Process Waiting-Point Nuclei (`A ≈ 80, 130, 195`)

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) establishing
four algebraic bridges linking QOU's zero-fit nuclear symmetry-energy stack (`#21820`, `#21864`,
`#21881`, `#21907`, `#21908`) to magic two-neutron shell gaps and solar r-process abundance peaks:

1. **§1 — Nuclear Symmetry Energy Saturation Expansion & Pure-Neutron-Matter Pressure:**
   - Proves the exact cleared saturation expansion `18 ρ_0^2 e_sym = 18 ρ_0^2 J + 6 ρ_0 L (ρ - ρ_0)
     + K_sym (ρ - ρ_0)^2` from `3 ρ_0 u = ρ - ρ_0` and `2 e_sym = 2 J + 2 L u + K_sym u^2`.
   - Proves exact cleared pure-neutron-matter (PNM) saturation pressure `3 P_PNM(ρ_0) = ρ_0 L`,
     strict monotonicity of `P_PNM(ρ_0)` and neutron-star radius stiffness `R_1.4` in `L`, and the
     exact sign criterion for curvature `K_sym` softening vs stiffening `e_sym(ρ)`.

2. **§2 — Exact Two-Neutron Separation Energy (`S_{2n}`) & Shell-Gap Second Difference (`Δ_{2n}`):**
   - Proves exact `S_{2n}(Z, N) = B(Z, N) - B(Z, N - 2)` and second-difference identity
     `Δ_{2n}(Z, N) = S_{2n}(Z, N) - S_{2n}(Z, N + 2) = 2 B(Z, N) - B(Z, N - 2) - B(Z, N + 2)`,
     plus exact smooth + shell-correction decomposition.
   - Proves strict shell-gap positivity (`Δ_{2n} > 0`) whenever a closed magic shell produces a
     binding kink (`B(N-2) + B(N+2) < 2 B(N)`), and exact telescoping sum over any isotopic chain.

3. **§3 — r-Process `(n,γ) ↔ (γ,n)` Waiting-Point Equilibrium & Mass-Number Peak Lock:**
   - Proves the exact cleared Saha log-abundance balance identity `kT * (log_Y_up + log_Y_dn) = -Δ_{2n}`
     (independent of `S_n^eq`!) showing that a magic shell drop `Δ_{2n} > 0` straddling `2 S_n^eq`
     simultaneously drives `Y(Z, N + 2) < Y(Z, N)` and `Y(Z, N - 2) < Y(Z, N)`, forcing isotopic
     pile-up at the magic waiting-point nuclei (`^{80}Zn`, `^{130}Cd`, `^{195}Tm`).
   - Proves exact isobaric mass-number conservation under subsequent `β^-` decay chains
     (`(Z_wp + k) + (N_magic - k) = Z_wp + N_magic = A_wp`), locking the three solar r-process
     abundance peaks (`A ≈ 80, 130, 195`).

4. **§4 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for AME2020 masses, Oertel et al. (2017)
     `(J, L)` compilation, and `GW170817` kilonova astrophysical `(T_9, n_n)` trajectories, wired
     into the unified mission capstone `symmetry_energy_and_rprocess_waiting_point_bridge`.

-- Ref: [b2fh1957] E. M. Burbidge, G. R. Burbidge, W. A. Fowler, F. Hoyle, Rev. Mod. Phys. 29 (1957) 547–650
-- Ref: [oertel2017] M. Oertel, M. Hempel, T. Klähn, S. Typel, Rev. Mod. Phys. 89 (2017) 015007
-- Ref: [kasen2017] D. Kasen, B. Metzger, J. Barnes, E. Quataert, E. Ramirez-Ruiz, Nature 551 (2017) 80–84
-- Ref: [ame2020] M. Wang, W. J. Huang, F. G. Kondev, G. Audi, S. Naimi, Chin. Phys. C 45 (2021) 030003
-- Ref: [cowan2021] J. J. Cowan et al., Rev. Mod. Phys. 93 (2021) 015002
-/

set_option autoImplicit false

namespace QOU.Nuclear.SymmetryEnergyAndRProcessWaitingPointBridge

/-! ## §1. Nuclear Symmetry Energy Expansion & Pure-Neutron-Matter Pressure -/

section SymmetryEnergyExpansion

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Nuclear Symmetry Energy Saturation Expansion (`[CommRing R]`):**
Given the dimensionless saturation expansion parameter `3 ρ_0 * u = ρ - ρ_0` and the quadratic
symmetry-energy expansion `2 * e_sym = 2 * J + 2 * L * u + K_sym * u^2`, proves the exact
division-free polynomial identity:
`18 ρ_0^2 e_sym = 18 ρ_0^2 J + 6 ρ_0 L (ρ - ρ_0) + K_sym (ρ - ρ_0)^2`. -/
theorem symmetry_energy_saturation_expansion_cleared
    (ρ ρ_0 u J L K_sym e_sym : R)
    (hu : 3 * ρ_0 * u = ρ - ρ_0)
    (he : 2 * e_sym = 2 * J + 2 * L * u + K_sym * u ^ 2) :
    18 * ρ_0 ^ 2 * e_sym =
      18 * ρ_0 ^ 2 * J + 6 * ρ_0 * L * (ρ - ρ_0) + K_sym * (ρ - ρ_0) ^ 2 := by
  linear_combination
    9 * ρ_0 ^ 2 * he
    + 6 * ρ_0 * L * hu
    + K_sym * (3 * ρ_0 * u + (ρ - ρ_0)) * hu

/-- **Exact Cleared Pure-Neutron-Matter (PNM) Saturation Pressure Difference (`[CommRing R]`):**
Given two symmetry-energy slope arms `L_1, L_2` at common saturation density `ρ_0` with
`3 * P_1 = ρ_0 * L_1` and `3 * P_2 = ρ_0 * L_2`, proves `3 * (P_2 - P_1) = ρ_0 * (L_2 - L_1)`. -/
theorem pnm_saturation_pressure_difference_cleared
    (ρ_0 L₁ L₂ P₁ P₂ : R)
    (hP1 : 3 * P₁ = ρ_0 * L₁)
    (hP2 : 3 * P₂ = ρ_0 * L₂) :
    3 * (P₂ - P₁) = ρ_0 * (L₂ - L₁) := by
  linear_combination hP2 - hP1

section SymmetryEnergyOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Monotonicity of PNM Saturation Pressure & Neutron-Star Radius Stiffness in `L`:**
For saturation density `ρ_0 > 0`, positive slope ordering `0 < L_1 < L_2`, and positive radius
response `R_14_2 - R_14_1 = c_R * (P_2 - P_1)` (`c_R > 0`), proves:
1. `0 < P_1` (positive PNM pressure at saturation),
2. `P_1 < P_2` (strict monotonicity of PNM saturation pressure in `L`),
3. `R_14_1 < R_14_2` (strict monotonicity of neutron-star radius stiffness in `L`). -/
theorem pnm_pressure_and_ns_radius_strict_monotone_in_L
    (ρ_0 L₁ L₂ P₁ P₂ c_R R₁₄_1 R₁₄_2 : R)
    (hρ : 0 < ρ_0) (hL1 : 0 < L₁) (hL12 : L₁ < L₂) (hcR : 0 < c_R)
    (hP1 : 3 * P₁ = ρ_0 * L₁)
    (hP2 : 3 * P₂ = ρ_0 * L₂)
    (hR : R₁₄_2 - R₁₄_1 = c_R * (P₂ - P₁)) :
    0 < P₁ ∧ P₁ < P₂ ∧ R₁₄_1 < R₁₄_2 := by
  have hP1_pos : 0 < P₁ := by
    have hmul : 0 < ρ_0 * L₁ := mul_pos hρ hL1
    linarith
  have hdiff : 3 * (P₂ - P₁) = ρ_0 * (L₂ - L₁) :=
    pnm_saturation_pressure_difference_cleared ρ_0 L₁ L₂ P₁ P₂ hP1 hP2
  have hP12 : P₁ < P₂ := by
    have hmul : 0 < ρ_0 * (L₂ - L₁) := mul_pos hρ (by linarith)
    linarith
  have hR12 : R₁₄_1 < R₁₄_2 := by
    have hmul : 0 < c_R * (P₂ - P₁) := mul_pos hcR (by linarith)
    linarith
  exact ⟨hP1_pos, hP12, hR12⟩

/-- **Exact Curvature Sign Criterion (`K_sym < 0` Softening vs `K_sym > 0` Stiffening):**
At any non-zero saturation offset `u ≠ 0`, `2 * (e_sym - (J + L * u)) = K_sym * u^2`; hence
negative symmetry curvature `K_sym < 0` strictly softens `e_sym < J + L * u`, while positive
`K_sym > 0` strictly stiffens `J + L * u < e_sym`. -/
theorem symmetry_energy_curvature_sign_criterion
    (u J L K_sym e_sym : R)
    (hu : u ≠ 0)
    (he : 2 * e_sym = 2 * J + 2 * L * u + K_sym * u ^ 2) :
    2 * (e_sym - (J + L * u)) = K_sym * u ^ 2 ∧
    (K_sym < 0 → e_sym < J + L * u) ∧
    (0 < K_sym → J + L * u < e_sym) := by
  have hrem : 2 * (e_sym - (J + L * u)) = K_sym * u ^ 2 := by linear_combination he
  have hu2 : 0 < u ^ 2 := sq_pos_of_ne_zero hu
  refine ⟨hrem, ?_, ?_⟩
  · intro hKneg
    have hneg : K_sym * u ^ 2 < 0 := mul_neg_of_neg_of_pos hKneg hu2
    linarith
  · intro hKpos
    have hpos : 0 < K_sym * u ^ 2 := mul_pos hKpos hu2
    linarith

end SymmetryEnergyOrdered

end SymmetryEnergyExpansion

/-! ## §2. Exact Two-Neutron Separation Energy (`S_{2n}`) & Magic Shell-Gap Second Difference -/

section TwoNeutronShellGaps

variable {R : Type*} [CommRing R]

/-- **Exact Two-Neutron Separation Energy & Shell-Gap Second Difference (`[CommRing R]`):**
Given `S2n_at = B_N - B_Nm2`, `S2n_next = B_Np2 - B_N`, and `Δ_2n = S2n_at - S2n_next`,
proves `Δ_2n = 2 * B_N - B_Nm2 - B_Np2`. -/
theorem two_neutron_shell_gap_second_difference
    (B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n : R)
    (hAt : S2n_at = B_N - B_Nm2)
    (hNext : S2n_next = B_Np2 - B_N)
    (hGap : Δ_2n = S2n_at - S2n_next) :
    Δ_2n = 2 * B_N - B_Nm2 - B_Np2 := by
  linear_combination hGap + hAt - hNext

/-- **Exact Macroscopic-Microscopic Decomposition of `Δ_{2n}` (`[CommRing R]`):**
Splitting each total binding energy into smooth macroscopic baseline + microscopic shell correction
(`B = B_sm + E_sh`), proves `Δ_2n = (2 B_sm_N - B_sm_Nm2 - B_sm_Np2) + (2 E_sh_N - E_sh_Nm2 - E_sh_Np2)`. -/
theorem two_neutron_shell_gap_macro_micro_split
    (B_Nm2 B_N B_Np2 B_sm_Nm2 B_sm_N B_sm_Np2 E_sh_Nm2 E_sh_N E_sh_Np2
     S2n_at S2n_next Δ_2n : R)
    (hBm : B_Nm2 = B_sm_Nm2 + E_sh_Nm2)
    (hB0 : B_N = B_sm_N + E_sh_N)
    (hBp : B_Np2 = B_sm_Np2 + E_sh_Np2)
    (hAt : S2n_at = B_N - B_Nm2)
    (hNext : S2n_next = B_Np2 - B_N)
    (hGap : Δ_2n = S2n_at - S2n_next) :
    Δ_2n = (2 * B_sm_N - B_sm_Nm2 - B_sm_Np2) + (2 * E_sh_N - E_sh_Nm2 - E_sh_Np2) := by
  have hsd := two_neutron_shell_gap_second_difference B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n hAt hNext hGap
  linear_combination hsd + 2 * hB0 - hBm - hBp

/-- Recursive sum of consecutive two-neutron separation energies `∑_{i=0}^{k-1} S_{2n}(n_0 + 2(i+1))`
along an isotopic chain of fixed proton number `Z`. -/
def chainS2nSum (B : ℕ → R) (n0 : ℕ) : ℕ → R
  | 0 => 0
  | k + 1 => chainS2nSum B n0 k + (B (n0 + 2 * (k + 1)) - B (n0 + 2 * k))

/-- **Exact Telescoping Sum of `S_{2n}` Over Any Isotopic Chain (`[CommRing R]`):**
For any binding-energy function `B : ℕ → R`, starting neutron number `n_0`, and chain length `k`,
the sum of `k` consecutive two-neutron separation energies telescopes identically to
`B (n_0 + 2 k) - B n_0`. -/
theorem two_neutron_separation_telescoping_sum (B : ℕ → R) (n0 : ℕ) :
    ∀ k : ℕ, chainS2nSum B n0 k = B (n0 + 2 * k) - B n0
  | 0 => by
      simp [chainS2nSum]
  | k + 1 => by
      simp only [chainS2nSum, two_neutron_separation_telescoping_sum B n0 k]
      ring

section TwoNeutronShellGapsOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Shell-Gap Positivity Under a Magic Binding Kink (`[IsStrictOrderedRing R]`):**
Whenever a closed magic shell produces a strict kink `B_Nm2 + B_Np2 < 2 * B_N`, the two-neutron
shell gap is strictly positive (`0 < Δ_2n`) and `S_{2n}` drops strictly across the magic shell
(`S2n_next < S2n_at`). -/
theorem magic_shell_kink_strict_positive_gap
    (B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n : R)
    (hAt : S2n_at = B_N - B_Nm2)
    (hNext : S2n_next = B_Np2 - B_N)
    (hGap : Δ_2n = S2n_at - S2n_next)
    (hKink : B_Nm2 + B_Np2 < 2 * B_N) :
    0 < Δ_2n ∧ S2n_next < S2n_at := by
  have hsd := two_neutron_shell_gap_second_difference B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n hAt hNext hGap
  exact ⟨by linarith, by linarith⟩

end TwoNeutronShellGapsOrdered

end TwoNeutronShellGaps

/-! ## §3. r-Process `(n,γ) ↔ (γ,n)` Waiting-Point Equilibrium & Mass-Number Peak Lock -/

section RProcessWaitingPoint

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Saha Two-Neutron Log-Abundance Balance Identity (`[CommRing R]`):**
Under `(n,γ) ↔ (γ,n)` equilibrium at temperature `kT` and equilibrium neutron separation energy
`S_n^eq(T_9, n_n)`:
- `kT * log_Y_up = S2n_next - 2 * S_n_eq` (`log(Y(Z, N+2) / Y(Z, N))`),
- `kT * log_Y_dn = 2 * S_n_eq - S2n_at` (`log(Y(Z, N-2) / Y(Z, N))`),
proves that `S_n^eq` cancels identically from the combined neighbor suppression:
`kT * (log_Y_up + log_Y_dn) = -Δ_2n`, where `Δ_2n = S2n_at - S2n_next`. -/
theorem saha_two_neutron_log_balance_cleared
    (kT S_n_eq S2n_at S2n_next Δ_2n log_Y_up log_Y_dn : R)
    (hGap : Δ_2n = S2n_at - S2n_next)
    (hUp : kT * log_Y_up = S2n_next - 2 * S_n_eq)
    (hDn : kT * log_Y_dn = 2 * S_n_eq - S2n_at) :
    kT * (log_Y_up + log_Y_dn) = -Δ_2n := by
  linear_combination hUp + hDn + hGap

/-- **Exact Isobaric Mass-Number Peak Lock Under `β^-` Decay Chains (`[CommRing R]`):**
When a magic waiting-point nucleus `(Z_wp, N_magic)` of mass number `A_wp = Z_wp + N_magic`
undergoes `k` consecutive `β^-` decays (`Z_final = Z_wp + k`, `N_final = N_magic - k`), the
final stable r-process peak mass number `A_final = Z_final + N_final` equals `A_wp` identically
(`^{80}Zn → A = 80`, `^{130}Cd → A = 130`, `^{195}Tm → A = 195`). -/
theorem rprocess_peak_mass_number_lock
    (Z_wp N_magic A_wp k Z_final N_final A_final : R)
    (hAwp : A_wp = Z_wp + N_magic)
    (hZf : Z_final = Z_wp + k)
    (hNf : N_final = N_magic - k)
    (hAf : A_final = Z_final + N_final) :
    A_final = A_wp := by
  linear_combination hAf + hZf + hNf - hAwp

section RProcessOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **r-Process Magic Waiting-Point Pile-Up Theorem (`[IsStrictOrderedRing R]`):**
At any kilonova / merger temperature `kT > 0`, when the Saha equilibrium threshold `2 * S_n^eq`
lies strictly inside the magic shell-gap drop (`S2n_next < 2 * S_n_eq` and `2 * S_n_eq < S2n_at`):
1. The magic shell gap is strictly positive (`0 < Δ_2n`),
2. Photodisintegration blocks capture above `N_magic` (`log_Y_up < 0`, i.e. `Y(Z, N+2) < Y(Z, N)`),
3. Neutron capture empties `N_magic - 2` into `N_magic` (`log_Y_dn < 0`, i.e. `Y(Z, N-2) < Y(Z, N)`),
4. Combined neighbor log-ratio satisfies `kT * (log_Y_up + log_Y_dn) = -Δ_2n < 0`, proving strict
   isotopic pile-up at the magic waiting-point nucleus `(Z, N_magic)`. -/
theorem rprocess_magic_waiting_point_pileup
    (kT S_n_eq S2n_at S2n_next Δ_2n log_Y_up log_Y_dn : R)
    (hkT : 0 < kT)
    (hGap : Δ_2n = S2n_at - S2n_next)
    (hUp : kT * log_Y_up = S2n_next - 2 * S_n_eq)
    (hDn : kT * log_Y_dn = 2 * S_n_eq - S2n_at)
    (hAbove : S2n_next < 2 * S_n_eq)
    (hBelow : 2 * S_n_eq < S2n_at) :
    0 < Δ_2n ∧
    log_Y_up < 0 ∧
    log_Y_dn < 0 ∧
    kT * (log_Y_up + log_Y_dn) = -Δ_2n := by
  have hbal := saha_two_neutron_log_balance_cleared kT S_n_eq S2n_at S2n_next Δ_2n log_Y_up log_Y_dn
    hGap hUp hDn
  have hgap_pos : 0 < Δ_2n := by linarith
  have hup_neg : log_Y_up < 0 := by nlinarith
  have hdn_neg : log_Y_dn < 0 := by nlinarith
  exact ⟨hgap_pos, hup_neg, hdn_neg, hbal⟩

end RProcessOrdered

end RProcessWaitingPoint

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

section Tier2QuarantineAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Tier-2 Quarantine Premise — AME2020 Experimental Mass Evaluation Boundary:**
Carries external AME2020 binding-energy comparison targets for a magic isotopic triple
`(N - 2, N, N + 2)` without global instances, axioms, or embedded empirical literals. -/
structure AME2020MassBoundaryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  B_exp_Nm2 : R
  B_exp_N : R
  B_exp_Np2 : R
  S2n_exp_at : R
  S2n_exp_next : R
  Δ2n_exp : R
  hS2n_at : S2n_exp_at = B_exp_N - B_exp_Nm2
  hS2n_next : S2n_exp_next = B_exp_Np2 - B_exp_N
  hΔ2n : Δ2n_exp = S2n_exp_at - S2n_exp_next

/-- **Tier-2 Quarantine Premise — Oertel et al. (2017) `(J, L)` World Compilation Boundary:**
Carries the external empirical symmetry-energy window `[J_lo, J_hi] × [L_lo, L_hi]` explicitly
as a premise structure (never fitted, zero global instances). -/
structure Oertel2017SymmetryCompilationPremise (R : Type*) [CommRing R] [LinearOrder R] where
  J_lo : R
  J_hi : R
  L_lo : R
  L_hi : R
  hJ_ord : J_lo ≤ J_hi
  hL_ord : L_lo ≤ L_hi

/-- **Tier-2 Quarantine Premise — `GW170817` Kilonova Astrophysical `(T_9, n_n)` Trajectory:**
Carries the external astrophysical freeze-out temperature `kT > 0` and Saha equilibrium
threshold `S_n^eq > 0` for a neutron-star-merger ejecta trajectory (never fitted). -/
structure GW170817KilonovaTrajectoryPremise (R : Type*) [CommRing R] [LinearOrder R] where
  kT : R
  S_n_eq : R
  hkT_pos : 0 < kT
  hSneq_pos : 0 < S_n_eq

/-- **Unified Symmetry Energy, `S_{2n}` Magic Shell Gaps, & r-Process Waiting-Point Capstone:**
Combines all four Stage-T2 bridges under explicit Tier-2 quarantine premises (zero global
instances, zero custom axioms, zero empirical literals):
1. Exact cleared symmetry-energy expansion `18 ρ_0^2 e_sym = 18 ρ_0^2 J + 6 ρ_0 L (ρ - ρ_0) + K_sym (ρ - ρ_0)^2`;
2. Strict PNM saturation pressure & neutron-star radius stiffness monotonicity in `L` (`0 < P_1 < P_2`, `R_14_1 < R_14_2`) with `(J, L_1)` inside the quarantined Oertel (2017) window;
3. Exact `S_{2n}` magic shell-gap second difference `Δ_2n = 2 B_N - B_Nm2 - B_Np2 > 0` and AME2020 boundary identity `Δ2n_exp = 2 B_exp_N - B_exp_Nm2 - B_exp_Np2`;
4. Strict Saha waiting-point pile-up (`log_Y_up < 0`, `log_Y_dn < 0`, `kT * (log_Y_up + log_Y_dn) = -Δ_2n`) under the quarantined `GW170817` trajectory, plus exact isobaric mass-number peak lock `A_final = A_wp`. -/
theorem symmetry_energy_and_rprocess_waiting_point_bridge
    {ρ ρ_0 u J L₁ L₂ K_sym e_sym P₁ P₂ c_R R₁₄_1 R₁₄_2
     B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n log_Y_up log_Y_dn
     Z_wp N_magic A_wp k_beta Z_final N_final A_final : R}
    (ame : AME2020MassBoundaryPremise R)
    (oertel : Oertel2017SymmetryCompilationPremise R)
    (gw : GW170817KilonovaTrajectoryPremise R)
    (hρ : 0 < ρ_0) (hL1 : 0 < L₁) (hL12 : L₁ < L₂) (hcR : 0 < c_R)
    (hu : 3 * ρ_0 * u = ρ - ρ_0)
    (he : 2 * e_sym = 2 * J + 2 * L₁ * u + K_sym * u ^ 2)
    (hP1 : 3 * P₁ = ρ_0 * L₁) (hP2 : 3 * P₂ = ρ_0 * L₂)
    (hR : R₁₄_2 - R₁₄_1 = c_R * (P₂ - P₁))
    (hJ_in : oertel.J_lo ≤ J ∧ J ≤ oertel.J_hi)
    (hL_in : oertel.L_lo ≤ L₁ ∧ L₁ ≤ oertel.L_hi)
    (hAt : S2n_at = B_N - B_Nm2) (hNext : S2n_next = B_Np2 - B_N) (hGap : Δ_2n = S2n_at - S2n_next)
    (hUp : gw.kT * log_Y_up = S2n_next - 2 * gw.S_n_eq)
    (hDn : gw.kT * log_Y_dn = 2 * gw.S_n_eq - S2n_at)
    (hAbove : S2n_next < 2 * gw.S_n_eq) (hBelow : 2 * gw.S_n_eq < S2n_at)
    (hAwp : A_wp = Z_wp + N_magic) (hZf : Z_final = Z_wp + k_beta)
    (hNf : N_final = N_magic - k_beta) (hAf : A_final = Z_final + N_final) :
    (18 * ρ_0 ^ 2 * e_sym =
      18 * ρ_0 ^ 2 * J + 6 * ρ_0 * L₁ * (ρ - ρ_0) + K_sym * (ρ - ρ_0) ^ 2) ∧
    (0 < P₁ ∧ P₁ < P₂ ∧ R₁₄_1 < R₁₄_2 ∧ oertel.J_lo ≤ J ∧ L₁ ≤ oertel.L_hi) ∧
    (Δ_2n = 2 * B_N - B_Nm2 - B_Np2 ∧
      ame.Δ2n_exp = 2 * ame.B_exp_N - ame.B_exp_Nm2 - ame.B_exp_Np2) ∧
    (0 < Δ_2n ∧ log_Y_up < 0 ∧ log_Y_dn < 0 ∧ gw.kT * (log_Y_up + log_Y_dn) = -Δ_2n) ∧
    A_final = A_wp := by
  have h1 := symmetry_energy_saturation_expansion_cleared ρ ρ_0 u J L₁ K_sym e_sym hu he
  have h2 := pnm_pressure_and_ns_radius_strict_monotone_in_L ρ_0 L₁ L₂ P₁ P₂ c_R R₁₄_1 R₁₄_2
    hρ hL1 hL12 hcR hP1 hP2 hR
  have h3a := two_neutron_shell_gap_second_difference B_Nm2 B_N B_Np2 S2n_at S2n_next Δ_2n
    hAt hNext hGap
  have h3b := two_neutron_shell_gap_second_difference ame.B_exp_Nm2 ame.B_exp_N ame.B_exp_Np2
    ame.S2n_exp_at ame.S2n_exp_next ame.Δ2n_exp ame.hS2n_at ame.hS2n_next ame.hΔ2n
  have h4 := rprocess_magic_waiting_point_pileup gw.kT gw.S_n_eq S2n_at S2n_next Δ_2n
    log_Y_up log_Y_dn gw.hkT_pos hGap hUp hDn hAbove hBelow
  have h5 := rprocess_peak_mass_number_lock Z_wp N_magic A_wp k_beta Z_final N_final A_final
    hAwp hZf hNf hAf
  exact ⟨h1, ⟨h2.1, h2.2.1, h2.2.2, hJ_in.1, hL_in.2⟩, ⟨h3a, h3b⟩, h4, h5⟩

end Tier2QuarantineAndCapstone

end QOU.Nuclear.SymmetryEnergyAndRProcessWaitingPointBridge
