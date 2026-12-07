---
name: g5-isospin-stabilizer
description: 2026-12-04 Michel maximal-stabilizer argument does NOT fix G5 isospin state (negative; PR #11212, issue #11207)
metadata:
  type: project
  modified: 2026-12-04T07:13:16.848Z
---
- Max stabilizer => critical for every invariant energy, not ground state. Lean QOU/Nuclear/IsospinStabilizerG5.lean: singlet fixed by SL2; a+bP has singlet/triplet eigen, singlet lower iff b>0.
- p-shell A=2..16 (30 isobars, exact sympy, SU(4)>SU(2)xSU(2) branching): with Wigner's most-symmetric f, 26 unique T=|Tz| but stabilizer does work in 0/30; odd-odd N=Z ties (1,0)/(0,1) = spin/flavour swap = gap A.
- Without Wigner: picks (S,T)=(0,0) for 2H,6Li,10B,14N (wrong spin); ties T at Tz≠0 in 10 isobars.
- At Tz≠0 isospin stabilizer is U(1) for every T. G5 still only conditional on exchange sign. No class added, ACCURACY row NEGATIVE.
- Builds on [[gap-a-identity-word-exchange]], [[pshell-exchange-sign]].
