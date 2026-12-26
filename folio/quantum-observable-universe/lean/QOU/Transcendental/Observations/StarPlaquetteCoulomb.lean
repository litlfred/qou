import QOU.Electromagnetism.StarPlaquetteField
import QOU.Transcendental.Observations.StaticStarGreen

/-!
# The photon field of a charge at rest on the star lattice falls off as 1/r

`star_plaquette_coulomb`: the field equation of the plaquette action on the four-dimensional star
lattice, with a unit charge at rest along `p₀` as its source, has a solution on the links of `p₀`
that is static and equals `1/(4π|x|)` up to `C |v|⁻³`.

This joins `StarPlaquetteField.static_equation` (the whole field equation reduces to the
nearest-neighbour Laplacian) with `static_star_coulomb`. So "nearest neighbours with equal weights"
is a consequence of the plaquette action, not a separate hypothesis. The action, the linear coupling
and the direction of rest along `p₀` stay hypotheses. The scale is that of the action.

Archimedean step: T3 star_plaquette_coulomb
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.StarPlaquetteCoulomb

open QOU.Observations.StaticLatticeReduction QOU.Electromagnetism.StarPlaquetteField Real

/-- **The field of a charge at rest.** -/
theorem star_plaquette_coulomb :
    ∃ g : (Fin 3 → ℤ) → ℝ,
      (∀ a x, div starStep (static (g ∘ restCoord)) a x
        = if a = 0 then if restCoord x = 0 then 1 else 0 else 0) ∧
      ∃ C, 0 < C ∧ ∀ v : Fin 3 → ℤ, v ≠ 0 →
        |g v - 1 / (4 * π * √(∑ b, (position v b : ℝ) ^ 2))|
          ≤ C * (∑ i, (v i : ℝ) ^ 2) ^ (-(3 / 2) : ℝ) := by
  obtain ⟨g, hg, hC⟩ := StaticStarGreen.static_star_coulomb
  refine ⟨g, fun a x => ?_, hC⟩
  have h0 : restCoord (starStep 0) = 0 := by decide
  rw [static_equation starStep _ (fun y => by simp [h0]) a x]
  exact if_congr Iff.rfl (hg x) rfl

end QOU.Transcendental.Observations.StarPlaquetteCoulomb
