import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import QOU.Observations.BohrModel

/-!
# QOU.Observations.BohrKineticScale — the kinetic scale `2 m τ = ħ²` from the Dirac operator

Ring-first, no measured value, no fraction.  Item (3) of `conj:bohr-model-closure` asks for the
kinetic coefficient `τ` of the Bohr scale balance with `2 m τ = ħ²`.  The Pauli elimination of
`DiracCoulombReduction.resolvent_two_terms` gives the leading kinetic term `u T²`, where `u` is an
inverse of twice the rest energy, `u (2M) = 1`.  Write the rest energy as `M = m c²` and the
Clifford part as `T = (c ħ) X`, where `X` is the Clifford operator in wavenumber units
(momentum `p = ħ k`, so `T = c σ·p = (c ħ) σ·k`).  Then

  `u T² = τ X²`   with   `τ = u c² ħ²`,   and   `2 m τ = ħ²`.

So the factor `½` and the mass in the kinetic scale both come from the Dirac operator: the `½` is
the `2` in `2M`, the excess of `E + M` over `ε` in the small-component denominator.  What stays a
premise is that the Dirac mass of the bound particle is the electron unit `m_e`.

1. `leading_kinetic_rescale`: `u ((cħ) X)((cħ) X) = (u c² ħ²) (X X)` in any `R`-algebra.
2. `kinetic_scale_of_dirac`: `u (2 m c²) = 1 → 2 m (u c² ħ²) = ħ²`.
3. `bohrScaleHypotheses_of_dirac`: the structure `BohrModel.BohrScaleHypotheses` built from the
   Dirac inverse `u` and the Coulomb scale; its `kinetic` field is item 2.
4. `bohr_radius_of_dirac`: with those hypotheses, `m α c r₁ = ħ` and `2 E₁ = −α² m c²`.
-/

namespace QOU.Observations.BohrKineticScale

open QOU.Observations.BohrModel

section Operator

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The leading kinetic term in wavenumber units.**  With `T = (c ħ) X`,
`u T² = (u c² ħ²) X²`. -/
theorem leading_kinetic_rescale (u c ħ : R) (X : A) :
    u • (((c * ħ) • X) * ((c * ħ) • X)) = (u * c ^ 2 * ħ ^ 2) • (X * X) := by
  rw [smul_mul_smul_comm, smul_smul]
  congr 1
  ring

end Operator

variable {K : Type*} [CommRing K]

/-- **The kinetic scale from the Dirac inverse.**  If `u` inverts twice the rest energy
`m c²`, then `τ = u c² ħ²` satisfies `2 m τ = ħ²`. -/
theorem kinetic_scale_of_dirac (m c ħ u : K) (hu : u * (2 * (m * c ^ 2)) = 1) :
    2 * m * (u * c ^ 2 * ħ ^ 2) = ħ ^ 2 := by
  linear_combination ħ ^ 2 * hu

/-- **The Bohr scale hypotheses from the Dirac operator.**  The kinetic field is no longer an
input: it is `kinetic_scale_of_dirac`.  The Coulomb field `κ = α ħ c` is still taken as the
definition of `κ`. -/
def bohrScaleHypotheses_of_dirac (m c ħ α u : K) (hħ : IsUnit ħ)
    (hu : u * (2 * (m * c ^ 2)) = 1) : BohrScaleHypotheses K where
  τ := u * c ^ 2 * ħ ^ 2
  κ := α * ħ * c
  mass := m
  hbar := ħ
  c := c
  α := α
  hbar_unit := hħ
  kinetic := kinetic_scale_of_dirac m c ħ u hu
  coulomb := rfl

/-- **The Bohr radius and the Hartree energy from the Dirac inverse.**  With `u (2 m c²) = 1`
and `κ = α ħ c`: `m α c r₁ = ħ` and `2 E₁ = −α² m c²`. -/
theorem bohr_radius_of_dirac (m c ħ α u : K) (hħ : IsUnit ħ) (hc : IsUnit c) (hα : IsUnit α)
    (h2 : IsUnit (2 : K)) (hu : u * (2 * (m * c ^ 2)) = 1) :
    m * α * c * bohrRadius (u * c ^ 2 * ħ ^ 2) (α * ħ * c) 1 = ħ
      ∧ 2 * bohrLevel (u * c ^ 2 * ħ ^ 2) (α * ħ * c) 1 = -α ^ 2 * m * c ^ 2 := by
  have hτ : IsUnit (u * c ^ 2 * ħ ^ 2) :=
    ((IsUnit.of_mul_eq_one (a := u) _ hu).mul (hc.pow 2)).mul (hħ.pow 2)
  have hκ : IsUnit (α * ħ * c) := (hα.mul hħ).mul hc
  have h := bohr_physical_reading (bohrScaleHypotheses_of_dirac m c ħ α u hħ hu) h2 hτ hκ
  exact ⟨h.2, h.1⟩

end QOU.Observations.BohrKineticScale
