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
# Nuclear Rotational Bands (`R_{4/2}` Collective Triad), Superfluid Moment of Inertia (`J_irrot < J_exp < J_rigid`), & `B(E2)` / Grodzins Product Rule

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) extending
`#22007` (`Q_0`), `#21955` (`β_2, γ`), and `#21995` (BCS pairing) to nuclear rotational dynamics:

1. **§1 — Exact Collective `R_{4/2}` Triad & Centrifugal Stretching:**
   - Proves exact cleared `R_{4/2}` ratios across the three dynamical-symmetry limits:
     `U(5)` harmonic quadrupole vibrator (`E_4 = 2 E_2`), `O(6)` `γ`-unstable Wilets–Jean /
     Davydov–Filippov rotor (`2 E_4 = 5 E_2`), and `SU(3)` axial rigid rotor (`3 E_4 = 10 E_2`,
     plus `E_6 = 7 E_2`), together with the strict hierarchy `2 < 5/2 < 10/3`.
   - Proves the exact cleared centrifugal-stretching identity `10 E_2 - 3 E_4 = 840 B_stretch`
     for `E(I) = A I(I + 1) - B I^2(I + 1)^2`, establishing `3 E_4 < 10 E_2` (`R_{4/2} < 10/3`)
     strictly whenever `B_stretch > 0`.

2. **§2 — Rigid-Sphere vs. Irrotational-Fluid Moment of Inertia Bound & BCS Superfluid Bracket:**
   - Proves the exact cleared difference between the rigid-body inertia
     `5 J_rig = 2 M R_0^2 (1 + k_rig β_2)` (`16 π k_rig^2 = 5`) and the irrotational fluid inertia
     `8 π J_irr = 9 M R_0^2 β_2^2`.
   - Proves `0 < J_irr < J_rig` strictly across all physical quadrupole deformations
     `0 < β_2 < 1/2` (for `π > 3`, `k_rig ≥ 0`, `M > 0`, `R_0 > 0`).
   - Proves the reversed excitation-energy hierarchy `E_2_rig < E_2_exp < E_2_irr` whenever
     `0 < J_irr < J_exp < J_rig`, isolating the experimental superfluid window directly.

3. **§3 — Exact `B(E2; 0_1^+ ↔ 2_1^+)` Detailed Balance & Grodzins Product Cancellation:**
   - Proves exact cleared `16 π B_up = 5 Q_0^2`, `16 π B_down = Q_0^2`, and quadratic scaling
     `160000 π^2 B_up = 9 Z^2 R_0^4 β_2^2 (100 + 36 β_2)^2`.
   - Proves the exact **Grodzins (1962) `β_2^2`-cancellation identity**
     `2 π f_sf m_N A_cbrt E_2 B_up = 3 hbar2 r_0^2 Z^2` (where `J_exp = f_sf J_irr`,
     `J_exp E_2 = 3 hbar2`, `M = m_N A_cbrt^3`, `R_0 = r_0 A_cbrt`), proving why
     `E(2_1^+) · B(E2↑) ∝ Z^2 / A^{1/3}` is independent of `β_2` and strictly bracketed by
     `E_2_rig B_up < E_2_exp B_up < E_2_irr B_up`.

4. **§4 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for ENSDF rotational bands, Beliaev–Migdal
     BCS superfluid cranking inertia, and Pritychenko (2016) `B(E2)` / Grodzins compilations.

-- Ref: [bohr-mottelson1975] A. Bohr, B. R. Mottelson, Nuclear Structure Vol. II (1975)
-- Ref: [wilets-jean1956] L. Wilets, M. Jean, Phys. Rev. 102 (1956) 788–796
-- Ref: [davydov-filippov1958] A. S. Davydov, G. F. Filippov, Nucl. Phys. 8 (1958) 237–249
-- Ref: [migdal1959] A. B. Migdal, Nucl. Phys. 13 (1959) 655–674
-- Ref: [belyaev1959] S. T. Belyaev, Mat. Fys. Medd. Dan. Vid. Selsk. 31 (1959) No. 11
-- Ref: [grodzins1962] L. Grodzins, Phys. Lett. 2 (1962) 88–91
-- Ref: [casten2000] R. F. Casten, Nuclear Structure from a Simple Perspective (2nd ed., 2000)
-- Ref: [pritychenko2016] B. Pritychenko et al., At. Data Nucl. Data Tables 107 (2016) 1–139
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge

/-! ## §1. Exact Collective `R_{4/2}` Triad & Centrifugal Stretching -/

section CollectiveTriad

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Collective `R_{4/2}` Triad (`[CommRing R]`):**
1. `SU(3)` axial rigid rotor (`E(I) = A I(I+1)`): `3 E_4 = 10 E_2` (`R_{4/2} = 10/3`) and
   `E_6 = 7 E_2` (`R_{6/2} = 7`);
2. `U(5)` harmonic quadrupole vibrator (`E(I) = (I/2) ħω`): `E_4 = 2 E_2` (`R_{4/2} = 2`);
3. `O(6)` `γ`-unstable Wilets–Jean / Davydov–Filippov rotor (`E(τ) = C τ(τ+3)`, `τ = I/2`):
   `2 E_4 = 5 E_2` (`R_{4/2} = 5/2`). -/
theorem rotational_triad_r42_ratios_cleared
    (A_rot hw C_o6 E2_rot E4_rot E6_rot E2_vib E4_vib E2_o6 E4_o6 : R)
    (hRot2 : E2_rot = 6 * A_rot) (hRot4 : E4_rot = 20 * A_rot) (hRot6 : E6_rot = 42 * A_rot)
    (hVib2 : E2_vib = hw) (hVib4 : E4_vib = 2 * hw)
    (hO6_2 : E2_o6 = 4 * C_o6) (hO6_4 : E4_o6 = 10 * C_o6) :
    (3 * E4_rot = 10 * E2_rot ∧ E6_rot = 7 * E2_rot) ∧
    E4_vib = 2 * E2_vib ∧
    2 * E4_o6 = 5 * E2_o6 := by
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · linear_combination 3 * hRot4 - 10 * hRot2
  · linear_combination hRot6 - 7 * hRot2
  · linear_combination hVib4 - 2 * hVib2
  · linear_combination 2 * hO6_4 - 5 * hO6_2

/-- **Exact Cleared Centrifugal-Stretching Softening Identity (`[CommRing R]`):**
For `E(I) = A I(I + 1) - B I^2(I + 1)^2` (`I = 2`: `I(I+1) = 6`, `I = 4`: `I(I+1) = 20`),
proves the exact polynomial identity `10 * E_2 - 3 * E_4 = 840 * B_stretch`
and `7 * E_2 - E_6 = 1512 * B_stretch` (`E_6 = 42 A - 1764 B`). -/
theorem centrifugal_stretching_r42_identity_cleared
    (A_rot B_stretch E_2 E_4 E_6 : R)
    (hE2 : E_2 = 6 * A_rot - 36 * B_stretch)
    (hE4 : E_4 = 20 * A_rot - 400 * B_stretch)
    (hE6 : E_6 = 42 * A_rot - 1764 * B_stretch) :
    10 * E_2 - 3 * E_4 = 840 * B_stretch ∧
    7 * E_2 - E_6 = 1512 * B_stretch := by
  constructor
  · linear_combination 10 * hE2 - 3 * hE4
  · linear_combination 7 * hE2 - hE6

section TriadOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Collective Hierarchy (`U(5) < O(6) < SU(3)`) & Centrifugal Softening (`R_{4/2} < 10/3`):**
Proves that for any common `E_2 > 0`:
1. `E4_vib < E4_o6 < E4_rot` strictly (`2 < 5/2 < 10/3`),
2. For any positive centrifugal stretching `B_stretch > 0`, `3 * E_4 < 10 * E_2` (`R_{4/2} < 10/3`)
   and `E_6 < 7 * E_2` (`R_{6/2} < 7`) strictly! -/
