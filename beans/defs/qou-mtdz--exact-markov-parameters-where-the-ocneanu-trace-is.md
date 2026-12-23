---
# qou-mtdz
$schema: bean/1.0.0
title: 'Exact Markov parameters where the Ocneanu trace on H_n(q) is degenerate'
status: completed
type: task
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T23:40:00Z
updated_at: 2026-12-22T23:40:00Z
parent: qou-unqc
---

Claimed by the thread "Prove the Wulff stiffness limit" (session_01Qmmkt8B5tfg6onU4LmB8aA).

Already on main: faithful iff every weight of size n+1 is nonzero
(OcneanuTraceFaithful.ocneanuTrace_faithful_iff); finite bad set; the level-2
trace is degenerate from H_3 on and nondegenerate on H_n/rad
(TraceQuotFrobeniusGram.quot_pairing_nondegenerate_left).

This bean: name the bad set. Lean file
BraidKnotOctonion/OcneanuTraceDegenerateParameters.lean, branch
claude/markov-trace-degenerate-z-2026-12-22:
ocneanuTrace_faithful_iff_params -- faithful iff for every 1 <= m <= n,
q(q^{2m}-1)z != q^{2m}(q^2-1) and q(q^{2m}-1)z != -(q^2-1).

## Done when
- the Lean-only PR is merged (owner card first).

2026-12-23: merged as PR #17792.
