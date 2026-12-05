import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.MassTheory.SaddleQShiftOffset
import QOU.Core.QStep
import QOU.Core.MassVolDensity

/-!
# QOU.Mass.MassVolDensity — Mass = Vol × Density (algebraic core): the archimedean step

The algebraic part of this module lives in `QOU.Core.MassVolDensity` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `h_crossing_eq_two_sinh_log` (kept with it, because their statements or proofs are analytic or use it: `density_borromean_eq_linking_weight`, `delta_leading_eq_closed`, `bracket_2_q`, `bracket_2_q_eq_two_cosh_log`, `mass_proton`, `mass_neutron`, `mass_avg_eq_cosh`, `mass_split_eq_sinh`, `mass_avg_even`, `mass_split_odd`, `binding_mirror_low`, `binding_mirror_high`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 h_crossing_eq_two_sinh_log
-/

namespace QOU.Mass

/-- **P2′ — density agrees with the `5/2 + 3h²/4` linking-weight form.**

    `(3 q² + 4 + 3 q⁻²) / 4 = 5/2 + 3·(q − q⁻¹)² / 4`.

    Hand-check: `(q − q⁻¹)² = q² − 2 + q⁻²`, so `3(q−q⁻¹)²/4 =
    (3q² − 6 + 3q⁻²)/4`, and `5/2 + that = (10 + 3q² − 6 + 3q⁻²)/4 =
    (3q² + 4 + 3q⁻²)/4`. Pure algebra; `field_simp; ring` after `q ≠ 0`.
    This is the bridge between the `q`-power density and the `lwA` form
    (`QOU/BraidKnot/TwoRoutesProtonMass.lean`). -/
theorem density_borromean_eq_linking_weight (q : ℝ) (hq : q ≠ 0) :
    density_borromean q = 5 / 2 + 3 * h_crossing q ^ 2 / 4 := by
  unfold density_borromean h_crossing
  field_simp
  ring

/-- **δ leading agrees with the existing closed polynomial form.**

    `(q − 1)²·(1 − q⁻⁴)/3 = (q − 1)²·(q⁴ − 1)/(3 q⁴)`.

    Pins `delta_leading` to `HadronicMass.delta_m_over_M_N_substrate`
    without importing it. Pure algebra (`field_simp; ring`, `q ≠ 0`). -/
theorem delta_leading_eq_closed (q : ℝ) (hq : q ≠ 0) :
    delta_leading q = (q - 1) ^ 2 * (q ^ 4 - 1) / (3 * q ^ 4) := by
  unfold delta_leading
  field_simp

/-- The doublet quantum integer `[2]_q = q + q⁻¹` (local copy of
    `HadronicMass.bracket_2_q`). -/
noncomputable def bracket_2_q (q : ℝ) : ℝ := q + q⁻¹

/-- **`h = 2·sinh(log q)`** — the Hecke crossing scale is the *odd*
    hyperbolic function of the rapidity `η = log q`. -/
theorem h_crossing_eq_two_sinh_log (q : ℝ) (hq : 0 < q) :
    h_crossing q = 2 * Real.sinh (Real.log q) := by
  unfold h_crossing
  rw [Real.sinh_eq, Real.exp_log hq, Real.exp_neg, Real.exp_log hq]
  ring

/-- **`[2]_q = 2·cosh(log q)`** — the doublet integer is the *even*
    hyperbolic function of the rapidity. At q₀ this is the recurring
    `≈ 2.0109` Hecke/HOMFLY weight. -/
theorem bracket_2_q_eq_two_cosh_log (q : ℝ) (hq : 0 < q) :
    bracket_2_q q = 2 * Real.cosh (Real.log q) := by
  unfold bracket_2_q
  rw [Real.cosh_eq, Real.exp_log hq, Real.exp_neg, Real.exp_log hq]
  ring

/-- Proton mass as a hyperbolic rotation `m₀·e^{−θ}` by the p-n rapidity θ. -/
noncomputable def mass_proton (m0 θ : ℝ) : ℝ := m0 * Real.exp (-θ)

/-- Neutron mass as the opposite rotation `m₀·e^{+θ}`. -/
noncomputable def mass_neutron (m0 θ : ℝ) : ℝ := m0 * Real.exp θ

/-- **Average mass is `m₀·cosh θ`** (EVEN in θ ⇒ carries every even-δ
    correction; the m_avg channel). -/
theorem mass_avg_eq_cosh (m0 θ : ℝ) :
    (mass_proton m0 θ + mass_neutron m0 θ) / 2 = m0 * Real.cosh θ := by
  unfold mass_proton mass_neutron
  rw [Real.cosh_eq]
  ring

/-- **Half the mass split is `m₀·sinh θ`** (ODD in θ ⇒ carries every odd-δ
    correction; the antisymmetric Δ_pn channel). -/
theorem mass_split_eq_sinh (m0 θ : ℝ) :
    (mass_neutron m0 θ - mass_proton m0 θ) / 2 = m0 * Real.sinh θ := by
  unfold mass_proton mass_neutron
  rw [Real.sinh_eq]
  ring

/-- **Parity (even): m_avg is invariant under p↔n (θ ↦ −θ).** Hence a δ²
    correction is parity-allowed on the average. -/
theorem mass_avg_even (m0 θ : ℝ) :
    m0 * Real.cosh (-θ) = m0 * Real.cosh θ := by
  rw [Real.cosh_neg]

/-- **Parity (odd): the split flips sign under p↔n (θ ↦ −θ).** Hence a δ²
    (even) correction is parity-FORBIDDEN on Δ_pn — only odd powers of θ
    (δ¹, δ³, …) may appear. This is the formal statement of the
    quadratic-δ consistency check. -/
theorem mass_split_odd (m0 θ : ℝ) :
    m0 * Real.sinh (-θ) = -(m0 * Real.sinh θ) := by
  rw [Real.sinh_neg]; ring

/-- ³H-side binding as `B₀·e^{−θ_B}`. -/
noncomputable def binding_mirror_low (B0 θB : ℝ) : ℝ := B0 * Real.exp (-θB)

/-- ³He-side binding as `B₀·e^{+θ_B}`. -/
noncomputable def binding_mirror_high (B0 θB : ℝ) : ℝ := B0 * Real.exp θB

/-- **Mirror binding difference is `2·B₀·sinh θ_B`** — the ODD channel: the
    M_λ-gate sidestep. The antisymmetric (difference) content is `sinh`, so
    it is computable from the difference alone, before the absolute average. -/
theorem binding_mirror_difference_eq_sinh (B0 θB : ℝ) :
    binding_mirror_high B0 θB - binding_mirror_low B0 θB
      = 2 * (B0 * Real.sinh θB) := by
  unfold binding_mirror_high binding_mirror_low
  rw [Real.sinh_eq]
  ring

/-- **Mirror binding average is `B₀·cosh θ_B`** — the EVEN channel (the
    absolute scale, which the per-block M_λ gate blocks). -/
theorem binding_mirror_average_eq_cosh (B0 θB : ℝ) :
    (binding_mirror_high B0 θB + binding_mirror_low B0 θB) / 2
      = B0 * Real.cosh θB := by
  unfold binding_mirror_high binding_mirror_low
  rw [Real.cosh_eq]
  ring

/-- **Binding parity (odd):** the mirror difference flips sign under the
    mirror flip `θ_B ↦ −θ_B`. Hence — exactly as for the p-n mass split — a
    δ² (even) correction is parity-FORBIDDEN on ΔB and allowed only on the
    (M_λ-gated) average. The quadratic-δ consistency check, for binding. -/
theorem binding_difference_odd (B0 θB : ℝ) :
    B0 * Real.sinh (-θB) = -(B0 * Real.sinh θB) := by
  rw [Real.sinh_neg]; ring

/-- SU(2)_q fundamental Weyl character `χ_{1/2}(η) = sinh(2η)/sinh η`
    (the j=½ doublet; `[2]_q` at `q = e^η`). -/
noncomputable def su2_fundamental_character (η : ℝ) : ℝ :=
  Real.sinh (2 * η) / Real.sinh η

/-- **The fundamental SU(2)_q character is the U(1) doublet `2 cosh η`.**
    This is the bridge: the abelian cosh is the j=½ SU(2) character, so the
    recurring `[2]_q ≈ 2.0109` weight is simultaneously the doublet
    SU(2) character and `2 cosh(log q₀)`. -/
theorem su2_fundamental_eq_two_cosh (η : ℝ) (hη : Real.sinh η ≠ 0) :
    su2_fundamental_character η = 2 * Real.cosh η := by
  unfold su2_fundamental_character
  rw [Real.sinh_two_mul]
  field_simp

/-- SO(3)_q adjoint (vector, j=1) Weyl character `χ_1(η) = sinh(3η)/sinh η`
    (the `[3]_q` quantum integer at `q = e^η`). The lowest integer-spin
    irrep, i.e. the lowest one descending through SO(3) = SU(2)/ℤ₂. -/
noncomputable def so3_adjoint_character (η : ℝ) : ℝ :=
  Real.sinh (3 * η) / Real.sinh η

/-- Closed form `[3]_q = 4 cosh²η − 1` (for `sinh η ≠ 0`), via
    `sinh(3η) = sinh η · (4 sinh²η + 3)` and `sinh²η = cosh²η − 1`. -/
theorem so3_adjoint_eq_four_cosh_sq_sub_one (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = 4 * Real.cosh η ^ 2 - 1 := by
  unfold so3_adjoint_character
  have hnum : Real.sinh (3 * η) = Real.sinh η * (4 * Real.sinh η ^ 2 + 3) := by
    rw [Real.sinh_three_mul]; ring
  rw [hnum, mul_comm, mul_div_assoc, div_self hη, mul_one, Real.sinh_sq]
  ring

/-- **The SO(3)_q adjoint is the Chebyshev square of the SU(2)_q doublet:
    `[3]_q = [2]_q² − 1`.** This is the ℤ₂-quotient level structure —
    the j=1 (integer-spin) character is the symmetric-square-minus-trivial
    of the j=½ doublet, the lowest irrep surviving SO(3) = SU(2)/ℤ₂. -/
theorem so3_adjoint_eq_chebyshev (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = su2_fundamental_character η ^ 2 - 1 := by
  rw [so3_adjoint_eq_four_cosh_sq_sub_one η hη, su2_fundamental_eq_two_cosh η hη]
  ring

/-- The SO(3)_q adjoint in the U(1) hyperbolic shadow: `[3]_q = 1 + 2 cosh(2η)`. -/
theorem so3_adjoint_eq_one_plus_two_cosh_two (η : ℝ) (hη : Real.sinh η ≠ 0) :
    so3_adjoint_character η = 1 + 2 * Real.cosh (2 * η) := by
  rw [so3_adjoint_eq_four_cosh_sq_sub_one η hη, Real.cosh_two_mul, Real.sinh_sq]
  ring

end QOU.Mass
