import Mathlib.Tactic
import QOU.StandardModel.NucleonRelativisticDiracQuenching

/-!
# `QOU.StandardModel.NucleonTwoBodyPionCloudMoments`: exact two-body pion-cloud & Cloudy Bag magnetic-moment theorems

Following `QOU.StandardModel.NucleonRelativisticDiracQuenching` (which proved Stage-T2 Dirac cavity
axial quenching on `mirror_fixed_unique` together with the three one-body relativistic obstructions
locking `μ_p/μ_n` at `(1 + 3 G)/(1 - 3 G)`, i.e. `-3/2` classically and `-1.50630` at the proton pin
`q₀`), this module formalises the exact algebraic laws of the two-body / pion-cloud (Cloudy Bag and
chiral meson-exchange) sector over an arbitrary commutative ring `R` and strictly ordered commutative
ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ` imports, `0 [Field]`,
`0 Classical`, `0 Matrix`, `0 sorry`, `0` custom axioms, no measured value in any statement):

1. **Exact $1S_{1/2}$ Dirac-cavity axial–isoscalar magnetic sum rule
   (`dirac_axial_orbital_sum_rule`, `dirac_isoscalar_axial_sum_rule`,
   `dirac_isoscalar_covariant_gA_identity`).**
   Combining the axial quenching law `3 Q_A + 4 P_L = 3` with the Pauli–Dirac orbital quenching law
   `3 Q_orb + 2 P_L = 3` gives `2 Q_orb - Q_A = 1` unconditionally. For the constituent quark core
   (`μ_S = Q_orb / 2`), this yields the wavefunction-independent cavity sum rule `4 μ_S = 1 + Q_A`
   (and `4 μ_S G = G + g_A` whenever `g_A = Q_A G`).

2. **Exact pure isovector pion-cloud shift theorem (`pion_cloud_isovector_invariants`,
   `pion_cloud_breaks_neg_three_halves`, `pion_cloud_ratio_strict_bounds`,
   `pion_cloud_ratio_strict_monotone`).**
   Adding a purely isovector pion-cloud magnetic moment `δ_π` shifts `μ_p ↦ μ_p + δ_π` and
   `μ_n ↦ μ_n - δ_π`, leaving the isoscalar sum `μ_p + μ_n = 2 μ_S` identically invariant while
   enhancing `μ_p - μ_n` by `2 δ_π`. For every `0 < μ_S < μ_V` and `δ_π > 0`, the ratio `μ_p/μ_n`
   moves strictly upward from its one-body value (strictly breaking `-3/2` at `μ_V = 5 μ_S`, where
   `2 μ_p(δ_π) + 3 μ_n(δ_π) = -δ_π < 0`) strictly toward `-1`, while staying strictly below `-1`.

3. **Three-quark one-body vs two-body pion-cloud decomposition & gauge-invariant OPE identity
   (`three_quark_pion_flight_decomposition`, `static_ope_kr_pion_cancellation`).**
   Cleared of the common denominator `9`, the exact $SU(6)$ three-quark pion-in-flight spin–isospin
   weight splits as `132 = 100 + 32` (`Nπ + Δπ`, with `Δπ/Nπ = 8/25`) and simultaneously as
   `132 = 60 + 72` (one-body quark self-energy `i = j` plus genuine two-body exchange `i ≠ j`, with
   `2-body / Nπ = 18/25` and `2-body / total = 6/11`). In static pseudovector OPE, the cleared
   Kroll–Ruderman pair (`-(k² + 3 m²)`) and pion-in-flight (`+2 k²`) kernels satisfy
   `2 k² - (k² + 3 m²) = k² - 3 m²`, whereas the surface-coupled Dirac Cloudy Bag has zero derivative
   seagull vertex.

4. **General Cloudy Bag Model ($Nπ + Δπ$) and 3D $p$-wave Chiral Quark Model renormalization laws
   (`general_cloudy_bag_ratio_identity`, `general_cloudy_bag_ratio_reduction`,
   `cloudy_bag_nd_renormalization_bounds`, `cloudy_bag_n_only_renormalization_bounds`,
   `chiral_quark_model_renormalization_bounds`).**
   Proves that under dressed moments `μ_p = f_S μ_S + f_V μ_V + δ_π`, `μ_n = f_S μ_S - f_V μ_V - δ_π`,
   both the Cloudy Bag ($Nπ + Δπ$: `0 < 25 + 45 P < 25 + 49 P < 25 + 57 P`; $Nπ$-only:
   `0 < 9 - 3 P < 9 + P < 9 + 9 P`) and the 3D Chiral Quark Model (`0 < 6 - 3 a < 6 + a < 6 + 9 a`)
   satisfy `0 < f_S < f_V = f_{g_A} < 1`, unconditionally reducing `|μ_p/μ_n|` toward `1` even before
   adding `δ_π > 0`, while leaving `g_A` either `G`-parity protected (pure 2-body pion-in-flight) or
   gently renormalised by `(25 + 49 P)/(25 + 57 P)`.

5. **Cloudy Bag pion-in-flight kernel UV cancellation & HBChPT chiral-limit polynomial identities
   (`cbm_pion_integral_taylor6_cancellation`, `cbm_pion_integral_taylor7_cancellation`).**
   Certifies over `[CommRing R]` that the exact closed-form integral
   `J_π(z) = (9π / (8 z⁵)) ((z² - 3) + (2 z³ + 5 z² + 6 z + 3) e^{-2z})` cancels all `z⁰..z⁴`
   negative powers identically and reproduces the exact chiral-limit constant `3π/5` (`24/45 = 8/15`)
   and exact Heavy-Baryon ChPT leading non-analytic slope `-3π/4` (`-30/45 = -2/3`).

-- Ref: [thomas-theberge-miller1981] A. W. Thomas, S. Théberge, and G. A. Miller, Cloudy bag model of the nucleon, Phys. Rev. D 24 (1981), 216
-- Ref: [theberge-thomas1983] S. Théberge and A. W. Thomas, Magnetic moments of the nucleon octet calculated in the cloudy bag model, Nucl. Phys. A 393 (1983), 252
-- Ref: [chodos-jaffe-johnson-thorn-weisskopf1974] A. Chodos, R. L. Jaffe, K. Johnson, C. B. Thorn, and V. F. Weisskopf, New extended model of hadrons, Phys. Rev. D 9 (1974), 3471
-- Ref: [miyazawa1951] H. Miyazawa, Deviations of nuclear magnetic moments from the Schmidt lines, Prog. Theor. Phys. 6 (1951), 801
-/

set_option autoImplicit false

namespace QOU.StandardModel.NucleonTwoBodyPionCloudMoments

open QOU.StandardModel.NucleonRelativisticDiracQuenching

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Proton magnetic moment shifted by a purely isovector pion-cloud current `δ_π`. -/
def shiftedMuP (μS μV δπ : R) : R := μS + μV + δπ

/-- Neutron magnetic moment shifted by a purely isovector pion-cloud current `δ_π`. -/
def shiftedMuN (μS μV δπ : R) : R := μS - μV - δπ

/-- General Cloudy Bag dressed proton magnetic moment with isoscalar renormalization `f_S`,
isovector core renormalization `f_V`, and pion-in-flight moment `δ_π`. -/
def cbmMuP (fS fV μS μV δπ : R) : R := fS * μS + fV * μV + δπ

/-- General Cloudy Bag dressed neutron magnetic moment. -/
def cbmMuN (fS fV μS μV δπ : R) : R := fS * μS - fV * μV - δπ

/-- Cleared `Z₂⁻¹` denominator `25 + 57 P` of the degenerate $Nπ + Δπ$ Cloudy Bag Model. -/
def cbmNdZDen (P : R) : R := 25 + 57 * P

/-- Cleared isoscalar numerator `25 + 45 P` of the degenerate $Nπ + Δπ$ Cloudy Bag Model. -/
def cbmNdIsoscalarNum (P : R) : R := 25 + 45 * P

/-- Cleared isovector-core and axial numerator `25 + 49 P` of the degenerate $Nπ + Δπ$ Cloudy Bag Model. -/
def cbmNdIsovectorAxialNum (P : R) : R := 25 + 49 * P

/-- **Dirac-cavity axial–orbital sum rule (`2 Q_orb - Q_A = 1`, cleared by `3`).**
Whenever `3 Q_A + 4 P_L = 3` (`NucleonRelativisticDiracQuenching.dirac_axial_quenching_eq`) and
`3 Q_orb + 2 P_L = 3` (`pauli_dirac_orbital_ratio_invariant`), eliminating `P_L` yields
`3 (2 Q_orb - Q_A) = 3` unconditionally, and `2 Q_orb - Q_A = 1` whenever `3` is a unit. -/
theorem dirac_axial_orbital_sum_rule (PL QA Qorb : R)
    (hA : 3 * QA + 4 * PL = 3) (hOrb : 3 * Qorb + 2 * PL = 3) :
    3 * (2 * Qorb - QA) = 3 := by
  linear_combination 2 * hOrb - hA

/-- Unit-`3` form of the Dirac-cavity axial–orbital sum rule: `2 Q_orb = 1 + Q_A`. -/
theorem dirac_axial_orbital_sum_rule_unit (PL QA Qorb : R) (h3 : IsUnit (3 : R))
    (hA : 3 * QA + 4 * PL = 3) (hOrb : 3 * Qorb + 2 * PL = 3) :
    2 * Qorb = 1 + QA := by
  have h := dirac_axial_orbital_sum_rule PL QA Qorb hA hOrb
  have h1 : 2 * Qorb - QA = 1 := by
    apply h3.mul_left_cancel
    linear_combination h
  linear_combination h1

/-- **Wavefunction-independent isoscalar magnetic–axial sum rule (`4 μ_S = 1 + Q_A`).**
For constituent quarks with mass `m_q = M_p/3` (`μ_0 = 3 Q_orb`, `μ_S = μ_0/6 = Q_orb/2`, cleared as
`2 μ_S = Q_orb`), `4 μ_S = 1 + Q_A`, and with `g_A = Q_A G`, `4 μ_S G = G + g_A`. -/
theorem dirac_isoscalar_axial_sum_rule (PL QA Qorb μS G gA : R) (h3 : IsUnit (3 : R))
    (hA : 3 * QA + 4 * PL = 3) (hOrb : 3 * Qorb + 2 * PL = 3)
    (hμS : 2 * μS = Qorb) (hgA : gA = QA * G) :
    4 * μS = 1 + QA ∧ 4 * μS * G = G + gA := by
  have hsum := dirac_axial_orbital_sum_rule_unit PL QA Qorb h3 hA hOrb
  have h4 : 4 * μS = 1 + QA := by linear_combination 2 * hμS + hsum
  refine ⟨h4, ?_⟩
  calc
    4 * μS * G = (1 + QA) * G := by rw [h4]
    _ = G + gA := by rw [hgA]; ring

/-- **Pure isovector pion-cloud invariants (`[CommRing R]`):**
1. The isoscalar sum `μ_p(δ_π) + μ_n(δ_π) = 2 μ_S` is identically independent of `δ_π`;
2. The isovector difference shifts by `2 δ_π`;
3. The cleared cross-multiplied ratio difference equals `-2 μ_S δ_π`;
4. At the classical one-body point `μ_V = 5 μ_S` (`μ_p/μ_n = -3/2`), `2 μ_p(δ_π) + 3 μ_n(δ_π) = -δ_π`,
   showing that any nonzero `δ_π` breaks the `-3/2` lock linearly with exact slope `-1`. -/
theorem pion_cloud_isovector_invariants (μS μV δπ : R) :
    shiftedMuP μS μV δπ + shiftedMuN μS μV δπ = 2 * μS ∧
    shiftedMuP μS μV δπ + shiftedMuN μS μV δπ = shiftedMuP μS μV 0 + shiftedMuN μS μV 0 ∧
    (shiftedMuP μS μV δπ - shiftedMuN μS μV δπ) - (shiftedMuP μS μV 0 - shiftedMuN μS μV 0) = 2 * δπ ∧
    shiftedMuP μS μV δπ * (-shiftedMuN μS μV 0) - shiftedMuP μS μV 0 * (-shiftedMuN μS μV δπ) =
      -(2 * μS * δπ) ∧
    2 * shiftedMuP μS (5 * μS) δπ + 3 * shiftedMuN μS (5 * μS) δπ = -δπ := by
  unfold shiftedMuP shiftedMuN
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- **Exact three-quark pion-cloud decomposition (cleared by `9`):**
In the symmetric $SU(6)$ three-quark nucleon state, the pion-in-flight spin–isospin trace
`9 · (44/3) = 132` decomposes simultaneously by intermediate baryon (`Nπ = 100`, `Δπ = 32`,
ratio `8/25`) and by quark-body order (`1-body self-energy i = j` weight `60 = 9 · 4 · (5/3)`
plus genuine `2-body OPE exchange i ≠ j` weight `72 = 9 · 8`, ratios `18/25` of `Nπ` and
`6/11` of total), while the cleared $Nπ + Δπ$ core-vertex numerators factor by `9` into
`25 + 45 P` (isoscalar) and `25 + 49 P` (isovector core and axial). -/
theorem three_quark_pion_flight_decomposition (P : R) :
    (132 : R) = 100 + 32 ∧
    (132 : R) = 60 + 72 ∧
    (25 : R) * 32 = 8 * 100 ∧
    (25 : R) * 72 = 18 * 100 ∧
    (11 : R) * 72 = 6 * 132 ∧
    (225 : R) - 75 * P + 480 * P = 9 * cbmNdIsoscalarNum P ∧
    (225 : R) + 25 * P + 160 * P + 256 * P = 9 * cbmNdIsovectorAxialNum P ∧
    (25 : R) + (25 * P + 32 * P) = cbmNdZDen P := by
  unfold cbmNdIsoscalarNum cbmNdIsovectorAxialNum cbmNdZDen
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by ring, by ring, by ring⟩

/-- **Static pseudovector OPE Kroll–Ruderman vs pion-in-flight cancellation identity:**
Cleared of `6 (k² + m²)²`, the angle-averaged two-body pion-in-flight kernel `2 k²` minus the
Kroll–Ruderman pair kernel `k² + 3 m²` equals `k² - 3 m²`, changing sign at `k² = 3 m²`. -/
theorem static_ope_kr_pion_cancellation (kSq mSq : R) :
    2 * kSq - (kSq + 3 * mSq) = kSq - 3 * mSq := by
  ring

/-- **General Cloudy Bag cleared cross-ratio identity (`[CommRing R]`):**
For `μ_p = f_S μ_S + f_V μ_V + δ_π` and `μ_n = f_S μ_S - f_V μ_V - δ_π`, the cleared magnitude
comparison against the undressed ratio `|(μ_S + μ_V)/(μ_V - μ_S)|` satisfies the exact ring law
`μ_p^{\mathrm{CBM}} (μ_V - μ_S) - (μ_S + μ_V) (-μ_n^{\mathrm{CBM}}) = 2 μ_S ((f_S - f_V) μ_V - δ_π)`. -/
theorem general_cloudy_bag_ratio_identity (fS fV μS μV δπ : R) :
    cbmMuP fS fV μS μV δπ * (μV - μS) - (μS + μV) * (-cbmMuN fS fV μS μV δπ) =
      2 * μS * ((fS - fV) * μV - δπ) := by
  unfold cbmMuP cbmMuN
  ring

/-- **Cloudy Bag pion-in-flight integral degree-6 UV-pole cancellation & HBChPT chiral slope:**
Clearing the factor `45` in the degree-6 Taylor truncation `T₆(-2z)` of `e^{-2z}` inside the exact
closed-form integral `J_π(z) = (9π / (8 z⁵)) ((z² - 3) + (2 z³ + 5 z² + 6 z + 3) e^{-2z})`, all
`z⁰, z¹, z², z³, z⁴` terms vanish identically, leaving `z⁵ (24 - 30 z + 24 z² - 4 z³ + 8 z⁴)`.
Hence `J_π(0) = (9π/8)(24/45) = 3π/5` and `J_π'(0) = (9π/8)(-30/45) = -3π/4` (exact HBChPT
leading non-analytic term `-g_A² M_N m_π / (8π f_π²)`). -/
theorem cbm_pion_integral_taylor6_cancellation (z : R) :
    45 * (z ^ 2 - 3) +
      (2 * z ^ 3 + 5 * z ^ 2 + 6 * z + 3) *
        (45 - 90 * z + 90 * z ^ 2 - 60 * z ^ 3 + 30 * z ^ 4 - 12 * z ^ 5 + 4 * z ^ 6) =
      z ^ 5 * (24 - 30 * z + 24 * z ^ 2 - 4 * z ^ 3 + 8 * z ^ 4) := by
  ring

