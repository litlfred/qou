---
# qou-j9b5
$schema: bean/1.0.0
title: 'Prove or refute that the categorical mass equals the photon-threading Hecke reduction cost (conj:photon-threading-mass)'
status: completed
type: task
parent: b9cj
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T12:00:00Z
updated_at: 2026-12-15T16:00:00Z
targets:
    - 'conj:photon-threading-mass'
    - 'def:mass-identity'
---

Restated from prop:photon-threading-mass as a conjecture by the 2026-12-11 result-completeness drain (owner standing rule 1, verbatim "Yes, standing rule (Recommended)"). Claim: for a knot composite with braid word beta in B_n, the categorical mass (def:mass-identity) equals (q - 1)^2 |q - q^{-1}| times the sum of |c_w| over the Hecke reductions sigma_i^2 -> (q - q^{-1}) sigma_i + 1 needed to move the photon strand from above beta to below it in gamma (x) beta in B_{n+1}. Today the only Lean (QOU.Information.photon_threading_mass) rewrites with two context fields that together are the claim; the reduction cost is never computed from the braid word, and there is no narrative proof.

## Done when

The threading reduction is defined on braid words (with the Hecke steps and their coefficients c_w computed, not supplied), the identity with the categorical mass is proved in Lean for every braid word, and the conjecture is promoted back to a proposition; or a counterexample braid is exhibited and the conjecture retired to fsh-guts with the owner's consent.

## Fill-lean 2026-12-11 (qou PR #13691, branch claude/fill-lean-D1-2026-12-11)

RESEARCH: the threading reduction is not defined (order of crossing changes, coefficients c_w, how the photon element is threaded). Route: change each crossing of gamma with beta via sigma = sigma^-1 + (q - q^-1). Needs an owner definition.

## Filed 2026-12-15

Filed under milestone b9cj (Open conjectures (formal mathematics) (a prove-or-refute item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-27: refuted
The mass is not a multiple of q - 1 (`prop:mass-not-multiple-of-q-minus-one`, Lean `QOU.Torsion.MassNotDivisible.massClass_ne_sub_one_mul`), so it is not (q - 1)^2 times a coefficient sum, for any braid. Conjecture retired on the owner card "Replace it, merge when checks pass". Branch claude/photon-threading-not-mass.
