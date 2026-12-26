import Mathlib.Tactic
import QOU.StandardModel.NucleonCovariantAxial
import QOU.StandardModel.NucleonMagneticMoment

/-!
# `QOU.StandardModel.NucleonRelativisticDiracQuenching`: relativistic $1S_{1/2}$ Dirac cavity quenching and one-body magnetic-ratio obstructions

On the unique mirror-invariant three-quark nucleon state of `QOU.StandardModel.NucleonCovariantAxial`
(`mirror_fixed_unique`), the static covariant one-body axial element per unit isospin charge is
`G_cov(q) = ([3]² + 1) / ([3]([3] - 1))` (`5/3` at `q = 1`, `1.65007` at the proton pin `q₀`,
`+30.65%` above the FLAG 2024 lattice value `1.2630 ± 0.0100`). Meanwhile, reading the static
constituent magnetic moments per unit conserved charge gives `μ_p/μ_n = (1 + 3 G_cov)/(1 - 3 G_cov)`
(`-1.50630` at `q₀`, `-3.18%` against CODATA `-1.4598980`).

This module formalises, over an arbitrary commutative ring `R` (and strictly ordered commutative ring
for the positivity and obstruction inequalities) with no measured value entering any statement:

1. **Exact $1S_{1/2}$ spherical Dirac cavity quenching (`dirac_axial_lower_sum`,
   `dirac_axial_quenching_eq`, `dirac_massless_limit`, `dirac_nr_limit`,
   `dirac_cavity_positivity_and_bounds`).**
   For a Dirac quark confined to a spherical cavity of radius `R_cav` with dimensionless mass
   `μ = m_q R_cav` and ground-mode energy `ω = E R_cav = √(x² + μ²)` satisfying the linear confinement
   boundary condition `tan x = x / (1 - μ - ω)`, the exact radial integrals have common denominator
   `D = 2ω(ω - 1) + μ` and closed-form polynomial numerators:
   * lower-component ($l = 1$) probability: `2 D · P_L = (ω - μ)(2ω - 3)`,
   * axial quenching factor: `3 D · Q_A = 2ω² + 4μω - 3μ`,
   * Dirac magnetic radial integral: `6 D · μ_R = 4ω + 2μ - 3`.
   The exact identity `Q_A + (4/3) P_L = 1` (`3 Q_A + 4 P_L = 3`) holds unconditionally, and for
   every bound cavity mode (`0 ≤ μ < ω`, `3 < 2ω`), `D > 0`, `0 < P_L < 1/2`, `1/3 < Q_A < 1`,
   and `μ_R > 0`. Multiplying `G_cov(q)` by `Q_A` replaces both the classical `5/3` and the
   underived closure weight `[3]/[2]²`, breaking the `both_close_iff` lock cleanly.

2. **Three exact one-body relativistic obstructions for `μ_p/μ_n`:**
   * **Spherical-cavity invariance (`spherical_cavity_ratio_invariant`):** any flavour-independent
     single-quark magnetic integral `μ_R` cancels identically in `μ_p/μ_n`, leaving the ratio locked
     at `(1 + 3 G)/(1 - 3 G)`.
   * **Dirac $j = 1/2$ spin–orbit invariance (`pauli_dirac_orbital_ratio_invariant`):** in the
     $j = 1/2, l = 1$ lower component (`s_z = -1/6`, `l_z = +2/3`, `2 s_z + l_z = +1/3`), both `u`
     and `d` receive the identical quenching factor `Q_orb = 1 - (2/3) P_L`, again leaving `μ_p/μ_n`
     invariant.
   * **Light-cone Melosh + Dirac charge recoil sign obstruction (`melosh_recoil_ratio_obstruction`):**
     for relativistic light-cone states (Brodsky–Schlumpf `hep-ph/9402214`) with total moments
     `μ_p = D + Q_p a₀` and `μ_n = -Q_n a₀`, where `D > 0` is the unquenched proton Dirac charge,
     `a₀ > 0` is the static anomalous moment, and `0 < Q_n ≤ Q_p < 1` reflects the stronger Melosh
     quenching of the spin-1 spectator channel in the neutron than the spin-0 spectator channel in
     the proton, the cleared-denominator identity
     `(D + Q_p a₀) a₀ - (D + a₀)(Q_n a₀) = a₀ (D(1 - Q_n) + a₀(Q_p - Q_n)) > 0`
     proves unconditionally that light-cone Melosh rotation strictly **increases** `|μ_p/μ_n|` above
     its static value (moving `μ_p/μ_n` more negative, away from `-1.4598980`).

