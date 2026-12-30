---
# qou-rdcx
$schema: bean/1.0.0
title: 'Prove that the dual of a finite algebra is its rigid dualizing complex (remark of thm:aether-self-duality)'
status: completed
type: task
priority: normal
created_at: 2026-12-23T02:53:11Z
updated_at: 2026-12-23T09:28:00Z
parent: qou-pcit
---
The remark in quantum-observable-universes/substrate-self-duality.md says that for an algebra finite over a field the linear dual A^* is the rigid dualizing complex, unique up to unique isomorphism, with a Serre-type duality, and adds "These consequences are cited or argued here in outline and are not proved in this paper."

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; 22:57Z: "Do all formalization that is necessary".

## Missing
1. A^* is injective on both sides, and Ext^i_A(M, A^*) is M^* for i = 0 and 0 for i > 0.
2. Ext^i over A^e of (A, A^* ⊗ A^*) is A^* as a bimodule for i = 0 and 0 for i > 0. This holds for A finite projective over any commutative ring.
3. Uniqueness: at least among bimodules (complexes concentrated in degree 0), a rigid dualizing bimodule is unique up to a unique rigid isomorphism.
4. The Nakayama twist for a Frobenius form that is not symmetric, and uniqueness of the form up to units.

## Done when
Every sentence of the remark is a Lean theorem or is reworded to what is proved.

Claimed 2026-12-23 by thread "Complete the universe chapter, blocks A–M", https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW. Relation: qou-cxac (evaluation Geom(K)) uses the dualizing complex of def:rigid-dualizing-complex.

2026-12-23: proved in Lean over any commutative ring, standard axioms only, branch `claude/rigid-dual-finite-algebra`: `QOU.QuantumObservableUniverses.aether_self_duality` (Nakayama automorphism, twisted isomorphism, Frobenius forms up to units, symmetric forms) and `dual_rigid_bimodule` (rigidity, Hom and Ext over the enveloping algebra, uniqueness among dualizing bimodules, vanishing of higher Ext). Uniqueness among all complexes in the derived category is not claimed in the new text. Next: KG nodes, ratchets, independent reading, card.

2026-12-23 09:28Z: completed. PR https://github.com/litlfred/qou/pull/18072 is merged.