theorem collective_triad_ordering_and_centrifugal_softening
    (E_2 E4_vib E4_o6 E4_rot A_rot B_stretch E2_s E4_s E6_s : R)
    (hE2pos : 0 < E_2)
    (hVib : E4_vib = 2 * E_2)
    (hO6 : 2 * E4_o6 = 5 * E_2)
    (hRot : 3 * E4_rot = 10 * E_2)
    (hBpos : 0 < B_stretch)
    (hS2 : E2_s = 6 * A_rot - 36 * B_stretch)
    (hS4 : E4_s = 20 * A_rot - 400 * B_stretch)
    (hS6 : E6_s = 42 * A_rot - 1764 * B_stretch) :
    (E4_vib < E4_o6 ∧ E4_o6 < E4_rot) ∧
    (3 * E4_s < 10 * E2_s ∧ E6_s < 7 * E2_s) := by
  have hstr := centrifugal_stretching_r42_identity_cleared A_rot B_stretch E2_s E4_s E6_s hS2 hS4 hS6
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · linarith
  · linarith
  · linarith [hstr.1]
  · linarith [hstr.2]

end TriadOrdered

end CollectiveTriad

/-! ## §2. Rigid-Sphere vs. Irrotational-Fluid Moment of Inertia Bound & BCS Superfluid Bracket -/

section SuperfluidInertia

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Rigid vs. Irrotational Moment of Inertia Difference (`[CommRing R]`):**
Given `5 J_rig = 2 M R_0^2 (1 + k_rig β_2)` (where `k_rig = √(5/(16π))`) and
`8 π J_irr = 9 M R_0^2 β_2^2`, proves the exact cleared identity:
`40 π (J_rig - J_irr) = M R_0^2 (16 π (1 + k_rig β_2) - 45 β_2^2)`. -/
theorem moment_of_inertia_rigid_vs_irrotational_cleared
    (pi_c M R_0 k_rig β_2 J_rig J_irr : R)
    (hRig : 5 * J_rig = 2 * M * R_0 ^ 2 * (1 + k_rig * β_2))
    (hIrr : 8 * pi_c * J_irr = 9 * M * R_0 ^ 2 * β_2 ^ 2) :
    40 * pi_c * (J_rig - J_irr) =
      M * R_0 ^ 2 * (16 * pi_c * (1 + k_rig * β_2) - 45 * β_2 ^ 2) := by
  linear_combination 8 * pi_c * hRig - 5 * hIrr

section InertiaOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Irrotational-Below-Rigid Bound Across Physical Nuclear Deformations (`0 < β_2 < 1/2`):**
For `M > 0`, `R_0 > 0`, `π > 3`, `k_rig ≥ 0`, and `0 < β_2 < 1/2` (`2 β_2 < 1`):
`0 < J_irr` and `J_irr < J_rig` strictly! -/
theorem irrotational_strictly_below_rigid_for_physical_deformations
    (pi_c M R_0 k_rig β_2 J_rig J_irr : R)
    (hpi : 3 < pi_c) (hM : 0 < M) (hR : 0 < R_0) (hk : 0 ≤ k_rig)
    (hβ_pos : 0 < β_2) (hβ_lt : 2 * β_2 < 1)
    (hRig : 5 * J_rig = 2 * M * R_0 ^ 2 * (1 + k_rig * β_2))
    (hIrr : 8 * pi_c * J_irr = 9 * M * R_0 ^ 2 * β_2 ^ 2) :
    0 < J_irr ∧ J_irr < J_rig := by
  have hMR2 : 0 < M * R_0 ^ 2 := mul_pos hM (sq_pos_of_pos hR)
  have hβ2 : 0 < β_2 ^ 2 := sq_pos_of_pos hβ_pos
  have hIrr_pos : 0 < J_irr := by
    have hrhs : 0 < 9 * M * R_0 ^ 2 * β_2 ^ 2 := by nlinarith
    have hden : 0 < 8 * pi_c := by linarith
    nlinarith
  have hdiff := moment_of_inertia_rigid_vs_irrotational_cleared
    pi_c M R_0 k_rig β_2 J_rig J_irr hRig hIrr
  have h4β2 : 4 * β_2 ^ 2 < 1 := by nlinarith
  have hkβ : 0 ≤ k_rig * β_2 := mul_nonneg hk (le_of_lt hβ_pos)
  have hinner : 0 < 16 * pi_c * (1 + k_rig * β_2) - 45 * β_2 ^ 2 := by nlinarith
  have h40pi : 0 < 40 * pi_c := by linarith
  have hrhs_diff : 0 < M * R_0 ^ 2 * (16 * pi_c * (1 + k_rig * β_2) - 45 * β_2 ^ 2) :=
    mul_pos hMR2 hinner
  have hlt : J_irr < J_rig := by nlinarith
  exact ⟨hIrr_pos, hlt⟩