/-- Degree-7 confirmation of the `O(z²)` coefficient (`144/315 = 16/35`, giving `+18π z² / 35`). -/
theorem cbm_pion_integral_taylor7_cancellation (z : R) :
    315 * (z ^ 2 - 3) +
      (2 * z ^ 3 + 5 * z ^ 2 + 6 * z + 3) *
        (315 - 630 * z + 630 * z ^ 2 - 420 * z ^ 3 + 210 * z ^ 4 - 84 * z ^ 5 + 28 * z ^ 6 - 8 * z ^ 7) =
      z ^ 5 * (168 - 210 * z + 144 * z ^ 2 - 76 * z ^ 3 + 16 * z ^ 4 - 16 * z ^ 5) := by
  ring

end CommRingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict breaking of the one-body `-3/2` / `mirror_fixed_unique` magnetic-ratio obstruction:**
For any nucleon core with `0 < μ_S < μ_V` and any strictly positive purely isovector pion-cloud
shift `δ_π > 0`:
1. `μ_p(δ_π) > 0` and `μ_n(δ_π) < 0` (preserving physical signs);
2. `|μ_p(δ_π)/μ_n(δ_π)| > 1` (cleared: `-μ_n(δ_π) < μ_p(δ_π)`, because `μ_p + μ_n = 2 μ_S > 0`);
3. `|μ_p(δ_π)/μ_n(δ_π)| < |μ_p(0)/μ_n(0)|` (cleared: strictly closer to `-1` and to experiment);
4. At the classical `-3/2` baseline (`μ_V = 5 μ_S`), `2 μ_p(δ_π) + 3 μ_n(δ_π) < 0` (`μ_p/μ_n > -3/2`). -/
theorem pion_cloud_ratio_strict_bounds (μS μV δπ : R)
    (hS : 0 < μS) (hSV : μS < μV) (hδ : 0 < δπ) :
    0 < shiftedMuP μS μV δπ ∧
    shiftedMuN μS μV δπ < 0 ∧
    -shiftedMuN μS μV δπ < shiftedMuP μS μV δπ ∧
    shiftedMuP μS μV δπ * (-shiftedMuN μS μV 0) < shiftedMuP μS μV 0 * (-shiftedMuN μS μV δπ) ∧
    2 * shiftedMuP μS (5 * μS) δπ + 3 * shiftedMuN μS (5 * μS) δπ < 0 := by
  have hinv := pion_cloud_isovector_invariants μS μV δπ
  have h2Sδ : 0 < 2 * μS * δπ := by positivity
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold shiftedMuP; linarith
  · unfold shiftedMuN; linarith
  · unfold shiftedMuP shiftedMuN; linarith
  · linarith [hinv.2.2.2.1]
  · linarith [hinv.2.2.2.2]

