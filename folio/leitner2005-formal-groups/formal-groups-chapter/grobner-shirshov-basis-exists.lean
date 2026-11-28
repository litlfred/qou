/-!
# Presentation of `Dist(G)` (Prop. 2.4) and PBW for splays (Thm. 1.9)

Sibling documentation for content block
[`thm:grobner-shirshov-basis-exists`](grobner-shirshov-basis-exists.md): Proposition 2.4 and
Theorem 1.9 of arXiv:math/0602138, both proved sorry-free over `[CommRing R]`:

* **Proposition 2.4** (`Leitner2005.dist_groebner_shirshov_presentation` in
  [`Leitner2005/FormalGroups.lean`](../lean/Leitner2005/FormalGroups.lean), built on
  `Leitner2005.DistPresentation.DistPresentationData.prop_2_4_gs_and_bijective` and
  `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` in
  [`Leitner2005/DistPresentation.lean`](../lean/Leitner2005/DistPresentation.lean)):
  for the relations `f_η = η^p − F(η)` and `g_{η,ζ} = η ζ − ζ η − π̃(η, ζ)` (`rank ζ < rank η`)
  under graded-lex order (`weightedOrderWF`), the leading monomials are `η^p` and `η ζ` with
  unit leading coefficient `1`, the normal-form monomials are the `p`-restricted non-decreasing
  words, `Σ = {f_η, g_{η,ζ}}` is a `IsGrobnerShirshovBasis`, and the canonical map induces an
  `R`-algebra isomorphism `TX / I ≃ₐ[R] DistConvAlg G` (with division-free non-vacuity witness
  `Leitner2005.DistPresentation.prop_2_4_nonvacuous`).
* **Theorem 1.9** (`Leitner2005.splay_pbw_basis` in
  [`Leitner2005/FormalGroups.lean`](../lean/Leitner2005/FormalGroups.lean), from
  `QOU.FormalGroups.PBW.splay_integrationBasis`): for a splay `T = ∐ᵢ Aᵢ` equipped with a
  strongly filtered Poisson structure, the ordered monomials form an `R`-basis of
  `U = T / (fg − gf − π(f, g))`.

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Thm. 1.9, Prop. 2.4.
-/
