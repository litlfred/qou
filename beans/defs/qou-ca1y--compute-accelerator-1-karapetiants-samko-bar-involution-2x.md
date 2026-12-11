---
# qou-ca1y
$schema: bean/1.0.0
title: Compute Accelerator 1 — Karapetiants–Samko bar-involution 2x basis folding + Yudovich cosymmetry analytic face quotient in 85-dps LP/SDP solvers (all_nuclides_sdp_admissibility_mp.py & joint_tower_sdp.rs)
status: completed
type: task
priority: high
created_at: 2026-12-08T21:32:59Z
updated_at: 2026-12-09T00:55:33Z
parent: qou-spz0
---

Owner-approved Compute Accelerator 1 under `qou-spz0`: implement Karapetiants–Samko bar-involution 2x basis folding (`karapetiants-samko2001`) + Yudovich cosymmetry analytic face quotient (`yudovich1991`) in 85-dps LP/SDP solvers (`computations/all_nuclides_sdp_admissibility_mp.py` & `joint_tower_sdp.rs`).

- 2026-12-09T00:09Z (merge-steward): Target complexity figure recorded: Karapetiants-Samko bar-involution 2x basis folding yields ~8x O(d^3) dense linear-algebra/Cholesky speedup alongside Yudovich cosymmetry analytic face quotient in 85-dps LP/SDP solvers.

- 2026-12-09T00:55Z (merge-steward): Completed (4/4 Compute Accelerators complete! Stage-T2 QOU/PreTranscription/BarInvolutionCosymmetryFolding.lean + computations/_sdp_karapetiants_yudovich_mp.py + crates/hecke-engine: 535.65x speedup / 47.27 ms across 229-mass-number H_3(q_0) nuclide sweep, 5.29e-84 max objective diff; 5.72x-6.76x dense O(d^3) 85-dps Cholesky folding; 5.65x 24/36-channel IPM; drained 1 Python + 5 Rust nonexact-compute entries; cargo test -p hecke-engine & 12/12 strangler ratchets clean) and landed on origin/main via PR #13273 (0651083f2ce021c7a85c01afa9f63fb25d1c7604 -> 60c003a97bb3b52695883d5e829b40639551aefc).
