import Fred2005.DistPresentation
import Fred2005.FormalGroups
import Fred2005.StrongMultiplicativity

/-!
# `Fred2005` — Non-Commutative Formal Groups in Positive Characteristic

Top-level umbrella module re-exporting:
* `Fred2005.DistPresentation` — Gröbner–Shirshov basis and `TX / I ≃ₐ[R] DistConvAlg G`
  presentation of `Dist(G)` (Prop. 2.4 of arXiv:math/0602138) and `(i) ⟺ (iii)`
  Composition–Diamond equivalence (`compositionDiamond_of_unit_lc`);
* `Fred2005.FormalGroups` — chapter-level definitions and Theorems 1.9 (`splay_pbw_basis`)
  and 3.7 (`skew_poisson_integrates`);
* `Fred2005.StrongMultiplicativity` — Def. 1.11 and Remark 1.12 on primitive elements.

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138.
-/