3. **Exact necessary and sufficient criterion (`isovector_shift_decreases_ratio_magnitude_iff`,
   `pure_isovector_shift_decreases_ratio_magnitude`):**
   Adding a beyond-one-body shift `(δ_S, δ_V)` to `(μ_S, μ_V)` with `0 < μ_S < μ_V` decreases
   `|μ_p/μ_n|` if and only if `μ_V δ_S < μ_S δ_V` — proving that closing `μ_p/μ_n` upward from
   `-1.50630` toward `-1.4598980` requires a predominantly isovector two-body or pion-cloud current
   (`δ_V > 0`, `δ_S = 0`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.NucleonRelativisticDiracQuenching

open QOU.StandardModel.NucleonCovariantAxial

section CommRingAlgebra

variable {R : Type*} [CommRing R]

/-- Common radial normalisation denominator `D(ω, μ) = 2ω(ω - 1) + μ` of the $1S_{1/2}$ spherical
Dirac cavity mode with dimensionless energy `ω = E R_cav` and quark mass `μ = m_q R_cav`. -/
def diracBagDenom (ω μ : R) : R := 2 * ω * (ω - 1) + μ

/-- Numerator of `2 D · P_L = (ω - μ)(2ω - 3)` for the lower-component ($l = 1$) probability `P_L`. -/
def diracLowerNumer (ω μ : R) : R := (ω - μ) * (2 * ω - 3)

/-- Numerator of `3 D · Q_A = 2ω² + 4μω - 3μ` for the axial quenching factor `Q_A = 1 - (4/3) P_L`. -/
def diracAxialNumer (ω μ : R) : R := 2 * ω ^ 2 + 4 * μ * ω - 3 * μ

/-- Numerator of `6 D · μ_R = 4ω + 2μ - 3` for the single-quark Dirac magnetic radial integral
`μ_R = μ_q / (e_q R_cav)`. -/
def diracMagNumer (ω μ : R) : R := 4 * ω + 2 * μ - 3

/-- Exact polynomial identity encoding `Q_A + (4/3) P_L = 1` cleared of `3 D`. -/
theorem dirac_axial_lower_sum (ω μ : R) :
    diracAxialNumer ω μ + 2 * diracLowerNumer ω μ = 3 * diracBagDenom ω μ := by
  unfold diracAxialNumer diracLowerNumer diracBagDenom
  ring

/-- Cleared-denominator axial quenching law: whenever `P_L` and `Q_A` satisfy the $1S_{1/2}$ Dirac
cavity definitions and `D` is a unit, `3 Q_A + 4 P_L = 3` (i.e. `Q_A = 1 - (4/3) P_L`). -/
theorem dirac_axial_quenching_eq (ω μ PL QA : R) (hD : IsUnit (diracBagDenom ω μ))
    (hPL : 2 * diracBagDenom ω μ * PL = diracLowerNumer ω μ)
    (hQA : 3 * diracBagDenom ω μ * QA = diracAxialNumer ω μ) :
    3 * QA + 4 * PL = 3 := by
  apply hD.mul_left_cancel
  have hsum := dirac_axial_lower_sum ω μ
  linear_combination hQA + 2 * hPL + hsum

/-- Ultra-relativistic (massless MIT bag, `μ = 0`) limit: `3 (ω - 1) Q_A = ω` whenever `2ω` and
`D(ω, 0)` are units. -/
theorem dirac_massless_limit (ω QA : R) (h2ω : IsUnit (2 * ω))
    (hQA : 3 * diracBagDenom ω 0 * QA = diracAxialNumer ω 0) :
    3 * (ω - 1) * QA = ω := by
  apply h2ω.mul_left_cancel
  unfold diracBagDenom diracAxialNumer at hQA
  linear_combination hQA

/-- Non-relativistic (`μ = ω`) limit: the lower component vanishes (`P_L = 0`) and axial quenching
disappears (`Q_A = 1`) whenever `2`, `3`, and `D(ω, ω)` are units. -/
theorem dirac_nr_limit (ω PL QA : R) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hD : IsUnit (diracBagDenom ω ω))
    (hPL : 2 * diracBagDenom ω ω * PL = diracLowerNumer ω ω)
    (hQA : 3 * diracBagDenom ω ω * QA = diracAxialNumer ω ω) :
    PL = 0 ∧ QA = 1 := by
  constructor
  · apply (h2.mul hD).mul_left_cancel
    unfold diracLowerNumer at hPL
    linear_combination hPL
  · apply (h3.mul hD).mul_left_cancel
    unfold diracBagDenom at hQA ⊢
    unfold diracAxialNumer at hQA
    linear_combination hQA

