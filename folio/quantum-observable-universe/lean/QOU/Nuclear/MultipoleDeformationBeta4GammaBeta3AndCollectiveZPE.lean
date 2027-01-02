/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Pure Stage-T2 Multi-Multipole Nuclear Deformation (`β_2, β_4, β_3, γ`)
and Collective Rotational–Vibrational Zero-Point Energy Identities

**Status (owner card 2027-01-01, "Do both").** Not derived from QOU; comparison only.
The probe this file backs builds its shell table with a Strutinsky smoothing of order 4 and
width 6/5 ħω₀, which QOU does not derive. Under the owner ruling of 2026-12-15 ("No standard
fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless
QOU itself drives it") no derivation may cite this module, its probe, its witness or its
audit page. The theorems below are true algebra; any "zero fit" reading of the numbers they
are attached to is withdrawn.

Pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ` formalization
(zero `ℝ`/`ℂ`/`ℚ` imports, zero division-ring typeclasses, zero `Matrix`,
zero `Classical` imports, zero `noncomputable`, standard kernel foundations only) backing
`computations/nuclear/target5_multipole_beta4_gamma_beta3_probe.py`:

## Contents

1. **Exact Rayleigh–Bohr–Wheeler Multi-Multipole Surface & Coulomb Stiffness (§1):**
   - Exact cleared surface stiffness `2 * (2L + 1) * c_L^S = (L - 1) * (L + 2)` giving
     `c_2^S = 2/5`, `c_3^S = 5/7`, `c_4^S = 9/9 = 1` with strict hierarchy `0 < c_2^S < c_3^S < c_4^S`.
   - Exact cleared Coulomb stiffness relative to `E_C^0 = (3/5) Z^2 e^2 / R_0`
     (`(2L + 1)^2 * c_L^{C,rel} = 5 * (L - 1)`: `1/5`, `10/49`, `5/27`) and relative to the bare
     unit `Z^2 e^2 / R_0` (`(2L + 1)^2 * c_L^{C,unit} = 3 * (L - 1)`: `3/25`, `6/49`, `1/9`),
     bridged by `5 * c_L^{C,unit} = 3 * c_L^{C,rel}`.
   - Exact fissility stability thresholds `x_2 = 1`, `x_3 = 7/4`, `x_4 = 27/10`, proving that both
     octupole (`L = 3`) and hexadecapole (`L = 4`) modes stay strictly stable at the quadrupole
     fission threshold `x = 1`.
2. **Exact Cubic Multi-Multipole Couplings `α_2^2 α_4` & `α_2 α_3^2` and Variational `β_4` (§2):**
   - Volume-conservation cubic relation `3 * c_S^{(3)} = -2 * c_V^{(3)}` explaining every exact
     3rd-order surface coefficient (`-4/105`, `-4/35`, `-8/105`).
   - Exact cleared square-completion `4 C_4 (C_4 a4^2 - F_4 a4) = (2 C_4 a4 - F_4)^2 - F_4^2`,
     proving strictly non-negative variational hexadecapole binding gain `4 C_4 ΔB_4 = F_4^2 ≥ 0`
     and strict positive prolate LDM `α_2^2 α_4` driving force (`4/35 E_S0 + 6/35 E_C0 > 0`).
   - Exact prolate quadrupole softening of the LDM octupole stiffness via `-(8/105) E_S0 α_2`
     and `-(92/735) E_C0 α_2`.
3. **Exact Triaxial `γ` Harmonic-Oscillator AM-GM Polynomial & `cos(3γ)` Cubic Invariant (§3):**
   - Cleared 3D anisotropic principal-axes product over any `[CommRing R]`:
     `(1 + q_0) * ((2 - q_0)^2 - 3 * q_2^2) = 4 - 3 * (q_0^2 + q_2^2) + (q_0^3 - 3 * q_0 * q_2^2)`.
   - Exact polar invariants `q_0^2 + q_2^2 = a^2` and `q_0^3 - 3 q_0 q_2^2 = a^3 (4 c_γ^3 - 3 c_γ)`,
     exact vanishing of the cubic invariant at maximal triaxiality `γ = 30°` (`4 c_γ^2 = 3`), and
     strict prolate > triaxial > oblate liquid-drop ordering from `-(4/105)(E_S0 + E_C0) a^3 cos(3γ)`.
4. **Collective Rotational–Vibrational Zero-Point Energy & Mirror Symmetry (§4):**
   - Two-sided inertia bound `E_rot,rig ≤ E_rot(I) ≤ E_rot,irr` whenever `0 < I_irr ≤ I ≤ I_rig`.
   - Irrotational-to-rigid ratio `4 I_irr = 9 α_2^2 I_rig`, collective factor `f_irr ∈ [0, 1)`,
     rational Bohr–Mottelson vibrational-to-rotational crossover `f_rot = E_def / (E_def + hw_2)`,
     exact `A^{2/3}` cancellation in the Rayleigh quadrupole phonon `3 m_N r_0^2 A (hw_2)^2 = 4 (ħc)^2 a_S0 (1 - x)`,
     and exact strong mirror symmetry under `Z ↔ N`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.MultipoleDeformationBeta4GammaBeta3AndCollectiveZPE

/-! ## §1. Exact Rayleigh–Bohr–Wheeler Multi-Multipole Surface & Coulomb Stiffness -/

section MultipoleStiffnessRing

variable {R : Type*} [CommRing R]

/-- **Cleared Rayleigh surface stiffness law `2 * (2L + 1) * c_L^S = (L - 1) * (L + 2)`**
evaluated at `L = 2, 3, 4`: `5 * c2 = 2`, `7 * c3 = 5`, `9 * c4 = 9` (i.e. `c_2^S = 2/5`,
`c_3^S = 5/7`, `c_4^S = 9/9 = 1`). -/
theorem rayleigh_surface_stiffness_L234_cleared (c2 c3 c4 : R)
    (h2 : 2 * (2 * 2 + 1) * c2 = (2 - 1) * (2 + 2))
    (h3 : 2 * (2 * 3 + 1) * c3 = (3 - 1) * (3 + 2))
    (h4 : 2 * (2 * 4 + 1) * c4 = (4 - 1) * (4 + 2)) :
    10 * c2 = 4 ∧ 14 * c3 = 10 ∧ 18 * c4 = 18 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination h2
  · linear_combination h3
  · linear_combination h4

/-- **Cleared Bohr–Wheeler Coulomb multipole bridge `5 * c_L^{C,unit} = 3 * c_L^{C,rel}`:**
Because `E_C^0 = (3/5) Z^2 e^2 / R_0`, the relative Coulomb coefficient `(2L+1)^2 * c_rel = 5*(L-1)`
and the bare-unit coefficient `(2L+1)^2 * c_unit = 3*(L-1)` satisfy
`(2L + 1)^2 * (5 * c_unit - 3 * c_rel) = 0` identically for every multipole `L` over any `[CommRing R]`. -/
theorem bohr_wheeler_coulomb_unit_rel_bridge (l_val c_rel c_unit : R)
    (hrel : (2 * l_val + 1) ^ 2 * c_rel = 5 * (l_val - 1))
    (hunit : (2 * l_val + 1) ^ 2 * c_unit = 3 * (l_val - 1)) :
    (2 * l_val + 1) ^ 2 * (5 * c_unit) = (2 * l_val + 1) ^ 2 * (3 * c_rel) := by
  linear_combination 5 * hunit - 3 * hrel

/-- **Exact cleared Coulomb multipole coefficients at `L = 2, 3, 4`:**
Relative to `E_C^0`: `25 * c2 = 5`, `49 * c3 = 10`, `81 * c4 = 15` (`1/5`, `10/49`, `5/27`);
relative to `Z^2 e^2 / R_0`: `25 * u2 = 3`, `49 * u3 = 6`, `81 * u4 = 9` (`3/25`, `6/49`, `1/9`). -/
theorem bohr_wheeler_coulomb_L234_cleared (c2 c3 c4 u2 u3 u4 : R)
    (hr2 : (2 * (2 : R) + 1) ^ 2 * c2 = 5 * (2 - 1))
    (hr3 : (2 * (3 : R) + 1) ^ 2 * c3 = 5 * (3 - 1))
    (hr4 : (2 * (4 : R) + 1) ^ 2 * c4 = 5 * (4 - 1))
    (hu2 : (2 * (2 : R) + 1) ^ 2 * u2 = 3 * (2 - 1))
    (hu3 : (2 * (3 : R) + 1) ^ 2 * u3 = 3 * (3 - 1))
    (hu4 : (2 * (4 : R) + 1) ^ 2 * u4 = 3 * (4 - 1)) :
    (25 * c2 = 5 ∧ 49 * c3 = 10 ∧ 81 * c4 = 15) ∧
    (25 * u2 = 3 ∧ 49 * u3 = 6 ∧ 81 * u4 = 9) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩
  · linear_combination hr2
  · linear_combination hr3
  · linear_combination hr4
  · linear_combination hu2
  · linear_combination hu3
  · linear_combination hu4

/-- **Cleared quadratic liquid-drop stability expressions for `L = 2, 3, 4` in terms of fissility `x`:**
With `E_C^0 = 2 * x * E_S^0`, the total quadratic restoring stiffness `Δ_L = E_S^0 c_L^S - E_C^0 c_L^{C,rel}`
satisfies:
- `5 * Δ_2 = 2 * E_S^0 * (1 - x)` (fission instability at `x = 1`),
- `49 * Δ_3 = 5 * E_S^0 * (7 - 4 * x)` (octupole threshold `x = 7/4`),
- `27 * Δ_4 = E_S^0 * (27 - 10 * x)` (hexadecapole threshold `x = 27/10`). -/
theorem bohr_wheeler_multipole_fissility_cleared
    (e_s0 e_c0 x c2s c3s c4s c2c c3c c4c : R)
    (hfiss : e_c0 = 2 * x * e_s0)
    (h2s : 5 * c2s = 2) (h3s : 7 * c3s = 5) (h4s : c4s = 1)
    (h2c : 5 * c2c = 1) (h3c : 49 * c3c = 10) (h4c : 27 * c4c = 5) :
    5 * (e_s0 * c2s - e_c0 * c2c) = 2 * e_s0 * (1 - x) ∧
    49 * (e_s0 * c3s - e_c0 * c3c) = 5 * e_s0 * (7 - 4 * x) ∧
    27 * (e_s0 * c4s - e_c0 * c4c) = e_s0 * (27 - 10 * x) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination e_s0 * h2s - e_c0 * h2c - hfiss
  · linear_combination 7 * e_s0 * h3s - e_c0 * h3c - 10 * hfiss
  · linear_combination 27 * e_s0 * h4s - e_c0 * h4c - 5 * hfiss

end MultipoleStiffnessRing

section MultipoleStiffnessOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Rayleigh surface-stiffness hierarchy `0 < c_2^S < c_3^S < c_4^S`:**
Hexadecapole (`1`) is strictly stiffer than octupole (`5/7`), which is strictly stiffer than
quadrupole (`2/5`). -/
theorem rayleigh_surface_stiffness_strict_hierarchy (c2 c3 c4 : R)
    (h2 : 5 * c2 = 2) (h3 : 7 * c3 = 5) (h4 : c4 = 1) :
    0 < c2 ∧ c2 < c3 ∧ c3 < c4 := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- **Strict octupole & hexadecapole stability up to and including the quadrupole fission threshold `x = 1`:**
Whenever `E_S^0 > 0` and `x ≤ 1`, both `Δ_3 = E_S^0 c_3^S - E_C^0 c_3^{C,rel} > 0` and
`Δ_4 = E_S^0 c_4^S - E_C^0 c_4^{C,rel} > 0` remain strictly positive. -/
theorem octupole_hexadecapole_stable_at_quadrupole_fission
    (e_s0 e_c0 x c3s c4s c3c c4c : R)
    (hes : 0 < e_s0) (hx : x ≤ 1)
    (hfiss : e_c0 = 2 * x * e_s0)
    (h3s : 7 * c3s = 5) (h4s : c4s = 1)
    (h3c : 49 * c3c = 10) (h4c : 27 * c4c = 5) :
    0 < e_s0 * c3s - e_c0 * c3c ∧ 0 < e_s0 * c4s - e_c0 * c4c := by
  have h3 : 49 * (e_s0 * c3s - e_c0 * c3c) = 5 * e_s0 * (7 - 4 * x) := by
    linear_combination 7 * e_s0 * h3s - e_c0 * h3c - 10 * hfiss
  have h4 : 27 * (e_s0 * c4s - e_c0 * c4c) = e_s0 * (27 - 10 * x) := by
    linear_combination 27 * e_s0 * h4s - e_c0 * h4c - 5 * hfiss
  have h7 : 0 < 7 - 4 * x := by linarith
  have h27 : 0 < 27 - 10 * x := by linarith
  have hp3 : 0 < 5 * e_s0 * (7 - 4 * x) := by positivity
  have hp4 : 0 < e_s0 * (27 - 10 * x) := by positivity
  constructor <;> linarith

end MultipoleStiffnessOrder

/-! ## §2. Exact Cubic Multi-Multipole Couplings (`α_2^2 α_4`, `α_2 α_3^2`) & Variational `β_4` -/

section CubicCouplingsAndBeta4

variable {R : Type*} [CommRing R]

/-- **Exact 3rd-order surface-from-volume proportionality `3 * c_S^{(3)} = -2 * c_V^{(3)}`:**
Because `(1 + f)^2 * (1 + (1/2) |∇f|^2 / (1 + f)^2) = (1 + f)^2 + (1/2) |∇f|^2` has zero cubic
term in `f`, every 3rd-order coefficient of `B_S` arises purely from `c_V^{-2} = (1 + 3<f^2> + <f^3>)^{-2/3}`
and equals `-2/3` times the corresponding cubic volume coefficient (`α_2^3`: `2/35 → -4/105`;
`α_2^2 α_4`: `6/35 → -4/35`; `α_2 α_3^2`: `4/35 → -8/105`). -/
theorem surface_cubic_from_volume_cleared (cv222 cv224 cv233 cs222 cs224 cs233 : R)
    (hv222 : 35 * cv222 = 2) (hv224 : 35 * cv224 = 6) (hv233 : 35 * cv233 = 4)
    (hs222 : 105 * cs222 = -4) (hs224 : 35 * cs224 = -4) (hs233 : 105 * cs233 = -8) :
    35 * (3 * cs222 + 2 * cv222) = 0 ∧
    35 * (3 * cs224 + 2 * cv224) = 0 ∧
    35 * (3 * cs233 + 2 * cv233) = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hs222 + 2 * hv222
  · linear_combination 3 * hs224 + 2 * hv224
  · linear_combination hs233 + 2 * hv233

/-- **Exact cleared variational square completion for hexadecapole `α_4` relaxation:**
Minimizing `ΔE(α_4) = C_4 * α_4^2 - F_4 * α_4` satisfies the division-free `[CommRing R]` identity
`4 * C_4 * (C_4 * α_4^2 - F_4 * α_4) = (2 * C_4 * α_4 - F_4)^2 - F_4^2`,
identifying the exact critical point `2 * C_4 * α_4^* = F_4` and binding gain `4 * C_4 * ΔB_4 = F_4^2`. -/
theorem beta4_variational_square_completion (c4 f4 a4 : R) :
    4 * c4 * (c4 * a4 ^ 2 - f4 * a4) = (2 * c4 * a4 - f4) ^ 2 - f4 ^ 2 := by
  ring

/-- **Exact cleared evaluation at the variational minimum `2 * C_4 * α_4^* = F_4`:**
At `2 * C_4 * α_4^* = F_4`, the energy reduction `ΔB_4 = -(C_4 * (α_4^*)^2 - F_4 * α_4^*)` satisfies
`4 * C_4 * ΔB_4 = F_4^2`. -/
theorem beta4_variational_minimum_gain_cleared (c4 f4 a4_star : R)
    (heq : 2 * c4 * a4_star = f4) :
    4 * c4 * (f4 * a4_star - c4 * a4_star ^ 2) = f4 ^ 2 := by
  linear_combination -(2 * c4 * a4_star - f4) * heq

end CubicCouplingsAndBeta4

section CubicCouplingsOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity of variational hexadecapole binding gain whenever `C_4 > 0` and `F_4 ≠ 0`:**
Any nonzero hexadecapole driving force (`F_4 = F_4^{mic} + F_4^{LD} ≠ 0`) on a stable drop (`C_4 > 0`)
strictly lowers the total energy (strictly increases binding `ΔB_4 > 0`). -/
theorem beta4_variational_binding_gain_pos (c4 f4 a4_star : R)
    (hc4 : 0 < c4) (hf4 : f4 ≠ 0) (heq : 2 * c4 * a4_star = f4) :
    0 < f4 * a4_star - c4 * a4_star ^ 2 := by
  have hgain := beta4_variational_minimum_gain_cleared c4 f4 a4_star heq
  have hsq : 0 < f4 ^ 2 := sq_pos_of_ne_zero hf4
  have hprod : 0 < 4 * c4 * (f4 * a4_star - c4 * a4_star ^ 2) := by rw [hgain]; exact hsq
  have h4c : 0 < 4 * c4 := by positivity
  exact pos_of_mul_pos_right hprod (le_of_lt h4c)

/-- **Strict positive prolate LDM `α_2^2 α_4` driving force:**
For any deformed liquid drop (`E_S^0 > 0`, `E_C^0 ≥ 0`, `α_2 ≠ 0`), the cleared LDM coupling
`35 * F_4^{LD} = (4 * E_S^0 + 6 * E_C^0) * α_2^2` is strictly positive, driving `α_{4,LD}^* > 0`
with zero free parameters. -/
theorem beta2_sq_beta4_ldm_driving_pos (e_s0 e_c0 a2 f4_ld : R)
    (hes : 0 < e_s0) (hec : 0 ≤ e_c0) (ha2 : a2 ≠ 0)
    (hdef : 35 * f4_ld = (4 * e_s0 + 6 * e_c0) * a2 ^ 2) :
    0 < f4_ld := by
  have ha2_sq : 0 < a2 ^ 2 := sq_pos_of_ne_zero ha2
  have hcoef : 0 < 4 * e_s0 + 6 * e_c0 := by linarith
  have hprod : 0 < (4 * e_s0 + 6 * e_c0) * a2 ^ 2 := mul_pos hcoef ha2_sq
  linarith

/-- **Strict prolate quadrupole softening of the LDM octupole stiffness (`α_2 α_3^2` coupling):**
With cleared spherical octupole stiffness `735 * C_3(0) = 525 * E_S^0 - 150 * E_C^0` and
quadrupole-coupled stiffness `735 * C_3(α_2) = (525 - 56 * α_2) * E_S^0 - (150 + 92 * α_2) * E_C^0`,
prolate quadrupole deformation (`α_2 > 0`) strictly softens the octupole restoring stiffness
`C_3(α_2) < C_3(0)`. -/
theorem octupole_prolate_softening_strict (e_s0 e_c0 a2 c3_0 c3_a2 : R)
    (hes : 0 < e_s0) (hec : 0 ≤ e_c0) (ha2 : 0 < a2)
    (h0 : 735 * c3_0 = 525 * e_s0 - 150 * e_c0)
    (ha : 735 * c3_a2 = (525 - 56 * a2) * e_s0 - (150 + 92 * a2) * e_c0) :
    c3_a2 < c3_0 := by
  have hdiff : 735 * (c3_0 - c3_a2) = (56 * e_s0 + 92 * e_c0) * a2 := by
    linear_combination h0 - ha
  have hcoef : 0 < 56 * e_s0 + 92 * e_c0 := by linarith
  have hprod : 0 < (56 * e_s0 + 92 * e_c0) * a2 := mul_pos hcoef ha2
  linarith

end CubicCouplingsOrder

/-! ## §3. Exact Triaxial `γ` Harmonic-Oscillator AM-GM Polynomial & `cos(3γ)` Invariant -/

section TriaxialInvariantsRing

variable {R : Type*} [CommRing R]

/-- **Exact cleared 3D triaxial harmonic-oscillator principal-axes product over any `[CommRing R]`:**
With `Σ_z ∝ 1 + q_0` and `Σ_{x,y} ∝ 1 - (1/2) q_0 ± (√3/2) q_2`, the cleared product
`(1 + q_0) * ((2 - q_0)^2 - 3 * q_2^2)` equals `4 - 3 * (q_0^2 + q_2^2) + (q_0^3 - 3 * q_0 * q_2^2)`
identically with zero square roots and zero division. -/
theorem triaxial_ho_principal_axes_product_cleared (q0 q2 : R) :
    (1 + q0) * ((2 - q0) ^ 2 - 3 * q2 ^ 2) =
      4 - 3 * (q0 ^ 2 + q2 ^ 2) + (q0 ^ 3 - 3 * q0 * q2 ^ 2) := by
  ring

/-- **Exact triaxial Bohr polar invariants (`q_0 = a c_γ`, `q_2 = a s_γ`, `c_γ^2 + s_γ^2 = 1`):**
1. Quadratic invariant `q_0^2 + q_2^2 = a^2` (independent of `γ`),
2. Cubic invariant `q_0^3 - 3 q_0 q_2^2 = a^3 (4 c_γ^3 - 3 c_γ)` (`= a^3 cos(3γ)`). -/
theorem triaxial_polar_invariants (a c_g s_g : R) (hcs : c_g ^ 2 + s_g ^ 2 = 1) :
    (a * c_g) ^ 2 + (a * s_g) ^ 2 = a ^ 2 ∧
    (a * c_g) ^ 3 - 3 * (a * c_g) * (a * s_g) ^ 2 = a ^ 3 * (4 * c_g ^ 3 - 3 * c_g) := by
  constructor
  · linear_combination a ^ 2 * hcs
  · linear_combination -(3 * a ^ 3 * c_g) * hcs

/-- **Exact vanishing of the cubic triaxial invariant at maximal triaxiality `γ = 30°`:**
When `4 * c_γ^2 = 3` and `c_γ^2 + s_γ^2 = 1` (`γ = 30°`), the cubic invariant `q_0^3 - 3 q_0 q_2^2`
vanishes identically (cleared `4 * (q_0^3 - 3 q_0 q_2^2) = 0`), placing `γ = 30°` (`194Pt`)
at the exact midpoint between prolate (`+a^3`) and oblate (`-a^3`). -/
theorem triaxial_max_gamma30_cubic_vanishes_cleared (a c_g s_g : R)
    (hcs : c_g ^ 2 + s_g ^ 2 = 1) (h30 : 4 * c_g ^ 2 = 3) :
    4 * ((a * c_g) ^ 3 - 3 * (a * c_g) * (a * s_g) ^ 2) = 0 := by
  have hc := (triaxial_polar_invariants a c_g s_g hcs).2
  linear_combination 4 * hc + 4 * a ^ 3 * c_g * h30

end TriaxialInvariantsRing

section TriaxialInvariantsOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict prolate > maximal triaxial > oblate liquid-drop cubic ordering:**
Because BOTH surface `B_S` and Coulomb `B_C` carry the identical `-(4/105) α_2^3 cos(3γ)` cubic term,
whenever `E_S^0 + E_C^0 > 0` and `a > 0`, the cubic energy `-(4/105) (E_S^0 + E_C^0) a^3 cos(3γ)` is
strictly lowest for prolate (`cos(3γ) = 1`), intermediate for maximal triaxial (`cos(3γ) = 0`),
and strictly highest for oblate (`cos(3γ) = -1`). -/
theorem triaxial_prolate_triaxial_oblate_cubic_ordering (e_tot a e_pro e_tri e_obl : R)
    (he : 0 < e_tot) (ha : 0 < a)
    (hpro : 105 * e_pro = -4 * e_tot * a ^ 3)
    (htri : 105 * e_tri = 0)
    (hobl : 105 * e_obl = 4 * e_tot * a ^ 3) :
    e_pro < e_tri ∧ e_tri < e_obl := by
  have ha3 : 0 < a ^ 3 := by positivity
  have hprod : 0 < 4 * e_tot * a ^ 3 := by positivity
  constructor <;> linarith

end TriaxialInvariantsOrder

/-! ## §4. Collective Rotational–Vibrational Zero-Point Energy & Mirror Symmetry -/

section CollectiveZPEAndMirror

variable {R : Type*} [CommRing R]

/-- **Exact `A^{2/3}` cancellation in the Rayleigh quadrupole surface phonon frequency:**
With cleared quadrupole stiffness `5 * C_2 = 2 * a_S0 * a23 * (1 - x)` and irrotational mass
`10 * B_2 = 3 * m_N * r0^2 * a * a23` (`a23 = A^{2/3}`), the squared phonon energy `hw_2^2`
(`B_2 * hw_2^2 = (ħc)^2 * C_2`) obeys the cleared `A^{-1/2}` scaling identity
`a23 * (3 * m_N * r0^2 * a * hw_2^2 - 4 * (ħc)^2 * a_S0 * (1 - x)) = 0`. -/
theorem rayleigh_quadrupole_phonon_a23_cancellation
    (c2 b2 a_s0 a23 x m_n r0 a hbar_c hw2_sq : R)
    (hc2 : 5 * c2 = 2 * a_s0 * a23 * (1 - x))
    (hb2 : 10 * b2 = 3 * m_n * r0 ^ 2 * a * a23)
    (hfreq : b2 * hw2_sq = hbar_c ^ 2 * c2) :
    a23 * (3 * m_n * r0 ^ 2 * a * hw2_sq) = a23 * (4 * hbar_c ^ 2 * a_s0 * (1 - x)) := by
  linear_combination 10 * hfreq - hw2_sq * hb2 + 2 * hbar_c ^ 2 * hc2

/-- **Exact strong mirror symmetry of any symmetric single-particle sum + symmetric multi-multipole deformation:**
Swapping `(Z, N) ↔ (N, Z)` preserves `f(Z) + f(N) + d(Z, N)` identically whenever `d(Z, N) = d(N, Z)`. -/
theorem multi_multipole_strong_mirror_symmetric
    (f : ℕ → R) (d : ℕ → ℕ → R) (hd : ∀ z n, d z n = d n z) (z n : ℕ) :
    f z + f n + d z n = f n + f z + d n z := by
  rw [hd z n]
  ring

end CollectiveZPEAndMirror

section CollectiveZPEOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict two-sided inertia bound on collective rotational zero-point energy:**
For `J_sq = <J_⊥^2> > 0` and `0 < I_irr ≤ I ≤ I_rig`, the rotational zero-point energy
`2 * I * E_rot = J_sq` is bounded strictly between the rigid-body and irrotational limits:
`E_rot,rig ≤ E_rot ≤ E_rot,irr`. -/
theorem rotational_zpe_rigid_irrotational_bounds
    (j_sq i_irr i_eff i_rig e_irr e_eff e_rig : R)
    (hj : 0 < j_sq) (hirr : 0 < i_irr) (hle1 : i_irr ≤ i_eff) (hle2 : i_eff ≤ i_rig)
    (he_irr : 2 * i_irr * e_irr = j_sq)
    (he_eff : 2 * i_eff * e_eff = j_sq)
    (he_rig : 2 * i_rig * e_rig = j_sq) :
    e_rig ≤ e_eff ∧ e_eff ≤ e_irr := by
  have hi_eff_pos : 0 < i_eff := lt_of_lt_of_le hirr hle1
  have hi_rig_pos : 0 < i_rig := lt_of_lt_of_le hi_eff_pos hle2
  have he_eff_pos : 0 < e_eff := by
    have h2 : 0 < 2 * i_eff := by positivity
    exact pos_of_mul_pos_right (by rw [he_eff]; exact hj) (le_of_lt h2)
  have he_rig_pos : 0 < e_rig := by
    have h2 : 0 < 2 * i_rig := by positivity
    exact pos_of_mul_pos_right (by rw [he_rig]; exact hj) (le_of_lt h2)
  constructor
  · have hd : 2 * i_eff * (e_eff - e_rig) = 2 * (i_rig - i_eff) * e_rig := by
      linear_combination he_eff - he_rig
    have hrhs : 0 ≤ 2 * (i_rig - i_eff) * e_rig := by
      have hsub : 0 ≤ i_rig - i_eff := sub_nonneg.mpr hle2
      positivity
    have hlhs : 0 ≤ 2 * i_eff * (e_eff - e_rig) := by rw [hd]; exact hrhs
    have h2 : 0 < 2 * i_eff := by positivity
    have hge : 0 ≤ e_eff - e_rig := nonneg_of_mul_nonneg_right hlhs h2
    linarith
  · have hd : 2 * i_irr * (e_irr - e_eff) = 2 * (i_eff - i_irr) * e_eff := by
      linear_combination he_irr - he_eff
    have hrhs : 0 ≤ 2 * (i_eff - i_irr) * e_eff := by
      have hsub : 0 ≤ i_eff - i_irr := sub_nonneg.mpr hle1
      positivity
    have hlhs : 0 ≤ 2 * i_irr * (e_irr - e_eff) := by rw [hd]; exact hrhs
    have h2 : 0 < 2 * i_irr := by positivity
    have hge : 0 ≤ e_irr - e_eff := nonneg_of_mul_nonneg_right hlhs h2
    linarith

/-- **Strict physical inertia ordering `0 ≤ I_irr < I_rig` and collective factor bounds `0 ≤ f_irr < 1`:**
With exact hydrodynamic ratio `4 * I_irr = 9 * a_2^2 * I_rig`, whenever `I_rig > 0` and
`9 * a_2^2 < 4` (`|a_2| < 2/3`), we have `0 ≤ I_irr < I_rig`, and the collective interpolation
factor `(I_rig + I_irr) * f_irr = I_irr` satisfies `0 ≤ f_irr < 1`. -/
theorem irrotational_to_rigid_ratio_and_factor_bounds
    (i_irr i_rig a2 f_irr : R)
    (hrig : 0 < i_rig) (hdef_b : 9 * a2 ^ 2 < 4)
    (hratio : 4 * i_irr = 9 * a2 ^ 2 * i_rig)
    (hf : (i_rig + i_irr) * f_irr = i_irr) :
    0 ≤ i_irr ∧ i_irr < i_rig ∧ 0 ≤ f_irr ∧ f_irr < 1 := by
  have ha2_nn : 0 ≤ a2 ^ 2 := sq_nonneg a2
  have hirr_nn : 0 ≤ i_irr := by
    have hp : 0 ≤ 9 * a2 ^ 2 * i_rig := by positivity
    linarith
  have hirr_lt : i_irr < i_rig := by
    have hsub : 0 < (4 - 9 * a2 ^ 2) * i_rig := by
      have h4 : 0 < 4 - 9 * a2 ^ 2 := by linarith
      positivity
    have hd : 4 * (i_rig - i_irr) = (4 - 9 * a2 ^ 2) * i_rig := by
      linear_combination -hratio
    linarith
  have hsum_pos : 0 < i_rig + i_irr := by linarith
  have hf_nn : 0 ≤ f_irr := nonneg_of_mul_nonneg_right (by rw [hf]; exact hirr_nn) hsum_pos
  have hf_lt : f_irr < 1 := by
    have hd : (i_rig + i_irr) * (1 - f_irr) = i_rig := by
      linear_combination -hf
    have hpos : 0 < (i_rig + i_irr) * (1 - f_irr) := by rw [hd]; exact hrig
    have h1 : 0 < 1 - f_irr := pos_of_mul_pos_right hpos (le_of_lt hsum_pos)
    linarith
  exact ⟨hirr_nn, hirr_lt, hf_nn, hf_lt⟩

/-- **Exact Bohr–Mottelson rational vibrational-to-rotational crossover bounds:**
For any `E_def ≥ 0` and `hw_2 > 0`, the cleared crossover `(E_def + hw_2) * f_rot = E_def` satisfies:
1. `0 ≤ f_rot < 1`,
2. Exact spherical limit: `E_def = 0 → f_rot = 0`,
3. Rotor dominance (`2 * f_rot > 1`) iff `E_def > hw_2`. -/
theorem vibrational_to_rotational_crossover_bounds (e_def hw2 f_rot : R)
    (he : 0 ≤ e_def) (hhw : 0 < hw2) (hf : (e_def + hw2) * f_rot = e_def) :
    (0 ≤ f_rot ∧ f_rot < 1) ∧
    (e_def = 0 → f_rot = 0) ∧
    (1 < 2 * f_rot ↔ hw2 < e_def) := by
  have hsum : 0 < e_def + hw2 := by linarith
  have hf_nn : 0 ≤ f_rot := nonneg_of_mul_nonneg_right (by rw [hf]; exact he) hsum
  have hf_lt : f_rot < 1 := by
    have hd : (e_def + hw2) * (1 - f_rot) = hw2 := by linear_combination -hf
    have hpos : 0 < 1 - f_rot := pos_of_mul_pos_right (by rw [hd]; exact hhw) (le_of_lt hsum)
    linarith
  refine ⟨⟨hf_nn, hf_lt⟩, ?_, ?_⟩
  · intro hz
    have h0 : (e_def + hw2) * f_rot = 0 := by rw [hf, hz]
    rcases mul_eq_zero.mp h0 with hbad | hres
    · linarith
    · exact hres
  · have h2f : (e_def + hw2) * (2 * f_rot - 1) = e_def - hw2 := by
      linear_combination 2 * hf
    constructor
    · intro hgt
      have hpos : 0 < (e_def + hw2) * (2 * f_rot - 1) := by
        have h1 : 0 < 2 * f_rot - 1 := by linarith
        positivity
      rw [h2f] at hpos
      linarith
    · intro hgt
      have hpos : 0 < (e_def + hw2) * (2 * f_rot - 1) := by rw [h2f]; linarith
      have h1 : 0 < 2 * f_rot - 1 := pos_of_mul_pos_right hpos (le_of_lt hsum)
      linarith

end CollectiveZPEOrder

end QOU.Nuclear.MultipoleDeformationBeta4GammaBeta3AndCollectiveZPE