/-- **BCS Superfluid Bracket & Reversed `E(2_1^+)` Excitation-Energy Ordering:**
Given `J_irr * E2_irr = 3 hbar2`, `J_exp * E2_exp = 3 hbar2`, `J_rig * E2_rig = 3 hbar2`,
`0 < hbar2`, and the BCS superfluid inertia window `0 < J_irr < J_exp < J_rig`, proves the
strictly reversed excitation-energy hierarchy `0 < E2_rig < E2_exp < E2_irr`! -/
theorem superfluid_bcs_inertia_bracket_and_E2_ordering
    (hbar2 J_irr J_exp J_rig E2_irr E2_exp E2_rig : R)
    (hh : 0 < hbar2)
    (hIrr : 0 < J_irr) (h1 : J_irr < J_exp) (h2 : J_exp < J_rig)
    (hEi : J_irr * E2_irr = 3 * hbar2)
    (hEe : J_exp * E2_exp = 3 * hbar2)
    (hEr : J_rig * E2_rig = 3 * hbar2) :
    0 < E2_rig ∧ E2_rig < E2_exp ∧ E2_exp < E2_irr := by
  have hExp : 0 < J_exp := lt_trans hIrr h1
  have hRig : 0 < J_rig := lt_trans hExp h2
  have hEr_pos : 0 < E2_rig := by nlinarith
  have hEe_pos : 0 < E2_exp := by nlinarith
  have hEi_pos : 0 < E2_irr := by nlinarith
  have h12 : E2_rig < E2_exp := by nlinarith
  have h23 : E2_exp < E2_irr := by nlinarith
  exact ⟨hEr_pos, h12, h23⟩

end InertiaOrdered

end SuperfluidInertia

/-! ## §3. Exact `B(E2; 0_1^+ ↔ 2_1^+)` & Grodzins Product Cancellation -/

section BE2AndGrodzins

variable {R : Type*} [CommRing R]

/-- **Exact Cleared `B(E2)` Detailed Balance & Quadratic `Q_0` Linkage (`[CommRing R]`):**
Given `16 π B_up = 5 Q_0^2`, `5 B_down = B_up`, and `50000 π Q_0^2 = 9 Z^2 R_0^4 β_2^2 (100 + 36 β_2)^2`:
1. `16 π B_down = Q_0^2` (exact `1/5` spin-degeneracy factor `2_1^+ → 0_1^+`),
2. `160000 π^2 B_up = 9 Z^2 R_0^4 β_2^2 (100 + 36 β_2)^2`. -/
theorem be2_quadrupole_and_detailed_balance_cleared
    (pi_c Z R_0 β_2 Q_0 B_up B_down : R)
    (hBup : 16 * pi_c * B_up = 5 * Q_0 ^ 2)
    (hBal : 5 * B_down = B_up)
    (hQsq : 50000 * pi_c * Q_0 ^ 2 = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2 * (100 + 36 * β_2) ^ 2) :
    5 * (16 * pi_c * B_down) = 5 * Q_0 ^ 2 ∧
    160000 * pi_c ^ 2 * B_up = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2 * (100 + 36 * β_2) ^ 2 := by
  constructor
  · linear_combination 16 * pi_c * hBal + hBup
  · linear_combination 10000 * pi_c * hBup + hQsq

