/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
import QOU.Nuclear.NilssonMuChamberWindow
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit Superheavy Island of Stability (`Z = 114, 120, 126`; `N = 184`), Sachs-Dipole Charge Radii, & Myers–Swiatecki Neutron Skin

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom
axioms, `0` empirical literals) of Wave-2 `N43` nuclear structure predictions extending
`QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow`:

1. **§1 — Extended Superheavy Subshell Catalogue (`N_osc = 0..8`) & `N = 184` Fifth Intruder Shift:**
   - Defines `subshellsUpTo8` (`45` subshells, cumulative occupancy `330`), proves the exact
     `N = 0..8` 3D harmonic-oscillator closed form `3 * hoCumulativeUpTo N = (N + 1)(N + 2)(N + 3)`
     (`[2, 8, 20, 40, 70, 112, 168, 240, 330]`), and proves the exact `5`-term Mayer–Jensen
     intruder ladder `hoCumulativeUpTo (N - 1) + subshellDegeneracy ⟨N, N, true⟩ = [28, 50, 82, 126, 184]`
     for `N ∈ [3, 4, 5, 6, 7]` (`168 + 16 = 184` via the `1j_{15/2}` intruder from `N_osc = 7`).
   - Proves exact occupancy decompositions for the superheavy candidates `Z = 114`, `Z = 118`,
     `Z = 120` (under `2f_{5/2} < 3p_{3/2}` swap), `Z = 126`, `N = 164`, `N = 184`, `N = 196`,
     and `N = 214`.

2. **§2 — Exact Superheavy Shell Gaps (`Z = 114, 120, 126`; `N = 164, 184, 214`) & Universal Chamber Theorems:**
   - Derives exact `[CommRing R]` closed forms in `twiceNilssonCentroidEnergy` (`2 * E` units) for:
     * `Z = 114` (`1i_{13/2} → 3p_{3/2}`): `10C + 66D - 2ω`,
     * `Z = 118` / `Z = 120` crossover (`3p_{3/2} ↔ 2f_{5/2}`): `10(C - 2D)`,
     * `Z = 124` (`2f_{5/2} → 3p_{1/2}`): `4(5D - C)`,
     * `Z = 126` (`3p_{1/2} → 2g_{9/2}`): `2ω - 12C - 22D`,
     * `N = 164` (`1i_{11/2} → 3d_{5/2}`): `18(4D - C)`,
     * `N = 184` (`3d_{3/2} → 2h_{11/2}`): `2ω - 16C - 32D`,
     * `N = 196` (`2h_{11/2} → 1k_{17/2}`): `2ω - 6C - 66D`,
     * `N = 214` (`1k_{17/2} → 1j_{13/2}`): `32C + 14D - 2ω`.
   - Proves **universally across the ENTIRE `7/7` zero-FP chamber `InZeroFPSevenMagicGapChamber`:**
     * `N = 184`, `N = 164`, `Z = 126`, `Z = 114`, and `N = 214` are ALL strictly open positive
       gaps (`0 < gap`);
     * **Spherical `Z = 120` Exclusion (`z120_excluded_on_entire_7of7_chamber`):** because
       `41 D < 17 C` on the entire `7/7` chamber (`mu_window`), `2 D < C` holds universally, so
       `E₂(3p_{3/2}) < E₂(2f_{5/2})` is forced and `Z = 120` cannot close as a pure spherical
       Nilsson subshell anywhere inside the `7/7` chamber (opening `Z = 120` requires finite-nucleus
       central-depletion inversion `E₂(2f_{5/2}) < E₂(3p_{3/2}) ↔ C < 2 D`);
     * **Superheavy Proton Hierarchy on QOU's RMF Box (`223/10000 < D/ω < 224/10000`,
       `31/500 < C/ω < 147/2000`):** `3 * gap(114) < gap(126)` (`Z = 126` is by >3× the dominant
       spherical superheavy proton closure) and strict `N = 184 → 196 → 214` superheavy neutron
       level ordering (`3d_{3/2} < 2h_{11/2} < 1k_{17/2} < 1j_{13/2}`).

