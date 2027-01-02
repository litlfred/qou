import BraidKnotOctonion.CrossingGradedMass

/-!
# Crossings carry no graded mass: every item in one theorem

`no_crossing_graded_mass_every_item` states together, with `ξ = D / ħ²`, `ħ = 1 - q⁻¹`, and an
evaluation at `q = 1` where `D` does not vanish: the top coefficient of an expansion in `ξ` of an
element of the ring evaluates to zero; the mass of a braid class times `(1 + ξ)^c` is not in the
ring; and for the Hopf link, independent factors for the two crossings force
`(q² - 1)(q⁶ - 1) = 0`.
-/

namespace QOU.Torsion.CrossingGradedMass

open QOU.Torsion.MassTraceMarkovClass QOU.Torsion.MassClassRingHom

/-- **No mass graded by crossings.** -/
theorem no_crossing_graded_mass_every_item {R K L : Type*} [CommRing R] [CommRing K] [IsDomain K]
    [CharZero K] [CommRing L] {i : R →+* L} (hi : Function.Injective i) (ev : R →+* K)
    (q qi wi : R) (hevq : ev q = 1) (hqi : q * qi = 1) (hw : (1 + q ^ 2) * wi = 1) {D : R} {u : L}
    (hu : i (1 - qi) * u = 1) (hD : ev D ≠ 0) {c : ℕ} (hc : 1 ≤ c) :
    (∀ (M : R) (m : ℕ → R),
      i M = ∑ n ∈ Finset.range (c + 1), (i D * u ^ 2) ^ n * i (m n) → ev (m c) = 0) ∧
    (∀ (w : Fin 2 → R) (hw' : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2)
      (b : BraidClass),
      i (massClass q qi wi hqi w hw' h0 h1 b) * (1 + i D * u ^ 2) ^ c ∉ Set.range i) ∧
    (∀ {A : Type*} [Ring A] [Algebra R A] (τ : A →ₗ[R] R) (g gi : A), g * gi = 1 → gi * g = 1 →
      g * g = (q - qi) • g + 1 → τ 1 = 1 → τ g = q ^ 3 * wi → ∀ η₁ η₂ : R,
        τ (gi * g) = τ (g * g) * η₁ → τ (g * gi) = τ (g * g) * η₂ →
          τ (gi * gi) = τ (g * g) * (η₁ * η₂) → (q ^ 2 - 1) * (q ^ 6 - 1) = 0) := by
  have hc' : c ≠ 0 := by omega
  have hqe : ev qi = 1 := by
    have := congrArg ev hqi
    rwa [map_mul, hevq, one_mul, map_one] at this
  refine ⟨fun M m h => top_coeff_eq_zero hi ev hu (by rw [map_sub, map_one, hqe, sub_self]) hD hc' m h,
    fun w hw' h0 h1 b => ?_, fun τ g gi hg hg' hq h1 hz η₁ η₂ e1 e2 e12 => ?_⟩
  · rintro ⟨M, hM⟩
    exact massClass_ne_exponential hi ev q qi wi hevq hqi w hw' h0 h1 hu hD hc' b M hM
  · exact hopf_not_local τ q qi hqi g gi hg hg' hq h1
      (by rw [hz]; linear_combination q ^ 3 * hw) η₁ η₂ e1 e2 e12

end QOU.Torsion.CrossingGradedMass