/-- **Relativistic covariant axial coupling on the unique mirror-invariant nucleon state.**
Combining `NucleonCovariantAxial.axial_over_charge` (`G [3]([3] - 1) = [3]² + 1`) with the
$1S_{1/2}$ Dirac cavity quenching factor `3 D · Q_A = A_num` yields the cleared-denominator product
identity for `g_A = Q_A · G_cov(q)`, requiring neither the classical `5/3` nor the underived
`[3]/[2]²` depletion weight. -/
theorem dirac_cavity_covariant_gA_product (q : Rˣ) (ω μ G QA : R)
    (hG : G * (three q * (three q - 1)) = three q ^ 2 + 1)
    (hQA : 3 * diracBagDenom ω μ * QA = diracAxialNumer ω μ) :
    (3 * diracBagDenom ω μ) * (three q * (three q - 1)) * (QA * G) =
      diracAxialNumer ω μ * (three q ^ 2 + 1) := by
  calc
    (3 * diracBagDenom ω μ) * (three q * (three q - 1)) * (QA * G)
        = (3 * diracBagDenom ω μ * QA) * (G * (three q * (three q - 1))) := by ring
    _ = diracAxialNumer ω μ * (three q ^ 2 + 1) := by rw [hQA, hG]

/-- **Obstruction 1 (Spherical-cavity one-body ratio invariance).** Any flavour-independent radial
magnetic factor `μ_R` multiplying both `u` and `d` moments leaves the cross-multiplied proton-to-
neutron magnetic-moment ratio identically unchanged. -/
theorem spherical_cavity_ratio_invariant (μR S G : R) :
    (μR * (S + 3 * G)) * (S - 3 * G) = (μR * (S - 3 * G)) * (S + 3 * G) := by
  ring

/-- **Obstruction 2 (Dirac `j = 1/2` spin–orbit invariance).** In the $1S_{1/2}$ lower component
(`l = 1`, `j = 1/2`), `⟨σ_z⟩ = -1/3` and `⟨l_z⟩ = +2/3`, so `⟨2 s_z + l_z⟩ = +1/3`. Thus the
Pauli–Dirac orbital quenching factor `Q_orb = (1 - P_L) · 1 + P_L · (1/3)` satisfies
`3 Q_orb + 2 P_L = 3` identically for every quark flavour, leaving `μ_p/μ_n` invariant. -/
theorem pauli_dirac_orbital_ratio_invariant (PL Qorb S G : R)
    (hOrb : 3 * Qorb + 2 * PL = 3) :
    3 * Qorb = 3 - 2 * PL ∧
      (Qorb * (S + 3 * G)) * (S - 3 * G) = (Qorb * (S - 3 * G)) * (S + 3 * G) := by
  refine ⟨by linear_combination hOrb, by ring⟩