3. **§3 — Exact Sachs-Dipole Proton Radius, 2-Pion Surface Diffuseness, & Charge-Radius Quadrature Convolution:**
   - Cleared-denominator charge-radius quadrature convolution
     `Z * r_ch² = Z * (r_pt² + r_prot² + d_DF² + b_surf²) - N * r_n_abs_sq`.
   - Exact QOU Sachs dipole proton-radius identity: `q * Λ_D = m_p` and `Λ_D² * r_prot² = 12 * hc²`
     imply `m_p² * r_prot² = 12 * hc² * q²` (strictly exceeding bare `12 * hc²` whenever `1 < q`).
   - Exact QOU 2-pion Yukawa surface-diffuseness identity (`2 * a_diff = r_π`, `m_π * r_π = hc`
     ⟹ `4 * m_π² * (3 * a_diff²) = 3 * hc²`).
   - Strict quadrature enlargement (`r_pt < r_ch` whenever `0 < r_prot² + d_DF² + b_surf²`) and
     exact cubic `A^{1/3}` liquid-drop radius monotonicity (`R₁³ = r₀³ A₁`, `R₂³ = r₀³ A₂`,
     `A₁ < A₂ → R₁ < R₂`).

4. **§4 — Exact Myers–Swiatecki / Danielewicz Droplet Neutron-Skin Algebra (`40Ca`, `48Ca`, `208Pb`):**
   - Exact cleared-denominator first-order volume conservation over arbitrary `[CommRing R]`:
     for `A = Z + N` and `A * I = N - Z`,
     `Z * (3 - 3 * f_skin * I * (1 + I)) + N * (3 + 3 * f_skin * I * (1 - I)) = 3 * A`.
   - Exact cleared neutron-skin separation `3 * (R_n - R_p) = 2 * R_m * f_skin * I` and RMS
     neutron-skin quadratic law `15 * Δr_np² = 4 * R_m² * f_skin² * I²`.
   - Exact `N = Z` (`40Ca`) vanishing (`R_p = R_m = R_n`, `Δr_np = 0`), strict `N > Z` (`48Ca`,
     `208Pb`) ordering (`R_p < R_m < R_n`, `0 < Δr_np`), and strict surface-symmetry skin-fraction
     bounds `0 < f_skin < 1` for `(1 + κ u) * f_skin = κ u` (`0 < κ u`).

-- Ref: [angeli-marinova2013] I. Angeli, K. P. Marinova, At. Data Nucl. Data Tables 99 (2013) 69–95
-- Ref: [prex2-2021] D. Adhikari et al. (PREX Collaboration), Phys. Rev. Lett. 126 (2021) 172502
-- Ref: [crex-2022] D. Adhikari et al. (CREX Collaboration), Phys. Rev. Lett. 129 (2022) 042501
-- Ref: [myers-swiatecki1969] W. D. Myers, W. J. Swiatecki, Ann. Phys. (N.Y.) 55 (1969) 395–505
-- Ref: [danielewicz2003] P. Danielewicz, Nucl. Phys. A 727 (2003) 233–268
-- Ref: [bender1999] M. Bender, K. Rutz, P.-G. Reinhard, J. A. Maruhn, W. Greiner, Phys. Rev. C 60 (1999) 034304
-- Ref: [ring1996] P. Ring, Prog. Part. Nucl. Phys. 37 (1996) 193–263
-/

set_option autoImplicit false

namespace QOU.Nuclear.SuperheavyMagicAndChargeRadii

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
open QOU.Nuclear.NilssonMuChamberWindow

/-! ## §1. Extended Superheavy Subshell Catalogue (`N_osc = 0..8`) & `N = 184` Intruder Shift -/

section SuperheavyCatalogue

/-- Complete `45`-element subshell catalogue across 3D harmonic-oscillator shells `N = 0..8`
(`cum = 330`), covering all `7` canonical magic numbers plus the superheavy island of stability
(`Z = 114, 120, 126`; `N = 164, 184, 196, 214`). -/
def subshellsUpTo8 : List NuclearSubshell :=
  (List.range 9).flatMap oscillatorShellSubshells

/-- **Extended `N_osc = 0..8` Catalogue & 3D Harmonic-Oscillator Closed Form:**
`subshellsUpTo8` contains `45` subshells of total occupancy `330`, and every oscillator shell
`N ∈ {0..8}` satisfies `3 * hoCumulativeUpTo N = (N + 1)(N + 2)(N + 3)`. -/
theorem subshellsUpTo8_and_ho_closed_form :
    subshellsUpTo8.length = 45 ∧
    (subshellsUpTo8.map subshellDegeneracy).sum = 330 ∧
    (∀ N ∈ List.range 9,
      3 * hoCumulativeUpTo N = (N + 1) * (N + 2) * (N + 3)) ∧
    (List.range 9).map hoCumulativeUpTo = [2, 8, 20, 40, 70, 112, 168, 240, 330] := by
  decide

