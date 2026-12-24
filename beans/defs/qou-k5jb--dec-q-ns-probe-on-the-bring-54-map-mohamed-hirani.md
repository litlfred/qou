---
# qou-k5jb
$schema: bean/1.0.0
title: DEC q-NS probe on the Bring {5,4} map (Mohamed-Hirani-Samtaney scheme)
status: completed
type: task
priority: normal
created_at: 2026-11-25T15:52:42Z
updated_at: 2026-12-22T13:34:20Z
parent: qou-qrrb
---

Linearised and nonlinear DEC Navier-Stokes on the exact Bring cochain complex (computations/probes/bring54_cochain_complex_probe.py). Exact or mpmath, no float64. Measure decay rates; expected: 8 harmonic velocity modes never decay (dim ker Delta_1 = 8), enstrophy decays at >= 5 - sqrt 5 under the linear part. Framed as a model computation; it says nothing about 3D regularity (2D NS is globally regular classically). Source library/arxiv-1508.01166v2.

2026-11-25: Mohamed-Hirani-Samtaney's stream-function form U = *d*dPsi (arxiv-1508.01166v2 §3.3, pp. 10-16) makes every velocity coexact, so on genus 4 it drops the 8 harmonic 1-cochains. The probe must add the harmonic component explicitly. The scheme also assumes a pairwise-Delaunay simplicial mesh (§3.1, pp. 7-8), while the Bring map is pentagonal: either subdivide into the 240 (2,4,5) triangles or use unit-weight combinatorial stars, and say which.

2026-11-25 handover. DONE: computations/probes/bring54_dec_qns_probe.py (shared builder bring54_map.py). Exact checks E1-E5 pass: div-free space 31 = 8 harmonic + 23 coexact; linear rates nu*{4^5,6^5,10,(5-sqrt5)^6,(5+sqrt5)^6} and harmonic 0^8; harmonic fields are exact steady states of the full Lamb-form model; dE/dt = -nu*enstrophy exactly. Numerics (mpmath dps 40, RK4, T=20, dt=1/40): pure harmonic data is stationary; pure coexact data at amp 1 transfers energy into the harmonic modes (0 -> 0.0014 of 0.5) while the rest decays. IN FLIGHT: amp-20 runs plus witness; then commit the witness. NEXT: report in the audit item 4; hand the data to the qou-0nqs child (session_01EucfRp1HyniH3qQb1YGVWb). BLOCKERS: none. ROUTE: the Lamb-form J is a modelling choice; a different advection discretisation changes N-numbers only, not E1-E5.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-22T13:34Z thread "Drain the exposition backlog lane"

## 2026-12-22 closed (exposition lane), checked on main b1a81f4928
Probe and witness are on main: computations/probes/bring54_dec_qns_probe.py and bring54-dec-qns.witness.json, "allPassed": true, 12 of 12. The amp-20 runs that were in flight are in it: N4 "harmonic energy 20.2631119389953 -> 17.3429935123696". Reported in docs/audits/2026-11-25-holography-qns-essay-review.md:165 and docs/audits/2026-11-25-qns-literature-formalisation.md:218.
