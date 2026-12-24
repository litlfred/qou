import QOU.Transcendental.MathlibExt.StableCohomology.StableRestrictBijective

/-!
# The cohomology of arithmetic groups in the stable range

Let `K` be a number field, let `Γ` be a subgroup of `GL_{n+1}(K)` that is commensurable with
`GL_{n+1}(𝓞)`, and let `E` be a real Hilbert space.  In a range of degrees that grows with `n`,
the map from the basic alternating forms with values in `E` to `H^{q+1}(Γ; E)` is bijective.

The space of basic forms does not depend on `Γ`, and the map is natural in `Γ`.  So in the same
range each homomorphism `Γ' → Γ` that is the restriction of a conjugation of `GL_{n+1}(K)` induces
an isomorphism in cohomology.  In particular this holds for the inclusion of a subgroup of finite
index.

* `GeneralLinear.stable_classes_bijective`: the basic forms give the cohomology.
* `GeneralLinear.stable_restrict_bijective`: homomorphisms given by a conjugation.
* `GeneralLinear.stable_inclusion_bijective`: inclusions.

Archimedean step: T3 `GeneralLinear.stable_inclusion_bijective`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares NumberField Module

variable {K : Type} [Field K] [NumberField K]
  (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

variable {n : ℕ} {Γ Γ' : Subgroup (GLK K (Fin (n + 1)))}
  (hΓ : Γ.Commensurable (integerGroup K (Fin (n + 1))))
  (hΓ' : Γ'.Commensurable (integerGroup K (Fin (n + 1)))) {q : ℕ}
variable (hq : 16 * (q + 1) < n * finrank ℚ K)
  (hn : ∀ w : Places K, 4 * (q + 1) <
    if finrank ℝ (PlaceField w) = 1 then n + 3 else 2 * (n + 1))

include hΓ hΓ' hq hn in
/-- **Restriction to a commensurable subgroup is an isomorphism in the stable range.** -/
theorem stable_inclusion_bijective (h : Γ' ≤ Γ) :
    Function.Bijective (groupCohomology.restrict ℝ (Subgroup.inclusion h) E (q + 1)) :=
  stable_restrict_bijective E hΓ hΓ' hq hn (g := 1) fun γ =>
    (one_mul (γ : GLK K (Fin (n + 1)))).trans (mul_one _).symm

end MathlibExt.GeneralLinear