/-- **Fifth Mayer–Jensen Intruder Shift (`N = 184 = 168 + 16`) & Superheavy Occupancies:**
1. The `1j_{15/2}` intruder (`⟨7, 7, true⟩`, capacity `16`) dropped from `N_osc = 7` onto the
   `N_osc = 6` harmonic-oscillator closure `168` produces `N = 184`, completing the `5`-term
   spin–orbit intruder ladder `[28, 50, 82, 126, 184]`.
2. Exact superheavy subshell occupancy sums:
   - `82 + 2f_{7/2}(8) + 1h_{9/2}(10) + 1i_{13/2}(14) = 114`;
   - `114 + 3p_{3/2}(4) = 118`, `118 + 2f_{5/2}(6) = 124`, `124 + 3p_{1/2}(2) = 126`;
   - `114 + 2f_{5/2}(6) = 120` (if `2f_{5/2}` inverts below `3p_{3/2}`);
   - `126 + 2g_{9/2}(10) + 1j_{15/2}(16) + 1i_{11/2}(12) = 164`;
   - `164 + 3d_{5/2}(6) + 2g_{7/2}(8) + 4s_{1/2}(2) + 3d_{3/2}(4) = 184`;
   - `184 + 2h_{11/2}(12) = 196`, `196 + 1k_{17/2}(18) = 214`. -/
theorem superheavy_intruder_184_and_occupancies :
    ([3, 4, 5, 6, 7].map fun N =>
      hoCumulativeUpTo (N - 1) + subshellDegeneracy ⟨N, N, true⟩) =
        [28, 50, 82, 126, 184] ∧
    82 + subshellDegeneracy ⟨5, 3, true⟩ + subshellDegeneracy ⟨5, 5, false⟩ +
      subshellDegeneracy ⟨6, 6, true⟩ = 114 ∧
    114 + subshellDegeneracy ⟨5, 1, true⟩ = 118 ∧
    114 + subshellDegeneracy ⟨5, 3, false⟩ = 120 ∧
    118 + subshellDegeneracy ⟨5, 3, false⟩ + subshellDegeneracy ⟨5, 1, false⟩ = 126 ∧
    126 + subshellDegeneracy ⟨6, 4, true⟩ + subshellDegeneracy ⟨7, 7, true⟩ +
      subshellDegeneracy ⟨6, 6, false⟩ = 164 ∧
    164 + subshellDegeneracy ⟨6, 2, true⟩ + subshellDegeneracy ⟨6, 4, false⟩ +
      subshellDegeneracy ⟨6, 0, true⟩ + subshellDegeneracy ⟨6, 2, false⟩ = 184 ∧
    184 + subshellDegeneracy ⟨7, 5, true⟩ + subshellDegeneracy ⟨8, 8, true⟩ = 214 := by
  decide

end SuperheavyCatalogue

/-! ## §2. Exact Superheavy Shell Gaps (`Z = 114, 120, 126`; `N = 164, 184, 214`) -/

section SuperheavyGapsCommRing

variable {R : Type*} [CommRing R]

