---
name: np-em-contact-balls
description: 2026-12-03 n−p EM with nucleon = FCC contact ball and strands = 3 touching balls; PR #11085, issue #11082; c-free, does not close n−p
metadata:
  type: project
  modified: 2026-12-03T20:44:29.702Z
---
Thread "Derive nucleon cell size and self-energy", branch claude/project-thread-9pupwr, PR #11085, issue #11082.
- After #11056 only lengths are open: nucleon radius R_N and strand radius r_s.
- Contact hypothesis (Lean class NucleonContactBall, no instance; QOU/Nuclear/NucleonContactGeometry.lean, sorry-free): R_N³ = π/(3√2)·R_cell³ (factor 0.9047); r_s = (2√3−3)R_N; uniform-ball self:pair ρ = 12/5; n−p = −(11/30)αħc/r_s.
- c-free × measured: H-cell+cloud −0.551 (#11052), contact nucleon −0.609, contact strands −0.648, both −0.716 MeV (last three in lit band).
- Scope (b): EM is negative in every cell, so a bigger EM lowers m_n−m_p (0.157–0.265). The EM side cannot close n−p; the strong cell needs ×2.11–2.30.
- Owner ruled 2026-12-03 ~20:48Z: keep as candidate, no adoption (owner-rulings.md). Nothing wired.
Related: [[np-em-total-density]], [[np-em-shared-cell]], [[closed-loop-self-energy]]
