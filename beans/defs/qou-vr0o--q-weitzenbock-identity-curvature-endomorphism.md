---
# qou-vr0o
$schema: bean/1.0.0
title: Derive the q-Weitzenbock identity with curvature endomorphism c(R_q)
status: in-progress
type: task
priority: normal
tags:
    - lichnerowicz
    - conjecture-tracking
created_at: 2026-12-14T20:00:00Z
updated_at: 2026-12-27T19:33:55Z
parent: qou-u3jb
---

Tracking work item for conj:categorical-lichnerowicz, restated 2026-12-14 (owner card "Curvature endomorphism form") as Delta_q = D^2 - c(R_q), with c(R_q) -> R/4 as q -> 1.

Open inputs: (1) the q-Weitzenbock identity Delta_q = D^2 + C for the categorical Dirac operator; (2) an independent definition of the spinor curvature R_q and its Clifford image c, with C = -c(R_q) on the instanton saddle. Model case: the Podles sphere (Mesland-Rennie arXiv:2406.18483, Thm 5.5, Prop 5.6), recorded in prop:podles-spinor-curvature-trace.

## Done when
Both inputs are proved in Lean (ring-first) for the categorical connection, or the conjecture is restated again by the owner.



## 2026-12-27 08:23Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## Update 2026-12-27 (draft on branch wip/lichnerowicz, awaiting the owner's card)

Proved in Lean, over any ring of operators:
- `Weitzenbock.weitzenbock`, `weitzenbock_torsion`: D^2 = connection Laplacian + Clifford image of the curvature, with the curvature defined from the connection alone, for frames whose connection coefficients commute with the Clifford elements.
- `Weitzenbock.cliff_riemann`: 4 c(R) = scalar curvature when E has no 2- or 3-torsion.
- `FlatPlane.no_weitzenbock`: with the Reeb term of def:categorical-dirac-operator (no Clifford factor) the identity forces 8(1 - q^-1) = 0 on flat spinors.
- `cliffordReeb_weitzenbock`: with Reeb term c(Theta) nabla_xi the identity holds for every q.
- `berger_weitzenbock`: contact three-sphere, c(R_q) = 8q^-2 - 2q^-4.

Both inputs are proved for these frames and (already on main) for the standard Podles sphere.
Open: connections whose coefficients do not commute with the Clifford elements over a noncommutative algebra with a Reeb direction, for example O_q(SU(2)).
The bean stays open for that case.
Summary: as written the conjecture is false for q ≠ 1, and the Clifford-Reeb form is proved. The owner card for the PR is pending.



## 2026-12-27 11:03Z
The owner approved it on its card; the PR is being opened by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-27 12:26Z
litlfred/qou#20612 is merged (the restated Lichnerowicz conjecture for the corrected Dirac operator). This bean stays open for the noncommuting case, O_q(SU(2)).



## 2026-12-27 17:14Z claimed: the O_q(SU(2)) case
Claimed by 'Prove so(N) and sp(N) braid relations' (session_01Qmmkt6dpvByZmfxNxuzADw).



# qou-vr0o: note for 2026-12-27 (the O_q(SU(2)) case)

Status: in progress. A card is posted asking to add the result to the paper. The draft is in /mnt/project-files/suq2-weitzenbock/.

Proved in Lean (`SUq2Weitzenbock.lean`, over a commutative ring, no division):
- `diagonal_iff`: D^2 mixes the two chiralities unless u(phi+psi) = 0, so a spin shift psi = -phi is forced.
- `casimir_raise` and `casimir_lower`: Omega = q^n X-X+ + b(n) commutes with both fields.
- `weitzenbock`: on a charge-m sector, D^2 = u^2 q^(1-m) Omega + scalar, and the scalar is the same on both chiralities.

Still open: a spinor curvature R_q on SU_q(2), defined from a connection, with c(R_q) equal to that scalar. Keep the bean open for it.

## 2026-12-27 19:33Z
litlfred/qou#20920 merged. The bean stays open for the independent spinor curvature. Claim released.

## 2027-01-02: PR 22819

Not settled. prop:suq2-left-laplacian: on O_q(SU(2)) a left-linear metric contraction with constant Clifford elements (c_+^2 = 0) forces the horizontal part of the Laplacian to vanish for q^2 != 1. The braided and right-linear contractions stay open.