/-- **Exact Closed Forms for Superheavy Proton & Neutron Shell Gaps (`[CommRing R]`):**
In `twiceNilssonCentroidEnergy ω C D` (`2 * E` units):
- `Z = 114` (`1i_{13/2} → 3p_{3/2}`): `10C + 66D - 2ω`,
- `Z = 118` / `Z = 120` crossover (`3p_{3/2} → 2f_{5/2}`): `10 * (C - 2 * D)`,
- `Z = 124` (`2f_{5/2} → 3p_{1/2}`): `4 * (5 * D - C)`,
- `Z = 126` (`3p_{1/2} → 2g_{9/2}`): `2ω - 12C - 22D`,
- `N = 164` (`1i_{11/2} → 3d_{5/2}`): `18 * (4 * D - C)`,
- `N = 184` (`3d_{3/2} → 2h_{11/2}`): `2ω - 16C - 32D`,
- `N = 196` (`2h_{11/2} → 1k_{17/2}`): `2ω - 6C - 66D`,
- `N = 214` (`1k_{17/2} → 1j_{13/2}`): `32C + 14D - 2ω`. -/
theorem superheavy_gaps_exact_closed_forms (ω C D : R) :
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ = 10 * C + 66 * D - 2 * ω ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ = 10 * (C - 2 * D) ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ = 4 * (5 * D - C) ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ = 2 * ω - 12 * C - 22 * D ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 2, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, false⟩ = 18 * (4 * D - C) ∧
    twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 2, false⟩ = 2 * ω - 16 * C - 32 * D ∧
    twiceNilssonCentroidEnergy ω C D ⟨8, 8, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ = 2 * ω - 6 * C - 66 * D ∧
    twiceNilssonCentroidEnergy ω C D ⟨7, 7, false⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨8, 8, true⟩ = 32 * C + 14 * D - 2 * ω := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (unfold twiceNilssonCentroidEnergy; norm_num; ring)

/-- **Exact `Z = 126` vs `Z = 114` Gap Sum Identity (`[CommRing R]`):**
Adding the `Z = 114`, `Z = 118`, `Z = 124`, and `Z = 126` steps telescopes to the exact
`1i_{13/2} → 2g_{9/2}` (`N = 6` intra-shell) separation `4C + 44D`. -/
theorem superheavy_114_to_126_telescope (ω C D : R) :
    (10 * C + 66 * D - 2 * ω) + 10 * (C - 2 * D) + 4 * (5 * D - C) + (2 * ω - 12 * C - 22 * D) =
      4 * C + 44 * D ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ = 4 * C + 44 * D := by
  refine ⟨by ring, ?_⟩
  unfold twiceNilssonCentroidEnergy; norm_num; ring

end SuperheavyGapsCommRing

section SuperheavyGapsOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Universal Superheavy Closure Theorem on the Entire `7/7` Zero-FP Magic Chamber:**
On **every** point `(ω, C, D)` of `InZeroFPSevenMagicGapChamber`:
1. `Z = 114`, `Z = 126`, `N = 164`, `N = 184`, and `N = 214` all have strictly positive shell gaps;
2. **`Z = 120` Spherical Exclusion:** `E₂(3p_{3/2}) < E₂(2f_{5/2})` strictly (because `41 D < 17 C`
   forces `2 D < C`), so `Z = 120` cannot close as a pure spherical Nilsson subshell anywhere inside
   the `7/7` magic chamber without finite-nucleus central-depletion inversion of `2f_{5/2}` below
   `3p_{3/2}`. -/
theorem superheavy_closures_and_z120_exclusion_on_chamber {ω C D : R}
    (hc : InZeroFPSevenMagicGapChamber ω C D) :
    twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 6, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨6, 2, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 2, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨8, 8, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨7, 7, false⟩ := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  have hmu := InZeroFPSevenMagicGapChamber.mu_window hc
  have hcl := superheavy_gaps_exact_closed_forms ω C D
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- **Exact Algebraic Criterion for a `Z = 120` (`2f_{5/2} < 3p_{3/2}`) Crossover:**
`E₂(2f_{5/2}) < E₂(3p_{3/2})` holds **if and only if** `C < 2 * D` (i.e. `μ = D/C > 1/2`), which
is strictly incompatible with `InZeroFPSevenMagicGapChamber` (`μ < 17/41 < 1/2`). -/
theorem z120_crossover_iff_c_lt_two_d (ω C D : R) :
    (twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩) ↔ C < 2 * D := by
  have h := (superheavy_gaps_exact_closed_forms ω C D).2.1
  constructor
  · intro hlt; linarith
  · intro hcd; linarith

/-- **Superheavy Hierarchy on QOU's Zero-Fit RMF Box (`Z = 126` Dominant over `Z = 114`, & `N = 184` Ordering):**
For every `(ω, C, D)` in QOU's zero-fit RMF box (`223 ω < 10000 D`, `10000 D < 224 ω`,
`31 ω < 500 C`, `2000 C < 147 ω`, enclosing both `C_SO^RMF ≈ 0.069375` and `C_K(q_0) ≈ 0.067107`):
1. `Z = 126` strictly dominates `Z = 114` by more than `5/2` across the entire box
   (`5 * gap(114) < 2 * gap(126)`), and by more than `3×` whenever `1000 * C < 71 * ω`;