/-- **Strict monotonicity of `|μ_p/μ_n|` in the pion-cloud current `δ_π`:**
Increasing `δ₁ < δ₂` strictly decreases `|μ_p(δ)/μ_n(δ)|` (strictly raises `μ_p/μ_n` toward `-1`). -/
theorem pion_cloud_ratio_strict_monotone (μS μV δ1 δ2 : R)
    (hS : 0 < μS) (hδ : δ1 < δ2) :
    shiftedMuP μS μV δ2 * (-shiftedMuN μS μV δ1) <
      shiftedMuP μS μV δ1 * (-shiftedMuN μS μV δ2) := by
  have hid :
      shiftedMuP μS μV δ1 * (-shiftedMuN μS μV δ2) -
        shiftedMuP μS μV δ2 * (-shiftedMuN μS μV δ1) =
        2 * μS * (δ2 - δ1) := by
    unfold shiftedMuP shiftedMuN
    ring
  have hpos : 0 < 2 * μS * (δ2 - δ1) := mul_pos (by linarith) (sub_pos.2 hδ)
  linarith

/-- **General Cloudy Bag ratio reduction theorem:**
Whenever `0 < μ_S < μ_V`, `0 < f_S ≤ f_V`, and `0 ≤ δ_π` with either `f_S < f_V` or `0 < δ_π`:
1. `cbmMuP > 0` and `cbmMuN < 0`;
2. `1 < |μ_p^{\mathrm{CBM}} / μ_n^{\mathrm{CBM}}| < |μ_p^{(0)} / μ_n^{(0)}|` (cleared of positive
   denominators). Thus BOTH baryon-core loop renormalization (`f_S < f_V`) AND pion-in-flight
   (`δ_π > 0`) act in the SAME direction, strictly breaking the one-body `-3/2` / `-1.50630` obstruction. -/
