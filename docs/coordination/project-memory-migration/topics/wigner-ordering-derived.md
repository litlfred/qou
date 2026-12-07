---
name: wigner-ordering-derived
description: 2026-12-04 Wigner spatial-symmetry ordering DERIVED inside the 0p contact reading (PR 11223, issue 11221); G5 still Conditional on SpinReadingPShellPair
metadata:
  type: project
  modified: 2026-12-04T07:34:25.008Z
---
- Pair force diagonal in pair L = alpha + beta P^r + gamma l.l; SU(4) limit E(f,L) = -w[alpha n(n-1)/2 + beta*contentsum(f) + gamma/2 (L(L+1)-2n)].
- Contact (1,0,2/5): beta=2/5, gamma=-1/5, -gamma/beta=1/2; threshold r*=5 over 0p shell. Needs attraction wbar>0 (V(2)^3 weights both >0).
- Model weights (SU(4) broken ~40%): every A=5..16 ground keeps >=95.7% on f_max. Probe computations/probes/wigner_ordering, 10/10.
- Lean QOU/Nuclear/WignerContentOrdering.lean: any strictly increasing box weight (incl. Hecke q^{2c}, q>1) increases along a dominance step; sorry-free.
- Still a Reading: contact force on 0p orbitals. No 3D theorem beyond 0p (Lieb-Mattis: full ordering only 1D).
- Removes the Wigner assumption flagged in [[g5-isospin-stabilizer]]; builds on [[pshell-exchange-sign]].