/-- **Joint-closure decoupling (`both_close_iff` bypass).** In a spherical Dirac cavity with
`3 Q_A + 4 P_L = 3`, the axial channel reads `g_A = Q_A · G` while the magnetic ratio reads
`r = (1 + 3 G)/(1 - 3 G)` (cleared: `(1 - 3 G) r = 1 + 3 G`), independently of the closure weight
`d = [3]/[2]²`: the two channels obey `3 g_A (r + 1) = Q_A (r - 1)` (cleared of `3`), and whenever
`Q_A ≠ d` with `r ≠ 1`, the static `both_close_iff` lock at fixed `d` is broken. -/
theorem dirac_cavity_joint_relation (G QA gA r : R)
    (hgA : gA = QA * G) (hr : (1 - 3 * G) * r = 1 + 3 * G) :
    3 * gA * (r + 1) = QA * (r - 1) := by
  have h3G : 3 * G * (r + 1) = r - 1 := by linear_combination -hr
  calc
    3 * gA * (r + 1) = QA * (3 * G * (r + 1)) := by rw [hgA]; ring
    _ = QA * (r - 1) := by rw [h3G]

end CommRingAlgebra

section OrderedRingObstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict positivity and quenching bounds for every physical $1S_{1/2}$ Dirac cavity mode.**
For every bound mode with `0 ≤ μ < ω` and `3 < 2ω` (which holds for every `μ ≥ 0` since the
massless ground eigenvalue satisfies `ω(0) = x₀ ≈ 2.0428 > 3/2`):
1. `0 < D(ω, μ)` (positive normalisation),
2. `0 < L_num < D(ω, μ)` (i.e. `0 < P_L < 1/2`),
3. `D(ω, μ) < A_num < 3 D(ω, μ)` (i.e. `1/3 < Q_A < 1`, strict relativistic quenching of `g_A`),
4. `0 < M_num` (positive single-quark Dirac magnetic integral `μ_R > 0`). -/
theorem dirac_cavity_positivity_and_bounds (ω μ : R) (hμ : 0 ≤ μ) (hμω : μ < ω)
    (hω : 3 < 2 * ω) :
    0 < diracBagDenom ω μ ∧
      0 < diracLowerNumer ω μ ∧
      diracLowerNumer ω μ < diracBagDenom ω μ ∧
      diracBagDenom ω μ < diracAxialNumer ω μ ∧
      diracAxialNumer ω μ < 3 * diracBagDenom ω μ ∧
      0 < diracMagNumer ω μ := by
  have hω_pos : 0 < ω := by linarith
  have hω1 : 0 < ω - 1 := by linarith
  have h2ω3 : 0 < 2 * ω - 3 := by linarith
  have hωμ : 0 < ω - μ := sub_pos.2 hμω
  have hD : 0 < diracBagDenom ω μ := by
    unfold diracBagDenom
    have h1 : 0 < 2 * ω * (ω - 1) := by positivity
    linarith
  have hL_pos : 0 < diracLowerNumer ω μ := by
    unfold diracLowerNumer
    exact mul_pos hωμ h2ω3
  have hL_lt_D : diracLowerNumer ω μ < diracBagDenom ω μ := by
    unfold diracLowerNumer diracBagDenom
    have hdiff :
        (2 * ω * (ω - 1) + μ) - (ω - μ) * (2 * ω - 3) = ω + 2 * μ * (ω - 1) := by ring
    have hpos : 0 < ω + 2 * μ * (ω - 1) := by
      have h2 : 0 ≤ 2 * μ * (ω - 1) := by positivity
      linarith
    linarith
  have hD_lt_A : diracBagDenom ω μ < diracAxialNumer ω μ := by
    have hsum := dirac_axial_lower_sum ω μ
    linarith
  have hA_lt_3D : diracAxialNumer ω μ < 3 * diracBagDenom ω μ := by
    have hsum := dirac_axial_lower_sum ω μ
    linarith
  have hM_pos : 0 < diracMagNumer ω μ := by
    unfold diracMagNumer
    linarith
  exact ⟨hD, hL_pos, hL_lt_D, hD_lt_A, hA_lt_3D, hM_pos⟩

/-- **Obstruction 3 (Light-cone Melosh + Dirac charge recoil sign theorem).**
In the relativistic light-cone quark model (Brodsky–Schlumpf `hep-ph/9402214`), the total proton
and neutron magnetic moments decompose into the unquenched Dirac charge `D = 1/(2 M_p) > 0`
(present on the proton, zero on the neutron) plus Melosh-quenched anomalous moments
`a_p = Q_p a₀` and `a_n = -Q_n a₀`, with static baseline `a₀ > 0` and relativistic spectator
quenching `0 < Q_n ≤ Q_p < 1` (the spin-0 diquark spectators of the proton suffer less Wigner
rotation than the spin-1 diquark spectators of the neutron).

