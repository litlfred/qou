---
# qou-mece
$schema: bean/1.0.0
title: multi-level-jet-sum producer prints nan for every B_pred
status: todo
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T21:40:00Z
parent: qou-agvb
---

computations/multi_level_jet_sum.py on main prints B_pred = nan and |Δm/m| = nan for all ten atoms, and says 'Jet-level multi-level summation is STUBBED'. The committed witness still holds the old finite values. The paper sim block sim:multi-level-jet-sum (mass-theory/multi-level-jet-sum-sim) shows this output. Find where the nan comes from, fix it, then refresh the witness and the sim text.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

## 2026-12-22 21:50Z claimed
Claimed by the thread "Update the shape-of-a-drum work for the vacuum ring" (self-serve). This covers the producer fix only; the witness refresh waits for the owner card on moved values.

## 2026-12-22 22:10Z cause found
- The nan comes from computations/mass_endomorphism.py Phi_q. It returns inf whenever |z| >= q0 (1.10998). The deuteron per-generator volume V_full from pyhecke atom_per_generator_volumes is now 1.2824 > q0, so desc+single+cross = inf, and inf - inf = nan.
- q0 is the same as when the witness was written (2026-08-16), so the input volumes changed. This was before the history root 705609d9ac2, so the move cannot be bisected; the run at 705609d9ac2 already gives nan.
- The guard is stricter than the mathematics. The product prod_k (1 - q^-k z)^-1 converges for every z when q > 1, with poles only at z = q^k. For q < z < q^2, though, one factor is negative, so Phi_q < 0.
- Owner question: should Phi_q be extended past |z| = q0 (the formula is defined there), or is the region |z| < q0 the intended domain, in which case this route is out of scope and the sim block should say so? Not fixed here; this changes values and the paper sim block sim:multi-level-jet-sum.
