---
# qou-sfbd
$schema: bean/1.0.0
title: 'Derive where the surface, Coulomb and shell terms of the binding come from, now that prop:mass-categorical-descent proves the commutator (transient) part of every trace readout is zero. Candidate: the (Z,N) dependence of the mass element itself, e.g. bonds missing at the boundary of the nucleon graph in the atom-word factorisation prod (z + d_k) P_p^Z P_n^N. Literature first; preregister any probe; no measured value in any proof.'
status: in-progress
type: task
priority: normal
created_at: 2026-12-15T11:50:00Z
updated_at: 2026-12-27T17:14:03Z
parent: qou-v2om
---

Opened by thread "Formalise the mass categorical descent" after the owner asked (2026-12-15 11:35Z) "what to do about tension?" — the tension being that the old reading placed surface, Coulomb, exchange and shell terms in the commutator sector, which PR #14577 proves silent for all trace readouts. Not started; nothing enters the paper without a card.

## 2026-12-15 — passed to thread "Re-derive the bulk binding terms"
That thread is deriving a_surf under the owner tap "Derive the bulk coefficients" (12:01Z); this bean is its constraint, not a parallel effort.



## 2026-12-27 12:27Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



# qou-sfbd: note for 2026-12-27

Status: in progress. A card is posted asking to add the result to the paper.

Result (Lean `AtomWordAdditiveReadout.lean`, draft in /mnt/project-files/surface-coulomb-shell/):
- An additive readout of the atom trace is a bond-letter sum plus a part linear in Z and N.
- With symmetric bond data (all pairs of a kind or none, qou-v0yw), the readout is an integer quadratic in (Z, N).
- No surface term A^{2/3}, no Coulomb term Z(Z-1)/A^{1/3}, and no shell closure in such a readout (`no_surface`, `no_coulomb`, `no_shell`).
- The surface term lives in the bonds of a neighbour graph (`cube_bonds`: 3A - 3A^{2/3}), which needs positions.
- The Coulomb term needs a length, and the shell term needs the level scale omega.
- The work stopped at the motion boundary. Keep the bean open, blocked on that boundary.

## 2026-12-27 17:14Z
litlfred/qou#20863 merged. The bean stays open, blocked on the motion boundary.