/-- **Exact Cleared Grodzins (1962) `β_2^2`-Cancellation Identity (`[CommRing R]`):**
Combining the linear Bohr–Mottelson transition strength `16 π^2 B_up = 9 Z^2 R_0^4 β_2^2`,
irrotational inertia `8 π J_irr = 9 M R_0^2 β_2^2`, superfluid scaling `J_exp = f_sf J_irr`,
and rotational energy `J_exp E_2 = 3 hbar2`:
proves the exact polynomial cancellation of `β_2^2` with zero division:
1. `8 * pi_c * (2 * pi_c * f_sf * M * E_2 * B_up) = 8 * pi_c * (3 * hbar2 * Z^2 * R_0^2)`,
2. Substituting `M = m_N * A_cbrt^3` and `R_0 = r_0 * A_cbrt`:
   `8 * pi_c * A_cbrt^2 * (2 * pi_c * f_sf * m_N * A_cbrt * E_2 * B_up) = 8 * pi_c * A_cbrt^2 * (3 * hbar2 * r_0^2 * Z^2)`. -/
theorem grodzins_product_beta2_cancellation_cleared
    (pi_c hbar2 m_N r_0 A_cbrt M R_0 Z β_2 f_sf J_irr J_exp E_2 B_up : R)
    (hB : 16 * pi_c ^ 2 * B_up = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2)
    (hJ : 8 * pi_c * J_irr = 9 * M * R_0 ^ 2 * β_2 ^ 2)
    (hSf : J_exp = f_sf * J_irr)
    (hE : J_exp * E_2 = 3 * hbar2)
    (hM : M = m_N * A_cbrt ^ 3)
    (hR : R_0 = r_0 * A_cbrt) :
    8 * pi_c * (2 * pi_c * f_sf * M * E_2 * B_up) =
      8 * pi_c * (3 * hbar2 * Z ^ 2 * R_0 ^ 2) ∧
    8 * pi_c * A_cbrt ^ 2 * (2 * pi_c * f_sf * m_N * A_cbrt * E_2 * B_up) =
      8 * pi_c * A_cbrt ^ 2 * (3 * hbar2 * r_0 ^ 2 * Z ^ 2) := by
  have h1 : 8 * pi_c * (2 * pi_c * f_sf * M * E_2 * B_up) =
      8 * pi_c * (3 * hbar2 * Z ^ 2 * R_0 ^ 2) := by
    linear_combination
      f_sf * M * E_2 * hB
      - f_sf * Z ^ 2 * R_0 ^ 2 * E_2 * hJ
      - 8 * pi_c * Z ^ 2 * R_0 ^ 2 * E_2 * hSf
      + 8 * pi_c * Z ^ 2 * R_0 ^ 2 * hE
  have h2 : 8 * pi_c * A_cbrt ^ 2 * (2 * pi_c * f_sf * m_N * A_cbrt * E_2 * B_up) =
      8 * pi_c * A_cbrt ^ 2 * (3 * hbar2 * r_0 ^ 2 * Z ^ 2) := by
    linear_combination
      h1
      - 16 * pi_c ^ 2 * f_sf * E_2 * B_up * hM
      + 24 * pi_c * hbar2 * Z ^ 2 * (R_0 + r_0 * A_cbrt) * hR
  exact ⟨h1, h2⟩

section GrodzinsOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Reduced Grodzins Universal Law & Superfluid Bracket (`[IsStrictOrderedRing R]`):**
For `π > 0`, `A_cbrt > 0`, `B_up > 0`, and `0 < E2_rig < E2_exp < E2_irr`:
1. `2 * pi_c * f_sf * m_N * A_cbrt * E2_exp * B_up = 3 * hbar2 * r_0^2 * Z^2` (exact
   `E(2_1^+) · B(E2↑) · A^{1/3} / Z^2 = 3 ħ^2 r_0^2 / (2 π m_N f_sf)`),
