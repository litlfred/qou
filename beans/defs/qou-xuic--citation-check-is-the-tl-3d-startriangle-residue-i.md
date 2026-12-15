---
# qou-xuic
$schema: bean/1.0.0
title: 'Citation check: is the TL_3(d) star–triangle residue in Gorbounov–Talalaev 2020?'
status: completed
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T17:10:49Z
updated_at: 2026-12-14T23:49:41Z
parent: qou-tpzf
---

ElectricalTL.lean (PR #10381) proves u2(bc/D)u1(D)u2(ab/D) - u1(a)u2(b)u1(c) = -(d abc (D-b)/D^2) e2. Before calling it new, read arXiv:1905.03522 (Gorbounov–Talalaev, local Yang–Baxter / Ohm law) and Bychkov–Kazakov–Talalaev 2021 for the same identity. Full text was rate-limited on 2026-11-29.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.


## 2026-12-14 — literature check done (milestone drain wave 2, batch B, qou-sfms)
Verdict: the d ≠ 0 residue of `ElectricalTL.starTriangle_residue` (−d·abc·(D−b)/D² on e₂) is in neither paper.
- Gorbounov–Talalaev, arXiv:1905.03522 (published version, J. Phys. Math. Theor.: https://abdn.elsevierpure.com/files/208871883/Gorbounov_etal_JPMT_Electrical_Varieties_As_VoR.pdf), §4.4: the star-triangle relation (1+r₁uᵢ)(1+r₂uⱼ)(1+r₃uᵢ) = (1+(r₂r₃/D)uⱼ)(1+D uᵢ)(1+(r₁r₂/D)uⱼ), D = r₁+r₃−r₁r₂r₃, holds EXACTLY, with uᵢ²=0 and uᵢuⱼuᵢ=−uᵢ, which they call TL at q = i. That is the d = 0 (electrical) case `electrical_starTriangle` already credits to Lam–Pylyavskyy; no correction term and no general loop parameter appear.
- Bychkov–Kazakov–Talalaev, arXiv:2005.10288 (SIGMA 2021): star-triangle for anisotropic Potts / tetrahedron equation; read in full on ar5iv; no Temperley–Lieb algebra, loop parameter or e₂ residue.
Optional follow-up (not done, citation only): add [gorbounovtalalaev2019] beside [lampylyavskyy2015] for the d = 0 case. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
