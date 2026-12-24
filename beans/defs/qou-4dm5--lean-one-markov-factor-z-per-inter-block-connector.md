---
# qou-4dm5
$schema: bean/1.0.0
title: 'Lean: one Markov factor z per inter-block connector (connected-sum multiplicativity of the Ocneanu trace)'
status: completed
type: task
priority: normal
created_at: 2026-12-15T17:46:21Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-rtxm
---

Follow-up to qou-gcmn / PR #14947. Prove ring-first that for blocks on disjoint strand sets joined by one connector crossing the MarkovTraceFamily trace picks up exactly one factor z, so S_off/S_on = z^-(A-1). HeckeTemperleyLieb/MarkovTraceUnique.lean has the last-generator axiom but no block-shift/tensor API; build that first. Cited: Jones 1987 Ann. Math. 126.

- 2026-12-19 06:50Z: PR 15841 (head f425abebc3): MarkovFamilyConnectorFactor.lean proves one factor z per connector for every MarkovTraceFamily (tr_connected_eq_pow_mul_vac, ratio form, signed form), by composing ocneanuMarkovTraceAt with interface_knot_markov_z. Sorry-free. Complete once merged.
- 2026-12-19 07:00Z: PR 15841 is a DUPLICATE of the Koszul thread's branch claude/connector-markov-factor-2026-12-19 (owner card pending); converted to draft.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). PR 15841 is merged: MarkovFamilyConnectorFactor.tr_connected_eq_pow_mul_vac gives one factor z per connector for every Markov trace family.