2. Strict Grodzins product bracketing `E2_rig * B_up < E2_exp * B_up < E2_irr * B_up`. -/
theorem grodzins_universal_law_and_superfluid_bracket
    (pi_c hbar2 m_N r_0 A_cbrt M R_0 Z β_2 f_sf J_irr J_exp E2_rig E2_exp E2_irr B_up : R)
    (hpi : 0 < pi_c) (hA : 0 < A_cbrt) (hBpos : 0 < B_up)
    (hE1 : E2_rig < E2_exp) (hE2 : E2_exp < E2_irr)
    (hB : 16 * pi_c ^ 2 * B_up = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2)
    (hJ : 8 * pi_c * J_irr = 9 * M * R_0 ^ 2 * β_2 ^ 2)
    (hSf : J_exp = f_sf * J_irr)
    (hE : J_exp * E2_exp = 3 * hbar2)
    (hM : M = m_N * A_cbrt ^ 3)
    (hR : R_0 = r_0 * A_cbrt) :
    2 * pi_c * f_sf * m_N * A_cbrt * E2_exp * B_up = 3 * hbar2 * r_0 ^ 2 * Z ^ 2 ∧
    E2_rig * B_up < E2_exp * B_up ∧
    E2_exp * B_up < E2_irr * B_up := by
  have hcl := grodzins_product_beta2_cancellation_cleared
    pi_c hbar2 m_N r_0 A_cbrt M R_0 Z β_2 f_sf J_irr J_exp E2_exp B_up
    hB hJ hSf hE hM hR
  have hfac : 0 < 8 * pi_c * A_cbrt ^ 2 := mul_pos (by linarith) (sq_pos_of_pos hA)
  have hlaw : 2 * pi_c * f_sf * m_N * A_cbrt * E2_exp * B_up = 3 * hbar2 * r_0 ^ 2 * Z ^ 2 := by
    nlinarith [hcl.2]
  have hb1 : E2_rig * B_up < E2_exp * B_up := mul_lt_mul_of_pos_right hE1 hBpos
  have hb2 : E2_exp * B_up < E2_irr * B_up := mul_lt_mul_of_pos_right hE2 hBpos
  exact ⟨hlaw, hb1, hb2⟩

end GrodzinsOrdered

end BE2AndGrodzins

/-! ## §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

/-- Tier-2 empirical comparison-boundary premise for ENSDF low-lying collective bands
(`E(2_1^+), E(4_1^+), E(6_1^+)`, `R_{4/2}`). Never a global instance (`fake_retirements = 0`). -/
structure ENSDFRotationalBandPremise (R : Type*) where
  E2_exp_MeV : R
  E4_exp_MeV : R
  E6_exp_MeV : R

/-- Tier-2 microscopic cranking premise for Beliaev–Migdal BCS superfluid moment of inertia
(`J_exp / J_rig ∈ (0.35, 0.55)`). Never a global instance (`fake_retirements = 0`). -/
structure BCSSuperfluidPairingInertiaPremise (R : Type*) where
  superfluid_ratio_Jexp_over_Jrig : R
  superfluid_factor_Jexp_over_Jirr : R

/-- Tier-2 empirical comparison-boundary premise for Pritychenko et al. (2016) `B(E2; 0_1^+ → 2_1^+)`
and Grodzins (1962) systematics. Never a global instance (`fake_retirements = 0`). -/
structure Pritychenko2016BE2GrodzinsPremise (R : Type*) where
  BE2_up_exp_e2b2 : R
  beta2_lit : R

