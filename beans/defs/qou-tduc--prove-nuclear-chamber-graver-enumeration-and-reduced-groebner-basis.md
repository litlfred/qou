---
# qou-tduc
$schema: bean/1.0.0
title: 'Prove or refute the Graver/Gröbner-fan enumeration of A_0 and that G_phys is the reduced Gröbner basis on C_phys (conj:nuclear-chamber-graver-enumeration)'
status: completed
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-15T16:00:00Z
---

Split from prop:nuclear-chamber-groebner-basis items 1, 2 and 4 by the 2026-12-11 result-completeness drain (owner standing rule 1, verbatim "Yes, standing rule (Recommended)"). Claims: (i) ker_Z(A_0) has 28 unsigned primitive Graver binomials, 17 circuits, a 27-element universal Gröbner basis, and its Gröbner fan has 73 full-dimensional chambers; (ii) the eleven binomials G_phys are the minimal reduced Gröbner basis of I_{A_0} for every cost in C_phys; (iii) the S − 1 adjacent single-shell promotions are globally confluent on the capacitated shell fibers. Today only an 80-dps enumeration (computations/probes/lp_bootstrap_dual_gaps/chamber-gs-model-a-b.witness.json) supports (i); the Lean proves the eleven strict cost drops and the light-nuclide normal forms only (QOU.MathlibInfra.nuclear_chamber_groebner_basis_statement).

## Done when

(i)–(iii) proved in Lean (finite enumeration by `decide` over the kernel lattice and a Buchberger S-pair check for (ii)), and the conjecture promoted back into the proposition; or one refuted and the conjecture retired to fsh-guts with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13691, branch claude/fill-lean-D1-2026-12-11)

(ii) proved in fiber form and (iii) proved (ToricConicOpt/NuclearChamberReducedGB.lean, nuclear_chamber_reduced_gb_statement, with shellNormal_unique); both back in prop:nuclear-chamber-groebner-basis as items 4-5. Remaining: (i) counts 28/17/27/73; needs a provable Graver-degree bound and all 73 chamber reduced bases.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## Fill-lean 2026-12-25 (qou PR #19391, branch claude/fill-lean-W7-2026-12-25)

Proved in full: Graver 28/56, circuits 17/34, UGB 27/54 (minus ±(x_α − x_p x_n x_d)), 73 fan chambers, in ToricConicOpt/NuclearChamberGraver.lean (nuclear_chamber_graver_enumeration_statement, standard axioms). Restored as prop:nuclear-chamber-graver-enumeration with prf. R12 pass. Completed when #19391 merges.