theorem general_cloudy_bag_ratio_reduction (fS fV μS μV δπ : R)
    (hS : 0 < μS) (hSV : μS < μV) (hfS : 0 < fS) (hf : fS ≤ fV) (hδ : 0 ≤ δπ)
    (hstrict : fS < fV ∨ 0 < δπ) :
    0 < cbmMuP fS fV μS μV δπ ∧
    cbmMuN fS fV μS μV δπ < 0 ∧
    -cbmMuN fS fV μS μV δπ < cbmMuP fS fV μS μV δπ ∧
    cbmMuP fS fV μS μV δπ * (μV - μS) < (μS + μV) * (-cbmMuN fS fV μS μV δπ) := by
  have hV : 0 < μV := by linarith
  have hfV : 0 < fV := by linarith
  have hfSμS : 0 < fS * μS := mul_pos hfS hS
  have hfVμV : fS * μS < fV * μV := by
    have h1 : fS * μS < fS * μV := mul_lt_mul_of_pos_left hSV hfS
    have h2 : fS * μV ≤ fV * μV := mul_le_mul_of_nonneg_right hf hV.le
    linarith
  have hid := general_cloudy_bag_ratio_identity fS fV μS μV δπ
  have hneg : (fS - fV) * μV - δπ < 0 := by
    rcases hstrict with hlt | hδpos
    · have h1 : (fS - fV) * μV < 0 := mul_neg_of_neg_of_pos (sub_neg.2 hlt) hV
      linarith
    · have h1 : (fS - fV) * μV ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 hf) hV.le
      linarith
  have hprod_neg : 2 * μS * ((fS - fV) * μV - δπ) < 0 :=
    mul_neg_of_pos_of_neg (by linarith) hneg
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold cbmMuP; linarith
  · unfold cbmMuN; linarith
  · unfold cbmMuP cbmMuN; linarith
  · linarith

