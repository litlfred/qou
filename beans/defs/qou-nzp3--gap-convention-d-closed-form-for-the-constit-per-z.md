---
# qou-nzp3
$schema: bean/1.0.0
title: 'GAP: convention-D closed form for the constit per-Z step tr_M(proton)'
status: todo
type: task
priority: normal
created_at: 2026-10-10T14:13:02Z
updated_at: 2026-12-15T12:33:23Z
parent: qou-d8c7
---

Split from qou-7xpx (2026-10-10). Under convention D the interface-knot factorisation full/constit = prod(z_D + d_i) holds for D, T, 3He, 4He at H6/H9/H12 (to 5e-50; probe computations/probes/interface_knot_markov_z_convention_d_probe.py). But the constit per-Z step, which equals tr_M(proton), is 0.62932840 on the live alternating word and 1.14575969 on the old grouped word, against 2q-1 = 1.21995717 (misses 48.4% and 6.1%). The full per-Z step on the canonical word is 0.38558198, not z_D(2q-1) = 0.7475. So conj:constit-factor-2q-minus-1 fails at D for both orderings (scope-(a) negative: this closed form, not every closed form). Open: is there a derived D-frame closed form for tr_M(proton)? Do not fit one against the measured value. Note conj:constit-factor-2q-minus-1 has no content block, only code-quoted references.

## 2026-11-20 — W1 survey (session_01VQDpPcT9hCf4RF1bQwk66r, epic PR #8534)

Claim released. No progress; open research gap (no derived D-frame closed form for tr_M(proton)). Do not fit one.



## 2026-12-15 — re-measured (milestone drain qou-sfms, batch A, theme card 'convC' option A)
Measured on main a9aa42ae43 (2026-12-15): scripts/convention-c-producer-audit.py → 18 actionable convention-C Markov-parameter sites (11 sites/9 files exploratory probes, 6 sites/6 files computations/qbeta blocked on qou-cds1, 1 site/1 file live producers; 137 deliberately C-named comparison sites not counted); scripts/convention-c-witness-audit.py → 2 witnesses (ak-lp-dual-face, 129 dead-block entries; y-lambda-macdonald-telescope, 14 half-integer-power expressions); scripts/convention-c-value-audit.py → 51 C-sqrtvar sites.
The residue is tracked on qou-wgta. This bean's own open items were not verified closed, so its status is unchanged.
Thread: session https://claude.ai/code/session_01Qmmkt5ZMWZazqDu6gwQaua



## 2026-12-15 — convention-C theme, manager option A (milestone drain qou-sfms, round 2, batch compute-binding)
Checked, stays open: its work is not a site count the audits close (a detector to build, a table or block to fix, a result to redo in convention D, or an owner ruling). Residue counts now live on qou-wgta.
