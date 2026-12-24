---
# qou-hkab
$schema: bean/1.0.0
title: 'Odd-A near-regular bond graphs at A = 5, 7: test the ±3 staggering prediction'
status: completed
type: task
priority: low
created_at: 2026-11-29T23:15:00Z
updated_at: 2026-11-29T23:15:00Z
parent: qou-qdpz
---

Pre-registered P-C3 (nucleus-3d-probes/PREREG-route-A.md) untested: only even A computed.

Source: thread "Map the open problems behind the accuracy gap" (2026-11-29), map https://claude.ai/artifact/KZbKapybNbD2uVwDsFjwgx, notes /mnt/project-files/accuracy-gap-problems-2026-11-29/.

## Done when
Exact traces at A=5,7 and the prediction marked held or failed.

## 2026-12-22 drain lane D3: re-measured, unchanged

Checked on main 34df18fb90d: every PR this item cites is closed (merged or superseded), and nothing landed since its last entry that settles the open part. Status stays todo; no claim taken.
P-C3 is preregistered in `/mnt/project-files/accuracy-gap-problems-2026-11-29/nucleus-3d-probes/PREREG-route-A.md` (item 5) and still untested; its runner (`run.py`) pins an old q0 literal, so a run needs the current pin and the odd-A candidate graphs written down first.

## 2026-12-22 claim (thread "Prove the 3D binding network conjectures")

Claimed to run the preregistered P-C3 test at A = 5 and 7 (literature check first, current q0 pin, odd-A graphs written down before the run).

## 2026-12-22 done: P-C3 tested at A = 5, 7 (thread "Prove the 3D binding network conjectures")

Exact traces on all 21 odd-A candidates (4 at A = 5, 17 at A = 7; 3-edge-colourable, max degree 3, 3⌊A/2⌋ edges), listed in `/mnt/project-files/drain-d3-2026-12-22/hkab/PREREG-addendum-odd-A.md` before any trace. Results: `/mnt/project-files/drain-d3-2026-12-22/hkab/RESULTS.md`. Quoted: "Δ²R | −2.71295 | +2.71942 | −2.72807 | +2.73016" for A = 4, 5, 6, 7 at the muon pin. **P-C3 as stated fails** (amplitude ≈ 2.72, not 3; off by 0.27–0.29 > h = 0.104), **the A-independence part held** (|Δ²R(7) − Δ²R(5)| = 0.011). The gap is the strand-reuse deficit staggering with the degree parity.