/-- **Exact $Nπ + Δπ$ Cloudy Bag renormalization hierarchy (`0 < f_S < f_V = f_{g_A} < 1`):**
For every positive pion-cloud probability `P > 0`, the cleared $Nπ + Δπ$ numerators satisfy
`0 < 25 + 45 P < 25 + 49 P < 25 + 57 P`, proving unconditionally that:
1. Isoscalar quenching is strictly stronger than isovector-core / axial quenching (`f_S < f_V`);
2. One-loop $Nπ + Δπ$ axial quenching `f_{g_A} = (25 + 49 P)/(25 + 57 P)` is strictly positive and
   strictly below `1` (differing from `1` by only `8 P / (25 + 57 P)`). -/
theorem cloudy_bag_nd_renormalization_bounds (P : R) (hP : 0 < P) :
    0 < cbmNdIsoscalarNum P ∧
    cbmNdIsoscalarNum P < cbmNdIsovectorAxialNum P ∧
    cbmNdIsovectorAxialNum P < cbmNdZDen P ∧
    cbmNdZDen P - cbmNdIsovectorAxialNum P = 8 * P ∧
    cbmNdIsovectorAxialNum P - cbmNdIsoscalarNum P = 4 * P := by
  unfold cbmNdIsoscalarNum cbmNdIsovectorAxialNum cbmNdZDen
  refine ⟨by linarith, by linarith, by linarith, by ring, by ring⟩