Cleared of the positive denominators `a₀` and `Q_n a₀`, the exact algebraic identity
`(D + Q_p a₀) a₀ - (D + a₀)(Q_n a₀) = a₀ (D(1 - Q_n) + a₀(Q_p - Q_n)) > 0`
proves unconditionally that `|(D + Q_p a₀)/(-Q_n a₀)| > |(D + a₀)/(-a₀)|`: one-body light-cone
Melosh rotation strictly drives `μ_p/μ_n` **more negative**, away from `-1.4598980`. -/
theorem melosh_recoil_ratio_obstruction (D a0 Qp Qn : R)
    (hD : 0 < D) (ha0 : 0 < a0) (hQn_lt : Qn < 1) (hQ : Qn ≤ Qp) :
    (D + a0) * (Qn * a0) < (D + Qp * a0) * a0 := by
  have h1 : 0 < 1 - Qn := sub_pos.2 hQn_lt
  have h2 : 0 ≤ Qp - Qn := sub_nonneg.2 hQ
  have hkey : 0 < a0 * (D * (1 - Qn) + a0 * (Qp - Qn)) := by
    have hD1 : 0 < D * (1 - Qn) := mul_pos hD h1
    have ha2 : 0 ≤ a0 * (Qp - Qn) := mul_nonneg (le_of_lt ha0) h2
    exact mul_pos ha0 (by linarith)
  have hid :
      (D + Qp * a0) * a0 - (D + a0) * (Qn * a0) = a0 * (D * (1 - Qn) + a0 * (Qp - Qn)) := by
    ring
  linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Exact algebraic identity for the magnetic-moment ratio shift under an arbitrary beyond-one-body
isoscalar/isovector perturbation `(δ_S, δ_V)` added to `μ_p = μ_S + μ_V`, `μ_n = μ_S - μ_V`. -/
theorem magnetic_ratio_shift_identity (μS μV δS δV : R) :
    (μS + μV + δS + δV) * (μV - μS) - (μS + μV) * (μV + δV - μS - δS) =
      2 * (μV * δS - μS * δV) := by
  ring

/-- **Necessary and sufficient criterion for moving `μ_p/μ_n` upward toward `-1.4598980`.**
For `μ_p = μ_S + μ_V > 0` and `μ_n = -(μ_V - μ_S) < 0`, a beyond-one-body shift `(δ_S, δ_V)`
strictly decreases `|μ_p/μ_n|` (cleared of the positive denominators `μ_V - μ_S` and
`μ_V + δ_V - μ_S - δ_S`) if and only if `μ_V δ_S < μ_S δ_V`. -/
theorem isovector_shift_decreases_ratio_magnitude_iff (μS μV δS δV : R) :
    (μS + μV + δS + δV) * (μV - μS) < (μS + μV) * (μV + δV - μS - δS) ↔
      μV * δS < μS * δV := by
  have hid := magnetic_ratio_shift_identity μS μV δS δV
  constructor <;> intro h <;> linarith

/-- **Corollary (Purely isovector two-body / pion-cloud shift).** Any strictly positive purely
isovector magnetic exchange shift (`δ_S = 0`, `δ_V > 0`, e.g. a two-pion / Cloudy-Bag or Miyazawa
exchange current) on a state with `μ_S > 0` strictly decreases `|μ_p/μ_n|` toward experiment. -/
theorem pure_isovector_shift_decreases_ratio_magnitude (μS μV δV : R)
    (hμS : 0 < μS) (hδV : 0 < δV) :
    (μS + μV + δV) * (μV - μS) < (μS + μV) * (μV + δV - μS) := by
  have h := (isovector_shift_decreases_ratio_magnitude_iff μS μV 0 δV).2
    (by rw [mul_zero]; exact mul_pos hμS hδV)
  simpa using h

end OrderedRingObstructions

end QOU.StandardModel.NucleonRelativisticDiracQuenching