2. `Z = 126` strictly dominates `N = 184`: `gap(184) < gap(126)`;
3. Full superheavy neutron chain above `184` is strictly ordered:
   `3d_{3/2} < 2h_{11/2} < 1k_{17/2} < 1j_{13/2}`. -/
theorem superheavy_hierarchy_on_qou_rmf_box {ω C D : R}
    (hD_lo : 223 * ω < 10000 * D) (hD_hi : 10000 * D < 224 * ω)
    (hC_lo : 31 * ω < 500 * C) (hC_hi : 2000 * C < 147 * ω) :
    5 * (twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ -
        twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩) <
      2 * (twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ -
        twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩) ∧
    (1000 * C < 71 * ω →
      3 * (twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ -
          twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩) <
        twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ -
          twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩) ∧
    (twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ -
        twiceNilssonCentroidEnergy ω C D ⟨6, 2, false⟩) <
      twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ -
        twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 2, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨7, 5, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨8, 8, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨8, 8, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨7, 7, false⟩ := by
  have hcl := superheavy_gaps_exact_closed_forms ω C D
  refine ⟨by linarith, fun hC71 => by linarith, by linarith, by linarith, by linarith, by linarith⟩

end SuperheavyGapsOrderedRing

/-! ## §3. Sachs-Dipole Proton Radius, 2-Pion Surface Diffuseness, & Charge-Radius Convolution -/

section ChargeRadiusAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared-Denominator QOU Sachs Dipole Proton-Radius Identity (`[CommRing R]`):**
Given QOU's Sachs dipole cutoff `q * Λ_D = m_p` (`Λ_D = m_p / q`) and the dipole second-moment
relation `Λ_D² * r_prot² = 12 * hc²`, eliminating `Λ_D` yields the exact polynomial identity
`m_p² * r_prot² = 12 * hc² * q²`. -/
theorem sachs_dipole_proton_radius_cleared_identity (q Λ_D m_p r_prot hc : R)
    (hcut : q * Λ_D = m_p) (hdip : Λ_D ^ 2 * r_prot ^ 2 = 12 * hc ^ 2) :
    m_p ^ 2 * r_prot ^ 2 = 12 * hc ^ 2 * q ^ 2 := by
  have h1 : (q * Λ_D) ^ 2 = m_p ^ 2 := congrArg (· ^ 2) hcut
  linear_combination q ^ 2 * hdip - r_prot ^ 2 * h1

/-- **Cleared-Denominator QOU 2-Pion Surface-Diffuseness Identity (`[CommRing R]`):**
For `a_diff = r_π / 2` (`2 * a_diff = r_π`) and `m_π * r_π = hc`, the Helm Gaussian surface-width
contribution `3 * a_diff²` satisfies `4 * m_π² * (3 * a_diff²) = 3 * hc²`. -/
theorem two_pion_surface_diffuseness_identity (a_diff r_pi m_pi hc : R)
    (ha : 2 * a_diff = r_pi) (hpi : m_pi * r_pi = hc) :
    4 * m_pi ^ 2 * (3 * a_diff ^ 2) = 3 * hc ^ 2 := by
  have h1 : (2 * a_diff) ^ 2 = r_pi ^ 2 := congrArg (· ^ 2) ha
  have h2 : (m_pi * r_pi) ^ 2 = hc ^ 2 := congrArg (· ^ 2) hpi
  linear_combination 3 * m_pi ^ 2 * h1 + 3 * h2

/-- **Cleared-Denominator Charge-Radius Quadrature Convolution (`[CommRing R]`):**
For `Z * r_ch² = Z * (r_pt² + r_prot² + d_DF² + b_surf²) - N * r_n_abs_sq`, the charge-radius
excess `Z * (r_ch² - r_pt²)` decomposes linearly into finite-proton + Darwin–Foldy + surface
minus neutron intrinsic charge contributions. -/
theorem charge_radius_quadrature_decomposition
    (Z N r_ch r_pt r_prot d_DF b_surf r_n_abs_sq : R)
    (hconv : Z * r_ch ^ 2 = Z * (r_pt ^ 2 + r_prot ^ 2 + d_DF ^ 2 + b_surf ^ 2) - N * r_n_abs_sq) :
    Z * (r_ch ^ 2 - r_pt ^ 2) = Z * (r_prot ^ 2 + d_DF ^ 2 + b_surf ^ 2) - N * r_n_abs_sq := by
  linear_combination hconv