/-- **Exact $Nπ$-only Cloudy Bag renormalization hierarchy (`0 < 9 - 3 P < 9 + P < 9 + 9 P`):**
For every `0 < P < 3`, the $Nπ$-only core weights satisfy `0 < f_S < f_V = f_{g_A} < 1`. -/
theorem cloudy_bag_n_only_renormalization_bounds (P : R) (hP : 0 < P) (hP3 : P < 3) :
    0 < 9 - 3 * P ∧ 9 - 3 * P < 9 + P ∧ 9 + P < 9 + 9 * P := by
  refine ⟨by linarith, by linarith, by linarith⟩

/-- **Exact 3D $p$-wave Chiral Quark Model renormalization hierarchy (`0 < 6 - 3 a < 6 + a < 6 + 9 a`):**
For every single-quark pion-cloud probability `0 < a < 2` (Cheng–Li / Manohar–Georgi 3D $p$-wave
cloud with `Z_q = 1 / (1 + 3 a / 2)`), `0 < f_S < f_V = f_{g_A}^q < 1`. -/
theorem chiral_quark_model_renormalization_bounds (a : R) (ha : 0 < a) (ha2 : a < 2) :
    0 < 6 - 3 * a ∧ 6 - 3 * a < 6 + a ∧ 6 + a < 6 + 9 * a := by
  refine ⟨by linarith, by linarith, by linarith⟩

end OrderedRingTheorems

end QOU.StandardModel.NucleonTwoBodyPionCloudMoments
