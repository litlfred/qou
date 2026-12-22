---
# qou-rat8
$schema: bean/1.0.0
title: 'Rational associator tower: explicit even forms + APŠ natural denominators'
status: in-progress
type: feature
priority: normal
created_at: 2026-12-05T00:40:00Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-3fdg
---

Carl (Dec 4 2026, 6:46 PM ET): "And the rational tower forms". Source: braided-literature-gaps survey item (Alekseev–Podkopaeva–Ševera, arXiv:1002.2331).

Done in PR #11660: exact even rational associator through degree 8 (pentagon, hexagon, inversion exact mod degree 9); denominators attain APŠ D(n) in degrees 2, 4, 8 (degree 6: D(6)/2); Lean NaturalDenominators(+Link): D(n), b_p, D(m)D(n) | D(m+n), Phi_2..Phi_8 natural, phi5Poly = 1+Phi_2+Phi_4, NaturalAssociatorsAPS named hypothesis with level-5 instance.

Next:
1. Lean certificate: AssocU4 9 (expHalfTrunc 9) Phi_8 (normal-form evaluator in U(t_4), not `module`). Makes GeneralStep's d = 6, 7, 8 steps unconditional.
2. Degrees 10, 12 by the same solver (hours); check whether even + natural stay compatible.
3. Not removed: the archimedean step (APŠ uses GT_p surjectivity via KZ).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:46:26Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed. Working on step 1, the degree-8 Lean certificate.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** the pentagon, hexagon, inversion and group-likeness in Lean in degrees 7 and 8; degree 6 has only the pentagon, in a harness outside the library.
