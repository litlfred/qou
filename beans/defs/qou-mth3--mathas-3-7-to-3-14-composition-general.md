---
$schema: bean/1.0.0
title: 'Mathas 3.7 (compositions), 3.8, 3.9, 3.14 (with dominance clause): full Lean, relink library'
status: in-progress
type: task
priority: high
created_at: 2026-12-22T22:55:00Z
updated_at: 2026-12-22T23:25:00Z
parent: qou-ltwg
---
Library check (round5/library-links/results-needing-proof.md) found hecke-alg Prop 3.7 proved only for partitions, and Cor 3.8, Lemmas 3.9, 3.14 linked to wrong declarations.

Owner direction 2026-12-22 21:59Z: "No exceptions. Do everything as general as possible".

## Findings (22:55Z)
- 3.7: DominanceIsBruhat.dominance_iff_bruhatLe, partition shapes only. Needs composition shapes.
- 3.8: HeckeCellularCorollary38.corollary_3_8 proves it (partition shapes); library links point at refTab_dOf_bruhatLe. Generalise with 3.7.
- 3.9: source statement (m^mu_st for a composition mu is a combination of m^lambda_uv, lambda its sort) has no Lean; CompositionDoubleCoset.mul_xComp_mul_mem is a different statement.
- 3.14: MurphySpanning.mul_xComp_mul_mem_spanMurphy gives the lex-span only; clause (ii) (mu = lambda, u dominates s, v dominates t) missing.

Claim: thread "Restate the three-strand port cap", session_01Qmmkt85ToaaBtxQ34JPSN2.

## Progress (23:25Z)
All four PROVED, sorry-free, axioms propext/Classical.choice/Quot.sound, on branch claude/hecke-alg-murphy-lemmas-7rv0kw (ef7945a420):
- 3.7 any composition: BraidKnotOctonion/CompositionDominanceBruhat.dominates_iff_bruhatLe (tableaux as their permutations d(t); rank criterion at block cuts).
- 3.8 any composition, any ring, any q: CompositionCorollary38.corollary_3_8.
- 3.9 as stated (composition to sorted partition), any X x_c Y: MurphyLemma39.lemma_3_9, [Invertible q] (Mathas assumes q invertible after Ch. 1; at q = 0 the ideal statement fails: H_3(0) has the 1-dim rep T1 -> -1, T2 -> 0, which kills 1+T1 but not 1+T2).
- 3.14 with clause (ii): MurphyLemma314.lemma_3_14, [Invertible q].
Library candidates.json links fixed. Waiting on owner card for the PR.
Follow-up idea: 3.14 without invertibility of q (Murphy basis over Z[q]); not attempted.
