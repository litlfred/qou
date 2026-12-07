---
# qou-jg3y
$schema: bean/1.0.0
title: 'Lean backing gap: prop:atom-knot-exists'
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-07T21:00:00Z
updated_at: 2026-12-07T21:15:27Z
---

Block `folio/quantum-observable-universe/knots-particles-confinement/atom-knot-exists` (lean.ref repointed on branch `claude/lean-backing-knots-1207` to `QOU.BraidKnot.AtomKnot.exists`, which exists but is vacuous: an `AtomKnot` record with empty braid blocks).

Missing: a Lean construction of the atom-knot element of type (Z, N): the product of the Z proton and N neutron Borromean normal forms, embedded on disjoint 3-strand windows of `H_{3(Z+N)}(q)`, times the inter-nucleon connector. Needs a block-shift inclusion `H_3 → H_{3m}` (or `BraidGroup 2 → BraidGroup (3m-1)`) and the connector permutation. Note that existence of *some* element is trivially true, so the backing must be the specific construction, or the block should be re-kinded (owner decision: definition/construction remark vs conjecture).

Found by the lean-backing swarm (knots group), 2026-12-07.

## Resolution (2026-12-07)

Owner ruling 2026-12-07: keep the statement, fund real Lean. Done on branch `claude/lean-atom-knot-stable-1207`: `QOU.BraidKnot.AtomKnotExists.atom_knot_exists` and `atom_knot_exists_borromean` in `knots-particles-confinement/atom-knot-exists.lean` construct the atom braid on 3(Z+N) strands (block shifts `braidShift`/`heckeShift` as homomorphisms, block-diagonal algebra map `blockEmbed` from the tensor power of H_3(q), connector crossings sigma_{3k+2}^chi) and prove its Hecke image is the block-diagonal image of T_p^Z (x) T_n^N times the connector. Sorry-free; axioms propext, Classical.choice, Quot.sound. Not formalised and outside the statement: injectivity of the block-diagonal map; the closure as a topological link.