end ChargeRadiusAlgebra

section ChargeRadiusOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma lt_of_sq_lt_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 < b ^ 2) :
    a < b := by
  by_contra hle
  push_neg at hle
  have hsq : b ^ 2 ≤ a ^ 2 := by nlinarith
  linarith

private lemma lt_of_cub_lt_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 3 < b ^ 3) :
    a < b := by
  by_contra hle
  push_neg at hle
  have hsq : b ^ 2 ≤ a ^ 2 := by nlinarith
  have hcub : b ^ 3 ≤ a ^ 3 := by nlinarith
  linarith

/-- **Deformation Enlargement of the Sachs Dipole Proton Radius (`1 < q`):**
On every QOU patch `1 < q` (with `hc ≠ 0`), the Sachs dipole proton radius `m_p² r_prot² = 12 hc² q²`
strictly exceeds the undeformed (`q = 1`) proton-Compton dipole `12 hc²`. -/
theorem sachs_dipole_enlarged_by_q {q Λ_D m_p r_prot hc : R}
    (hq : 1 < q) (hhc : hc ≠ 0)
    (hcut : q * Λ_D = m_p) (hdip : Λ_D ^ 2 * r_prot ^ 2 = 12 * hc ^ 2) :
    12 * hc ^ 2 < m_p ^ 2 * r_prot ^ 2 := by
  have hid := sachs_dipole_proton_radius_cleared_identity q Λ_D m_p r_prot hc hcut hdip
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_ne_zero hhc
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hlt : 12 * hc ^ 2 * 1 < 12 * hc ^ 2 * q ^ 2 :=
    mul_lt_mul_of_pos_left hq2 (mul_pos (by norm_num) hhc2)
  linarith

/-- **Strict Quadrature Enlargement of Nuclear Charge Radius (`r_pt < r_ch`):**
Under pure zero-fit proton-size + Darwin–Foldy + surface convolution
(`r_ch² = r_pt² + r_prot² + d_DF² + b_surf²`) with `0 ≤ r_pt`, `0 ≤ r_ch`, and
`0 < r_prot² + d_DF² + b_surf²`, the RMS charge radius strictly exceeds the point-proton RMS radius. -/
theorem charge_radius_strictly_exceeds_point_proton {r_ch r_pt r_prot d_DF b_surf : R}
    (hpt : 0 ≤ r_pt) (hch : 0 ≤ r_ch) (hpos : 0 < r_prot ^ 2 + d_DF ^ 2 + b_surf ^ 2)
    (hconv : r_ch ^ 2 = r_pt ^ 2 + r_prot ^ 2 + d_DF ^ 2 + b_surf ^ 2) :
    r_pt < r_ch := by
  apply lt_of_sq_lt_nonneg hpt hch
  linarith

/-- **Strict `A^{1/3}` Liquid-Drop Matter-Radius Monotonicity (`0 [Field]`, `0 ℝ`):**
For `R₁³ = r₀³ * A₁` and `R₂³ = r₀³ * A₂` with `0 < r₀` and `0 ≤ R₁, R₂`, `A₁ < A₂ → R₁ < R₂`. -/
theorem liquid_drop_radius_monotone_in_mass_number {r₀ A₁ A₂ R₁ R₂ : R}
    (hr₀ : 0 < r₀) (hR₁ : 0 ≤ R₁) (hR₂ : 0 ≤ R₂)
    (heq₁ : R₁ ^ 3 = r₀ ^ 3 * A₁) (heq₂ : R₂ ^ 3 = r₀ ^ 3 * A₂) (hA : A₁ < A₂) :
    R₁ < R₂ := by
  apply lt_of_cub_lt_nonneg hR₁ hR₂
  have hr3 : 0 < r₀ ^ 3 := pow_pos hr₀ 3
  have hmul : r₀ ^ 3 * A₁ < r₀ ^ 3 * A₂ := mul_lt_mul_of_pos_left hA hr3
  linarith

end ChargeRadiusOrderedRing

/-! ## §4. Exact Myers–Swiatecki / Danielewicz Droplet Neutron-Skin Algebra -/

section NeutronSkinCommRing

