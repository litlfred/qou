---
# qou-rako
$schema: bean/1.0.0
title: 'GAP: UGB Theorem 2 and Buchberger for a general free R-algebra (not only k<G>)'
status: in-progress
type: task
priority: normal
created_at: 2026-12-04T07:07:21Z
updated_at: 2026-12-14T23:38:50Z
parent: qou-1o8n
---

From the 2026-12-04 backfill. Proved: UGB.UnitalGroebner.MainTheorem.theorem2_free (free algebra, S-polynomial hypothesis) and Leitner2005.DistPresentation.compositionDiamond_of_unit_lc. Stated: UGB.UnitalGroebner.Defs (Defs 3.4-5.3 in the paper's generality, incl. IsGroebnerBasis = Def 5.1). Open: (1) Def 5.1 (representation) <=> normal forms are a basis, in k<G>; (2) Theorem 2 and Theorem 8 for an arbitrary free R-algebra with an admissible system; (3) Lemma 6 and Prop 7 in full (only their algebra is in UGB.UnitalGroebner.Errata).


2026-12-04: part (1) done over a field (277a54226): GroebnerShirshov.isGroebnerBasis_iff_isCompl (Def 5.1 ⇔ span of normal words is a complement of (G)), sorry-free. Open: (1) over a general ring R; (2) Theorems 2 and 8 for an arbitrary free R-algebra; (3) Lemma 6 and Prop 7 in full.

- 2026-12-22 claimed by lane 3 of the citation drain (thread "Work the backlog, lane 3 of 3 (evening)"): part (1) over a general commutative ring R. No PR before an owner card.
