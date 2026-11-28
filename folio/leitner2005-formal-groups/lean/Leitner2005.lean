import Leitner2005.DistPresentation
import Leitner2005.FormalGroups
import Leitner2005.StrongMultiplicativity
import Leitner2005.Thesis
import Leitner2005.ThesisConcluding
import Leitner2005.ThesisDist
import Leitner2005.ThesisGS
import Leitner2005.ThesisPending
import Leitner2005.ThesisSkewed

/-!
# `Leitner2005` — Deformation theory of non-commutative formal groups in positive characteristic

Top-level umbrella module for the `leitner2005-formal-groups` folio, which mirrors F. C. Leitner's
2005 University of Arizona thesis [leitner2005]. It re-exports:
* `Leitner2005.Thesis` — the thesis's definitions (deformations, weak deformations, the
  first-order conditions of Def. 3.2.4, DVPS bialgebras, `p`-factorials, 1-geometricity), and the
  proof of erratum E3.9;
* `Leitner2005.DistPresentation` — Gröbner–Shirshov basis and `TX / I ≃ₐ[R] DistConvAlg G`
  presentation of `Dist(G)` (thesis Prop. 5.2.2; Prop. 2.4 of arXiv:math/0602138);
* `Leitner2005.FormalGroups` — the PBW theorem `splay_pbw_basis` (thesis Cor. 3.2.2) and the
  integration theorem `skew_poisson_integrates` (thesis Prop. 6.2.13; Thm. 3.7 of the preprint);
* `Leitner2005.StrongMultiplicativity` — strong multiplicativity (thesis Def. 3.2.4.4) and its
  form on primitive elements.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, hdl:10150/193802.
-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138.
-/