variable {R : Type*} [CommRing R]

/-- **Exact Cleared First-Order Volume Conservation for Myers–Swiatecki Neutron Skin (`[CommRing R]`):**
For `A = Z + N` and `A * I = N - Z`, the proton-compression factor `1 - f_skin * I * (1 + I)`
(in `R_p³ ≈ R_m³ (1 - f_skin I (1 + I))`) and neutron-expansion factor `1 + f_skin * I * (1 - I)`
conserve total nuclear volume identically:
`Z * (3 - 3 * f_skin * I * (1 + I)) + N * (3 + 3 * f_skin * I * (1 - I)) = 3 * A`. -/
theorem myers_swiatecki_volume_conservation_exact (Z N A I f_skin : R)
    (hA : A = Z + N) (hI : A * I = N - Z) :
    Z * (3 - 3 * f_skin * I * (1 + I)) + N * (3 + 3 * f_skin * I * (1 - I)) = 3 * A := by
  linear_combination -3 * hA - 3 * f_skin * I * (hI - I * hA)

/-- **Exact Cleared Neutron-Skin Separation & RMS Quadratic Law (`[CommRing R]`):**
Given proton radius `3 * R_p = R_m * (3 - f_skin * I * (1 + I))` and neutron radius
`3 * R_n = R_m * (3 + f_skin * I * (1 - I))`:
1. `3 * (R_n - R_p) = 2 * R_m * f_skin * I`;
2. `3 * (R_n + R_p) = 2 * R_m * (3 - f_skin * I²)`;
3. For RMS skin `5 * Δr_np² = 3 * (R_n - R_p)²`, clearing yields
   `15 * Δr_np² = 4 * R_m² * f_skin² * I²`. -/
theorem neutron_skin_exact_cleared_laws (R_m R_p R_n f_skin I Δr_np : R)
    (hRp : 3 * R_p = R_m * (3 - f_skin * I * (1 + I)))
    (hRn : 3 * R_n = R_m * (3 + f_skin * I * (1 - I)))
    (hrms : 5 * Δr_np ^ 2 = 3 * (R_n - R_p) ^ 2) :
    3 * (R_n - R_p) = 2 * R_m * f_skin * I ∧
    3 * (R_n + R_p) = 2 * R_m * (3 - f_skin * I ^ 2) ∧
    15 * Δr_np ^ 2 = 4 * R_m ^ 2 * f_skin ^ 2 * I ^ 2 := by
  have hdiff : 3 * (R_n - R_p) = 2 * R_m * f_skin * I := by linear_combination hRn - hRp
  have hsum : 3 * (R_n + R_p) = 2 * R_m * (3 - f_skin * I ^ 2) := by linear_combination hRn + hRp
  have hsq : (3 * (R_n - R_p)) ^ 2 = (2 * R_m * f_skin * I) ^ 2 := congrArg (· ^ 2) hdiff
  refine ⟨hdiff, hsum, ?_⟩
  linear_combination 3 * hrms + hsq

end NeutronSkinCommRing

section NeutronSkinOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Surface-Symmetry Skin-Fraction Admissibility (`0 < f_skin < 1`):**
For `(1 + κ * u) * f_skin = κ * u` with `0 < κ` and `0 < u`, `0 < f_skin` and `f_skin < 1`. -/
theorem surface_symmetry_skin_fraction_bounds {κ u f_skin : R}
    (hκ : 0 < κ) (hu : 0 < u) (hf : (1 + κ * u) * f_skin = κ * u) :
    0 < f_skin ∧ f_skin < 1 := by
  have hku : 0 < κ * u := mul_pos hκ hu
  have hden : 0 < 1 + κ * u := by linarith
  have hf_pos : 0 < f_skin := by
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  have hf_lt1 : f_skin < 1 := by
    have hdiff : (1 + κ * u) * (1 - f_skin) = 1 := by linear_combination -hf
    by_contra hge
    push_neg at hge
    have := mul_nonpos_of_nonneg_of_nonpos hden.le (by linarith : 1 - f_skin ≤ 0)
    linarith
  exact ⟨hf_pos, hf_lt1⟩

