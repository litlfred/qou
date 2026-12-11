---
# qou-dmkk
$schema: bean/1.0.0
title: 'Compute: Hurwitz B_3 orbit of Bring''s dessin monodromy triple'
status: completed
type: task
priority: low
tags:
    - graph-theory
created_at: 2026-11-29T17:10:48Z
updated_at: 2026-11-29T17:14:43Z
parent: qou-tpzf
---

Braid group acts on monodromy triples (g0, g1, g_inf) in S_5 by Hurwitz moves; orbit is a finite graph on which B_3 acts by relabelling maps. Realises braid + far-commutation, not the quadratic relation. Compute orbit size and the permutation action of qou's e, mu, tau words; exposition only, no physics identification.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.


## 2026-12-07 — computed (thread "Mine Bring and Klein sources for open gaps", https://claude.ai/code/session_01Qmmkt8v14tHunwjYgFuv7Y)

Exact, `computations/probes/bring_hurwitz_orbit/` (branch claude/bring-length-spectrum, PR #12823). 120 generating (2,4,5) triples in S5 (one S5-torsor: Bring's dessin is unique). Hurwitz orbit = 720 = 3!·120 (all orderings); 6 points modulo simultaneous conjugation. Braid relation holds; the full twist (s0 s1)^3 acts trivially, so the action factors through PSL(2,Z), and through B3 -> S3 on Nielsen classes. On the 720 triples: e = s0 s1 s0 has cycle type 2^360; mu = s0^4 s1^-1 has 8^30 10^24 12^20; tau candidate s0^6 s1^-1 has 2^120 10^48; none has a fixed point, so none lies in the stabiliser (index 720) that lifts to Bring's mapping class group. Exposition only.
