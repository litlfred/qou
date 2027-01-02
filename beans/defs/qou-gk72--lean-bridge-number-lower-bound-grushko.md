---
# qou-gk72
$schema: bean/1.0.0
title: 'Formalise in Lean the lower bound b(L) >= 2A+1 of prop:canonical-closure-torus-chain (double branched cover, Wada, Grushko)'
status: todo
type: task
priority: normal
parent: qou-pcit
tags:
    - result-completeness
    - lean-formalisation
created_at: 2027-01-02T10:45:00Z
updated_at: 2027-01-02T10:45:00Z
---

The lower bound uses the double cover of the 3-sphere branched over the closure. In Lean: the chain decomposition (QOU.MassTheory.NucleonChain) and the colourings with non-commuting quotients (QOU.MassTheory.NucleonCover.nucleon_coloring). Not in Lean: (1) an m-bridge position gives m-1 generators of the group of the cover; (2) the cover of a connected sum is a connected sum; (3) Wada: the core group is the group of the cover times Z (Przytycki, math/0608172, Thm 3.6); (4) Grushko: the rank of a free product is the sum of the ranks; (5) the upper bound prop:canonical-closure-bridge-upper-bound. Points 1 to 3 can be replaced by a combinatorial argument on the core group of a braid closure with m meridian-type generators, which leaves only Grushko. Follows qou-72du. Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed with the 20 verdicts on the mass-archimedean-realisation chapter (owner card tap 2027-01-02 10:11:57Z, "Yes, apply all the verdicts").

## Done when

Lean proves b(L) = 2A+1 for both branches and every flavour sequence, and lean.ref points at it.
