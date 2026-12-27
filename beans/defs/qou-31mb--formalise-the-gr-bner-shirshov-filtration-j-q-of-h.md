---
# qou-31mb
$schema: bean/1.0.0
title: Formalise the Gröbner–Shirshov filtration J^•(q) of H_n(q) with its graded Markov trace, residues and GS masses
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-14T23:39:20Z
parent: qou-rtxm
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): the Lean of these conjectures was vacuous because the filtration is not defined (free class fields, a tautological cardinality theorem, an inconsistent carrier, a carrier that assumed its claim); the empty encodings are in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/`. The conjectures stay.

Blocks (mass-theory): `conj:gs-graded-markov-trace-existence`, `conj:gs-spectral-decomposition-existence`, `conj:gs-spectral-sum-finite`, `conj:graded-hecke-energy-truncation-bound`, `conj:curvature-rank-gb-stratification`, `conj:crossing-graded-mass-expansion`.

Missing objects: the GS filtration J^l(q) of H_n(q) as a FilteredAlgebra (the curvature-rank lemmas in mass-theory/curvature-rank-gb-stratification.lean are ready for it); the descended functionals tr_{M,l} on J^l/J^{l+1} (markovTrace is still opaque); the residues at roots of unity and the confinement level l(K, q_0) tied to them; the GS masses m_GB^(n) and the per-crossing depth scalar xi(q).

Done when: each conjecture is a named Prop on these objects, or the work is split into smaller work items.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)".

## 2026-12-22 finding: the filtration does not separate braids
Branch `claude/confinement-level-of-braids`, `HeckeTemperleyLieb/UnitsInIdealFiltrations.lean` (compiles, standard axioms). Any commutative ring, q qi = 1.
- Every word in the σ_i, their inverses and (with 2 and q + q⁻¹ units) their averages is a unit, so it lies in an ideal only if the ideal is everything. Hence for any sequence of ideals all braids and atom words on n strands have the same level: `level_eq_of_mem_words`. Earlier related result on main: `GSFiltrationUnitObstruction.lean` (unit at the top of an idempotent-graded filtration).
- def:confinement-level is increasing (J^0 ⊆ … ⊆ J^m = H_n), while the conjectures use J^l / J^(l+1), which needs a decreasing one. In a decreasing one a braid has a class only while J^l is everything.
- The table of the truncation bound lists level 2 for the proton and neutron; on 3 strands (2,1) is the only block of nonzero energy, so the level is 1. (At q near 1.11, 9 strands give 19, not 8.)
Waiting for an owner card: keep the conjectures with a note, or withdraw them.

## 2026-12-24 01:31Z owner card: "Restate on block energies"
Card cmsg_01H9cBvdoT3vcjHkS7QAyTqg2i5hX35nvvyiSG3zNtwgy9, option C. Redefine the confinement level from where the braid's energy lives among the Wedderburn blocks (proton gets level 1 on 3 strands), then restate the six conjectures on it. Lane 1 thread takes it after carrier batch 2.

## 2026-12-26 — curvature-rank rulings (owner cards, lane 1)
- 21:38Z "Read it from the trace" (card 2k59Fnj…): the curvature rank gets a trace-read definition.
- 21:41Z "On the free algebra of words" (card AbNzzZr…): the Hecke curvature cocycle F is zero on H_n (all three relation defects vanish there), so it acts before the relations are imposed.
- 21:51Z "BMW trace, cup-cap depth" (card Vqfr5v1…): a trace through H_n kills every relation, so the curvature is read by the Kauffman trace on the BMW algebra, where σ² − zσ − 1 is a multiple of the cup-cap e_i; rank = cup-cap depth. Then restate conj:curvature-rank-gb-stratification as level = rank (may be false; a disproof is a result). Not started; owner-rulings rows go in with that PR.

## 2026-12-26 23:30Z (lane 1)
PR #20237 (issue #20236): defs restated on BMW; prop:curvature-rank-no-gb-stratification replaces the conjecture (owner card 23:22Z "Refute it, reword the ten"); old blocks in fsh-guts. Ready; merge waits for the owner card.

## 2026-12-27 02:48Z (lane 1)
PR #20237 merged: curvature rank and Hecke curvature on BMW, prop:curvature-rank-no-gb-stratification replaces the conjecture. Done.
