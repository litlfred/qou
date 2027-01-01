import QOU.Transcendental.HyperbolicVolume.CentralIsometry

/-!
# QOU.TorusLinks: torus links are not hyperbolic

A complete hyperbolic structure on `X` is a surjective covering `H³ → X` whose fibres are orbits of isometries over `X`. It
has finite volume when a measurable set of finite volume in `H³` covers `X`.

* The complement of the torus link `z^p = w^q` in `S³` has no complete hyperbolic structure of finite volume, so its
  volume is `0` by convention.
* The same holds for the zero set of every continuous weighted homogeneous function of nonzero degree on `ℂ²`.
* The same holds for every space whose fundamental group has a nontrivial centre.

**Ground ring**: `ℝ` and `ℂ`, because the links lie in `S³` and the structure is that of `H³`.

LaTeX label: `prop:torus-links-not-hyperbolic`
-/

namespace QOU.TorusLinks

open QOU.HyperbolicVolume

/-- **Torus links are not hyperbolic**, with the two general statements. -/
-- Ref: [leitner2026] prop:torus-links-not-hyperbolic
theorem torus_links_not_hyperbolic :
    (∀ p q : ℕ, p ≠ 0 → q ≠ 0 → ¬ IsHyperbolicOfFiniteVolume ((torusLink p q)ᶜ : Set S3) ∧
      ∀ v : ℝ, IsLinkVolume (torusLink p q) v ↔ v = 0) ∧
    (∀ (f : ℂ × ℂ → ℂ) (a b d : ℤ), Continuous f → d ≠ 0 →
      (∀ (l : Circle) (z w : ℂ), f ((l ^ a : Circle) * z, (l ^ b : Circle) * w) = (l ^ d : Circle) * f (z, w)) →
      ¬ IsHyperbolicOfFiniteVolume (({x : S3 | f (WithLp.ofLp x.1) = 0})ᶜ : Set S3)) ∧
    (∀ (G E X : Type) [Group G] [TopologicalSpace E] [TopologicalSpace X] [MulAction G E] [ContinuousConstSMul G E]
      [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] (P : E → X), IsCoveringMap P → Function.Surjective P →
      (∀ e e', P e = P e' ↔ ∃ g : G, g • e = e') → (∀ (g : G) (e : E), g • e = e → g = 1) →
      (∃ c : G, (∀ g, g * c = c * g) ∧ c ≠ 1) → ¬ IsHyperbolicOfFiniteVolume X) :=
  ⟨fun _ _ hp hq => ⟨torusLink_not_hyperbolic hp hq, fun _ => isLinkVolume_torusLink hp hq⟩, fun _ _ _ _ hf hd hw => not_hyperbolic_of_weighted_homogeneous hf hd hw,
    fun _ _ _ _ _ _ _ _ _ _ _ hP hPs hfib hfree ⟨_, hc, hc1⟩ => not_hyperbolic_of_central hP hPs hfib hfree hc hc1⟩

end QOU.TorusLinks
