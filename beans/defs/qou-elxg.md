---
# qou-elxg
$schema: bean/1.0.0
title: "Finite surreals, fundamental object, Chern character, positive dagger, shape-field degrees"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T21:53:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21430

Pages: valuation-ring-finite-surreals, fundamental-object-su2, chern-character-dimension-factorisation, positive-dagger-su2, hyperbolic-knot-shape-field-degrees.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-28 at b3319f405729, also valid at 43ce1591e00b); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 1aa69728059a, the five pages against their theorems. All five theorems compile here and use only `propext`,
`Classical.choice`, `Quot.sound`.

Agree, no open clause: `valuation-ring-finite-surreals` (the correction is right: the positive infinitesimals already form a proper class)
and `fundamental-object-su2`.

Four clauses:

1. `chern-character-dimension-factorisation`: "pairwise orthogonal central idempotents p_lambda" with `[p_lambda] = [id_{V_lambda}]`. In
   the endomorphism algebra of an object that contains `V_lambda` with multiplicity `n`, the central idempotent of the block has class
   `n [id_{V_lambda}]`. The theorem proves the equation for an idempotent that splits through one copy of `V_lambda`. Say that, or say
   that the `p_lambda` are the central idempotents of `End` of the sum of the `V_lambda`, each taken once.
2. The same page, last sentence: `ev[id_{V_j}] = 2j + 1`. It depends on the pivotal structure: `Rep(SU(2))` has a second one, through
   the central element `-1`, with dimensions `(-1)^{2j} (2j + 1)`. Name the standard one. The theorem has only the linear trace of the
   identity of `C^{m+1}`; add that the categorical trace for the standard structure is the linear trace, or link the result.
3. `positive-dagger-su2`: "The invariant inner products exist because SU(2) is compact". The whole page now rests on this, and it is
   neither in the theorem nor cited. Prove it (averaging over the group) or cite it.
4. `hyperbolic-knot-shape-field-degrees`: the text agrees. In the Lean file the header and the comment on the last item say that the
   shapes of `7_2` solve the edge equations and both cusp equations, but the item states only the edge equations. Add the two cusp
   equations; `hyperbolic_knot_shape_fields` has them.

Suggestions, not clauses: `fundamental_object_every_item` and `positive_dagger_every_item` take `R : Type`, where `Type*` would be
general; and the tensor item of the dagger takes `g` from a module to itself, although `dag_tens` proves it for every `g`.

Read at ea38864cc264, the difference from 1aa69728059a. The changed theorems compile here on `propext`, `Classical.choice`, `Quot.sound`.
Clauses 1 to 4 and both suggestions are settled: the idempotents split through one copy; the standard pivotal structure is named, with
its closed diagram equal to the linear trace; invariant inner products are proved for every continuous representation of a compact group
on `C^n`; the two cusp equations of `7_2` are in the last item.

One clause, on new sentences of `chern-character-dimension-factorisation` that the theorem does not state:

5. "These projections are pairwise orthogonal central idempotents of its endomorphism algebra". True, since that algebra is `R^Lambda`,
   but not an item. Add it (from `scalar` and `orth`). "The other pivotal structure" says that there are exactly two. That is also true,
   but neither proved nor cited. "A second pivotal structure" is enough.

`trefoil-operator-algebra` (bean qou-elxe): three lemmas moved to `TrefoilOperatorUnitary.lean` over general rings. The statement of
`trefoil_operators_every_item` is unchanged and it compiles, so the signature on qou-elxe stands at this head for that page.

Settled at b3319f405729. Clause 5: the theorem now states that the projections of the direct sum of the `V_lambda`, each once, are
idempotent, pairwise orthogonal, commute with every endomorphism and have the class of `id_{V_lambda}`; the page says "A second pivotal
structure". `chern_dimension_every_item` compiles here on `propext`, `Classical.choice`, `Quot.sound`. The other four pages did not
change since ea38864cc264.

Also valid at 43ce1591e00b: since b3319f405729 only `UnitarianTrick.lean` changed (the lemma `finrank_plain` is written into the one proof
that used it). No statement and no page changed, and `positive_dagger_every_item` compiles here with that file, on the standard axioms.
