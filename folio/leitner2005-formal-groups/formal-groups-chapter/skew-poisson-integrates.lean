/-!
# `Leitner2005.skew_poisson_integrates` — Integration theorem (Thm. 3.7)

Sibling documentation for content block [`thm:skew-poisson-integrates`](skew-poisson-integrates.md):
Theorem 3.7 of arXiv:math/0602138, proved sorry-free over `[CommRing R]`:

* **Construction step** (`Leitner2005.integration_commutator` in
  [`Leitner2005/FormalGroups.lean`](../lean/Leitner2005/FormalGroups.lean)): in `U = T / J`
  (`J = (fg − gf − π(f, g))`), the bracket becomes the commutator.
* **Full Theorem 3.7** (`Leitner2005.skew_poisson_integrates` in
  [`Leitner2005/FormalGroups.lean`](../lean/Leitner2005/FormalGroups.lean), from
  `QOU.FormalGroups.PBW.formalGroup_of_splay`): for a splay `T = ∐ᵢ Aᵢ` of divided-power
  commutative bialgebras equipped with a strongly filtered, strongly multiplicative
  counit-preserving Poisson structure `ρ`, the quotient `U = T / J` has PBW basis
  `δ^J = ∏_{i increasing} [ιᵢ bᵢ(Jᵢ)]` and carries a formal group law `G : FormalGroupLaw R I`
  whose Cartier series is `G.F` and whose convolution `conv G` is the product of `U`
  (`U ≅ Dist(G)`).

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Thm. 3.7.
-/
