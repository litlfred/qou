---
# qou-zf1h
$schema: bean/1.0.0
title: Hueckel spectra of conjugated carbon chains and rings (colour of carotenes)
status: completed
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:15:00Z
updated_at: 2026-12-19T04:02:27Z
parent: qou-zfe1
---

Source: Carl 2026-12-11 19:05Z. The pi spectrum of a conjugated hydrocarbon is the adjacency spectrum of its carbon graph
(path P_N or cycle C_N): 2 cos(k pi/(N+1)) or 2 cos(2 pi k/N). Ratios of HOMO-LUMO gaps between molecules are free of the coupling beta,
so they are zero-fit observables: e.g. the lambda_max ratios of butadiene, hexatriene and beta-carotene (orange, 450 nm). The known failure
of uniform Hueckel chains (no bond alternation, so the gap closes too fast) must be preregistered as the expected sign of the miss.
Benzene's C6 spectrum gives its 6pi pattern (Table 3.3b already has the benzene ASE row).

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain), bean stays open
RESULT: computations/benchmarks/RESULT_hueckel_zf1h.md (branch claude/project-thread-847z3v). Sign test pass 3/3 (pred > obs, +17 %, +33 %, +118 %), magnitude 0/3, both as preregistered. Open: NIST WebBook has no usable UV/Vis lambda_max for these four molecules; the targets used are transcribed literature values and need a citable source. Sign verdict holds across the reported ranges.

## Closed 2026-12-19
Targets now cited: OpenStax McMurry, Organic Chemistry (2023), sec. 14.8 Table 14.2 and sec. 14.9 (beta-carotene 455 nm). Re-run (commit 9835beb38, branch claude/project-thread-847z3v): sign 3/3 pass, magnitude 0/3, the uniform-chain failure preregistered as expected. Preregistered, run, recorded with a cited source, so done. A second Conditional route (Table 3.3b B5 polyene lambda_max) is noted in docs/audits/2026-12-19-zfm0-blocked-narrowing.md for a later preregistration.
