---
# qou-533j
$schema: bean/1.0.0
title: 'GAP: step-7 GB spectral sequence collapse is 2=2, probe finds E5'
status: completed
type: task
priority: normal
created_at: 2026-12-04T07:53:55Z
updated_at: 2026-12-20T11:18:52Z
parent: qou-rtxm
---

atom-knot-mass-derivation.lean:104 GbSpectralSequenceCollapseAtE2 := (2 = 2); gb_spectral_sequence_h3_probe finds d4 != 0. Retire to fsh-guts needs consent. Related qou-6qbv, qou-sw8n. Report F.
Source: docs/audits/2026-12-04-gg-derivation-chain-red-team.md (red team 2026-12-04, PR 11213).


2026-12-04 (e27e386a4, PR #11213): length-filtered SS pages exact over Q(q): n=2 E3, n=3 E5, n=4 E7 (deg<=2). Docstring 'no free parameters beyond E2' false for length filtration. OPEN: n>=5 (d_{2(n-1)} pattern is a guess), Lean for n=3,4 forcing, wiring into QOU.lean, owner consent for content edits. Audit docs/audits/2026-12-04-gg-gap-gb-ss-and-bounds.md.



2026-12-20 (drum thread, triage vs origin/main d50adb012f7): main correction landed: (2=2) collapse retired (atom-word-mass-derivation.lean:96, owner ruling 2026-12-04); E5/E7 in Lean (LengthSpectralSequenceH3*/H4*, NonKoszulLengthFiltrationStabilization; 573fcdcab69). Leftovers moved to qou-8ziw.
