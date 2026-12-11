---
name: g5-exchange-sign-tensor
description: 2026-12-04 G5 s-wave exchange sign: forced by any nonzero spin-space (tensor) coupling, not by symmetry; tensor exists as a 4-strand H4(q) element (PR 11222, issue 11216)
metadata:
  type: project
  modified: 2026-12-04T07:45:01.807Z
---
- Derived: spin<->isospin swap-invariant energy => (1,0),(0,1) degenerate; split = 2(c_Bartlett - c_Heisenberg), free sign.
- Derived: nonzero coupling g (either sign) to a partner above lowers that sector; tensor kills S=0 (existing tensorOp_annihilates_singlet) => only (1,0) lowered. Leading large-Nc mechanism (Kaplan-Savage, Kaplan-Manohar).
- Derived: label-only Hecke letter (x) id_space has zero spatial off-diagonal => 2-strand bond letters carry no tensor.
- Conditional: class SpinSpaceTensorCoupling (no instance, unsigned) => SpinReadingPShellPair (G5) when letter SU(4)-neutral or read on spin; flavour reading => size condition.
- Owner asked "from where? tetraplectic? suq2?": SU_q(2) gives spin half only; tetraplectic Sp(1) would give space but corpus says it is spent on electroweak (owner's call). Used Reading R3: direction = spin-1 of two auxiliary strands.
- 4-strand: X_q = sum_J c_J Pi_J P in TL4, c=([4][5]/[2], -[5], 1), q=1 -> (10,-5,1); kills nucleon singlet. ONE inter-pair crossing (s2^k, photon s2 s3^-1) => zero tensor; TWO separate (s2 s1 s3 s2) => [2]/([3][4]). Lean certifies coefficient conditions.
- Open: whether nuclear words contain two-crossing sub-words with a direction pair; class still no instance.
- Builds on [[gap-a-identity-word-exchange]], [[g5-isospin-stabilizer]], [[wigner-ordering-derived]].
