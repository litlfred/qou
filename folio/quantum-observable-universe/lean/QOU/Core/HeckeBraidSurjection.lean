import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# The braid generators generate the Iwahori–Hecke algebra

`H_n(q)` is generated as a `K`-algebra by the images `σ_i` of the braid generators, so the
algebra map from the group algebra `K[B_n]` (`σ_i ↦ σ_i`, defined when `q` is a unit, since
then each `σ_i` is invertible and the `σ_i` satisfy the braid relations) is surjective.

* `adjoin_σ_eq_top` — `Algebra.adjoin K (range σ) = ⊤`.
The quadratic relation in the corpus normalisation `(σ_i - q)(σ_i + qi) = 0` is
`QOU.SchurWeyl.Hecke.σ_quadratic_factored`.
-/

set_option autoImplicit false

namespace QOU.HeckeBraidSurjection

open QOU.SchurWeyl QOU.SchurWeyl.Hecke

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- **The `σ_i` generate `H_n(q)`.** -/
theorem adjoin_σ_eq_top : Algebra.adjoin K (Set.range (σ K q qi n)) = ⊤ := by
  have h : Set.range (σ K q qi n) = (mk K q qi n) '' Set.range (FreeAlgebra.ι K) := by
    ext x; simp [σ]
  rw [h, ← AlgHom.map_adjoin, FreeAlgebra.adjoin_range_ι, Algebra.map_top,
    AlgHom.range_eq_top]
  exact RingQuot.mkAlgHom_surjective K _

end QOU.HeckeBraidSurjection
