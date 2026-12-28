import QOU.Observations.BohrVacuumRing

/-! # The Bohr scale from the Dirac operator over the vacuum ring: the whole statement -/

set_option autoImplicit false

namespace QOU.Observations.BohrVacuumRing

open CategoryTheory MonoidalCategory MathlibExt QOU.Observations.BohrModel

universe v u

/-- **The Bohr scale from the Dirac operator, every item.** Let `C` be a preadditive monoidal
category with additive tensor product and `k = End 𝟙` its vacuum ring. Let `m, c, ħ, α, u ∈ k` with
`ħ`, `c`, `α`, `2` units and `u (2 m c²) = 1`, and put `τ = u c² ħ²`, `κ = α ħ c`. (1) For every
endomorphism `X` of every object, `u ((c ħ) X)² = τ X²`. (2) `2 m τ = ħ²`. (3) The Bohr balance with
the scales `τ`, `κ` has the ground radius `r₁` with `m α c r₁ = ħ` and the ground level `E₁` with
`2 E₁ = -α² m c²`. -/
theorem bohr_kinetic_scale_every_item {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [Preadditive C] [MonoidalPreadditive C] (m c ħ α u : End (𝟙_ C)) (hħ : IsUnit ħ)
    (hc : IsUnit c) (hα : IsUnit α) (h2 : IsUnit (2 : End (𝟙_ C)))
    (hu : u * (2 * (m * c ^ 2)) = 1) :
    (∀ (Y : C) (X : End Y),
      u • (((c * ħ) • X) * ((c * ħ) • X)) = (u * c ^ 2 * ħ ^ 2) • (X * X)) ∧
    2 * m * (u * c ^ 2 * ħ ^ 2) = ħ ^ 2 ∧
    (m * α * c * bohrRadius (u * c ^ 2 * ħ ^ 2) (α * ħ * c) 1 = ħ ∧
      2 * bohrLevel (u * c ^ 2 * ħ ^ 2) (α * ħ * c) 1 = -(α ^ 2 * m * c ^ 2)) := by
  refine ⟨fun Y X => BohrKineticScale.leading_kinetic_rescale u c ħ X,
    BohrKineticScale.kinetic_scale_of_dirac m c ħ u hu, ?_⟩
  have h := BohrKineticScale.bohr_radius_of_dirac m c ħ α u hħ hc hα h2 hu
  exact ⟨h.1, by rw [h.2]; ring⟩

end QOU.Observations.BohrVacuumRing