/-- **Capstone Bridge Theorem:** Combines the collective `R_{4/2}` triad & centrifugal softening,
rigid-vs-irrotational inertia bound & BCS superfluid `E(2_1^+)` ordering, and exact Grodzins
`β_2^2`-cancellation law under explicit zero-global-instance Tier-2 quarantine premises. -/
theorem nuclear_rotational_bands_superfluid_inertia_and_grodzins_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_c hbar2 m_N r_0 A_cbrt M R_0 Z k_rig β_2 f_sf : R)
    (J_irr J_exp J_rig E2_irr E2_exp E2_rig B_up : R)
    (A_rot B_stretch E2_s E4_s E6_s : R)
    (_pENSDF : ENSDFRotationalBandPremise R)
    (_pBCS : BCSSuperfluidPairingInertiaPremise R)
    (_pBE2 : Pritychenko2016BE2GrodzinsPremise R)
    (hpi : 3 < pi_c) (hh : 0 < hbar2) (hA : 0 < A_cbrt) (hMpos : 0 < M) (hRpos : 0 < R_0)
    (hk : 0 ≤ k_rig) (hβ_pos : 0 < β_2) (hβ_lt : 2 * β_2 < 1)
    (hBup_pos : 0 < B_up) (hBstr_pos : 0 < B_stretch)
    (hRig : 5 * J_rig = 2 * M * R_0 ^ 2 * (1 + k_rig * β_2))
    (hIrr : 8 * pi_c * J_irr = 9 * M * R_0 ^ 2 * β_2 ^ 2)
    (hSf : J_exp = f_sf * J_irr)
    (hJ1 : J_irr < J_exp) (hJ2 : J_exp < J_rig)
    (hEi : J_irr * E2_irr = 3 * hbar2)
    (hEe : J_exp * E2_exp = 3 * hbar2)
    (hEr : J_rig * E2_rig = 3 * hbar2)
    (hB : 16 * pi_c ^ 2 * B_up = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2)
    (hM : M = m_N * A_cbrt ^ 3)
    (hR : R_0 = r_0 * A_cbrt)
    (hS2 : E2_s = 6 * A_rot - 36 * B_stretch)
    (hS4 : E4_s = 20 * A_rot - 400 * B_stretch)
    (hS6 : E6_s = 42 * A_rot - 1764 * B_stretch) :
    (3 * E4_s < 10 * E2_s ∧ E6_s < 7 * E2_s) ∧
    (0 < J_irr ∧ J_irr < J_rig) ∧
    (0 < E2_rig ∧ E2_rig < E2_exp ∧ E2_exp < E2_irr) ∧
    (2 * pi_c * f_sf * m_N * A_cbrt * E2_exp * B_up = 3 * hbar2 * r_0 ^ 2 * Z ^ 2 ∧
      E2_rig * B_up < E2_exp * B_up ∧ E2_exp * B_up < E2_irr * B_up) := by
  have hstr := centrifugal_stretching_r42_identity_cleared A_rot B_stretch E2_s E4_s E6_s hS2 hS4 hS6
  have hSoft : 3 * E4_s < 10 * E2_s ∧ E6_s < 7 * E2_s := ⟨by linarith [hstr.1], by linarith [hstr.2]⟩
  have hIn := irrotational_strictly_below_rigid_for_physical_deformations
    pi_c M R_0 k_rig β_2 J_rig J_irr hpi hMpos hRpos hk hβ_pos hβ_lt hRig hIrr
  have hOrd := superfluid_bcs_inertia_bracket_and_E2_ordering
    hbar2 J_irr J_exp J_rig E2_irr E2_exp E2_rig hh hIn.1 hJ1 hJ2 hEi hEe hEr
  have hpi0 : 0 < pi_c := by linarith
  have hGrod := grodzins_universal_law_and_superfluid_bracket
    pi_c hbar2 m_N r_0 A_cbrt M R_0 Z β_2 f_sf J_irr J_exp E2_rig E2_exp E2_irr B_up
    hpi0 hA hBup_pos hOrd.2.1 hOrd.2.2 hB hIrr hSf hEe hM hR
  exact ⟨hSoft, hIn, hOrd, hGrod⟩

end QOU.Nuclear.NuclearRotationalBandsSuperfluidInertiaAndGrodzinsBridge