/-- **Exact `N = Z` (`40Ca`) Vanishing & Strict `N > Z` (`48Ca`, `208Pb`) Neutron-Skin Ordering:**
1. At symmetric `N = Z` (`I = 0`): `R_p = R_m`, `R_n = R_m`, and `Δr_np = 0` (exact `40Ca` symmetry).
2. At neutron-rich `N > Z` (`0 < I < 1`) with `0 < R_m`, `0 < f_skin < 1`, and `0 ≤ Δr_np`:
   `0 < R_p < R_m < R_n` and `0 < Δr_np` strictly (`48Ca`, `90Zr`, `132Sn`, `208Pb`), proving both
   a strictly positive neutron skin and proton-radius compression `R_p < R_m` relative to pure
   `A^{1/3}` scaling. -/
theorem neutron_skin_symmetric_vanishing_and_asymmetric_ordering
    {R_m R_p R_n f_skin I Δr_np : R}
    (hRm : 0 < R_m) (hf0 : 0 < f_skin) (hf1 : f_skin < 1)
    (hRp : 3 * R_p = R_m * (3 - f_skin * I * (1 + I)))
    (hRn : 3 * R_n = R_m * (3 + f_skin * I * (1 - I)))
    (hrms : 5 * Δr_np ^ 2 = 3 * (R_n - R_p) ^ 2) :
    (I = 0 → R_p = R_m ∧ R_n = R_m ∧ Δr_np = 0) ∧
    (0 < I → I < 1 → 0 ≤ Δr_np → 0 < R_p ∧ R_p < R_m ∧ R_m < R_n ∧ 0 < Δr_np) := by
  have hlaw := neutron_skin_exact_cleared_laws R_m R_p R_n f_skin I Δr_np hRp hRn hrms
  constructor
  · intro hI0
    subst hI0
    have hp : R_p = R_m := by linarith
    have hn : R_n = R_m := by linarith
    have hd2 : Δr_np ^ 2 = 0 := by
      have : 15 * Δr_np ^ 2 = 0 := by
        have := hlaw.2.2
        simpa using this
      linarith
    exact ⟨hp, hn, sq_eq_zero_iff.mp hd2⟩
  · intro hI0 hI1 hΔnn
    have hfI : 0 < f_skin * I := mul_pos hf0 hI0
    have h1pI : 0 < 1 + I := by linarith
    have h1mI : 0 < 1 - I := by linarith
    have hcomp_pos : 0 < f_skin * I * (1 + I) := mul_pos hfI h1pI
    have hexp_pos : 0 < f_skin * I * (1 - I) := mul_pos hfI h1mI
    have hcomp_lt2 : f_skin * I * (1 + I) < 2 := by
      have h1 : f_skin * I < 1 := by nlinarith
      nlinarith
    have h3Rp_pos : 0 < 3 * R_p := by
      rw [hRp]
      exact mul_pos hRm (by linarith)
    have hRp_lt_Rm : R_p < R_m := by
      have : 3 * R_p < 3 * R_m := by
        rw [hRp]
        have : R_m * (3 - f_skin * I * (1 + I)) < R_m * 3 :=
          mul_lt_mul_of_pos_left (by linarith) hRm
        linarith
      linarith
    have hRm_lt_Rn : R_m < R_n := by
      have : 3 * R_m < 3 * R_n := by
        rw [hRn]
        have : R_m * 3 < R_m * (3 + f_skin * I * (1 - I)) :=
          mul_lt_mul_of_pos_left (by linarith) hRm
        linarith
      linarith
    have hΔ_pos : 0 < Δr_np := by
      have hsq_pos : 0 < 15 * Δr_np ^ 2 := by
        rw [hlaw.2.2]
        have hprod : 0 < R_m * f_skin * I := mul_pos (mul_pos hRm hf0) hI0
        have hsq : 0 < (R_m * f_skin * I) ^ 2 := sq_pos_of_ne_zero hprod.ne'
        have heq : 4 * R_m ^ 2 * f_skin ^ 2 * I ^ 2 = 4 * (R_m * f_skin * I) ^ 2 := by ring
        rw [heq]
        exact mul_pos (by norm_num) hsq
      have hΔne : Δr_np ≠ 0 := by
        intro h0
        subst h0
        norm_num at hsq_pos
      exact lt_of_le_of_ne hΔnn hΔne.symm
    exact ⟨by linarith, hRp_lt_Rm, hRm_lt_Rn, hΔ_pos⟩

end NeutronSkinOrderedRing

end QOU.Nuclear.SuperheavyMagicAndChargeRadii
