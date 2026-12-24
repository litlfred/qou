---
# qou-zf1g
$schema: bean/1.0.0
title: 'Carbon colour from the honeycomb spectrum: graphite black, graphene absorbs pi*alpha'
status: todo
type: task
priority: high
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:15:00Z
updated_at: 2026-12-19T03:41:33Z
parent: qou-zfe1
---

Source: Carl 2026-12-11 19:05Z, "check electrical network spectral properties". The MathlibExt/Electrical library
(weighted Laplacian spectra, rank-one moves, Kron/Schur reduction over a comm ring) applies to the carbon lattice graph.
Observables: (1) the honeycomb adjacency spectrum has no gap (Dirac points), so graphite absorbs at every visible wavelength and looks black.
This is a pure graph-spectrum statement, provable in Lean now. (2) The single-layer graphene absorbance is pi*alpha (about 2.29 percent
with the Form C alpha), against 2.3 +- 0.1 percent measured (Nair et al. 2008, Science 320, 1308). Blocked part: the optical-response
(Kubo) step from the spectrum to the absorbance is not in the corpus. Diamond (sp3, all bonds saturated) has a gap: the ratio gap/E_h is
about 0.20, out of scope until band structure exists.

Preregistration rule: see milestone qou-zfm0.


## Result 2026-12-19 (zfm0 drain), bean stays open
RESULT: computations/benchmarks/RESULT_honeycomb_zf1g.md (branch claude/project-thread-847z3v). G1: 1 + w + w^2 = 0 exactly (gapless) pass. G2: pi alpha (Form C) = 2.2925 % vs 2.3 +- 0.1 % pass; tests alpha only. Open: G1 in Lean (MathlibExt/Electrical) and the Kubo step.


## Triage 2026-12-22 (Bohr thread, https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z), not run
G1 is already proved on main (QOU/Core/HoneycombGaplessAlgebra.lean, commit 5627a580143). Only the Kubo step (spectrum to absorbance pi*alpha) is open, and nothing in the corpus supplies it.
