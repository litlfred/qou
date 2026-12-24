---
# qou-7xvp
$schema: bean/1.0.0
title: 'q-Rogers pentagon: formalise the classical Rogers-Abel five-term identity for the real dilogarithm'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T21:12:32Z
updated_at: 2026-12-21T22:40:00Z
parent: qou-r9ih
---

Block prop:q-rogers-pentagon-archimedean (mass-theory). On 2026-12-11 the q-deformation estimate was formalised in the Lean sibling (QOU.BraidKnot.QRogersGenuine.q_rogers_pentagon_archimedean): |1/[n]_q - 1/n| <= n h^2, the series bounds for Li_2^q and log_q, and the assembled O(h^2) bound, uniform for arguments in [-r, r]. Remaining hypothesis hRA: the classical Rogers-Abel identity Li_2(u) + Li_2(v) - Li_2(uv) - Li_2(alpha) - Li_2(beta) = log((1-u)/(1-uv)) log((1-v)/(1-uv)) for 0 < u, v < 1 (Lewin 1981, Sec. 1.6). Mathlib has no real dilogarithm; route: define Li_2 by the power series, differentiate both sides in u (Li_2'(z) = -log(1-z)/z) and check the value at u = 0.

## 2026-12-21, backlog lane 2 (evening)

Done on main. The Rogers-Abel five-term identity is `QOU.Transcendental.MassTheory.LiTwoFiveTermLogForm.liTwo_fiveTerm` for 0 < u, v < 1, and `QRogersPentagonEstimate.qRogers_pentagon_estimate`, which the block cites, uses it with no `hRA` hypothesis.
