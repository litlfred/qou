import QOU.BraidsAndKnots.HeckeFoldHalfTwist

/-!
# The half twist and the diagram fold: every item in one theorem

`half_twist_every_item` states together: in every monoid with elements that satisfy the braid
relations and far commutation, the positive half twist `Δ` moves the generators past itself in the
reversed order; in the Hecke algebra it does so for every element through the fold `θ`, and `Δ²` is
central; and for invertible `q` it is a unit, `θ x = Δ x Δ⁻¹`, and the elements fixed by `θ` are the
ones that commute with `Δ`.
-/

namespace QOU.BraidsAndKnots.HalfTwist

open QOU.Hecke QOU.Hecke.IwahoriHecke

/-- **The half twist and the diagram fold.** -/
theorem half_twist_every_item :
    (∀ {A : Type*} [Monoid A] (n : ℕ) (g : ℕ → A), IsBraidFamily n g → ∀ a < n,
      garside g n * g a = g (n - 1 - a) * garside g n) ∧
    (∀ {K : Type*} [CommRing K] (q : K) (n : ℕ),
      (∀ i : Fin n, halfTwist K q n * σ K q n i = σ K q n i.rev * halfTwist K q n) ∧
      ∀ θ : IwahoriHecke K q n →ₐ[K] IwahoriHecke K q n, (∀ i, θ (σ K q n i) = σ K q n i.rev) →
        (∀ x, halfTwist K q n * x = θ x * halfTwist K q n) ∧
        (∀ x, halfTwist K q n * halfTwist K q n * x = x * (halfTwist K q n * halfTwist K q n)) ∧
        (IsUnit q → ∃ u : (IwahoriHecke K q n)ˣ, (u : IwahoriHecke K q n) = halfTwist K q n ∧
          (∀ x, θ x = u * x * (u⁻¹ : (IwahoriHecke K q n)ˣ)) ∧
          ∀ x, θ x = x ↔ x * halfTwist K q n = halfTwist K q n * x)) := by
  refine ⟨fun n g hg a ha => garside_mul_gen hg n a le_rfl ha, fun {K} _ q n =>
    ⟨halfTwist_mul_σ K q n, fun θ hθ => ⟨halfTwist_mul_eq_fold_mul K q n θ hθ,
      halfTwist_sq_commute K q n θ hθ, fun hq => ?_⟩⟩⟩
  letI := hq.invertible
  obtain ⟨u, hu⟩ := halfTwist_isUnit K q n
  refine ⟨u, hu, fun x => ?_, fun x =>
    (fold_fixed_iff_commute K q n θ hθ x).trans ⟨Eq.symm, Eq.symm⟩⟩
  rw [hu, halfTwist_mul_eq_fold_mul K q n θ hθ, ← hu, Units.mul_inv_cancel_right]

end QOU.BraidsAndKnots.HalfTwist
