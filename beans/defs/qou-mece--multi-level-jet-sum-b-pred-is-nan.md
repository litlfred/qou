---
# qou-mece
$schema: bean/1.0.0
title: multi-level-jet-sum producer prints nan for every B_pred
status: completed
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-23T11:36:49Z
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

## 2026-12-23 07:55Z claimed (thread "Drain the stability backlog chores")

Owner card tap 07:12:00Z 2026-12-23, verbatim option "Extend to all z off the poles" on "Extend the q-factorial generating function past its current domain cutoff?". Scope: remove the |z| >= q cutoff from every production copy of Phi_q (computations/_phi_q_util.py, mass_endomorphism.py Phi_q and Phi_q_mp, substrate/hecke_core.py, habiro/habiro_exact_mass_endomorphism.py); find every witness that evaluated in the changed region (trace hook, not committed), refresh those under the moved-values procedure, and update the sim block sim:multi-level-jet-sum.

Done 2026-12-23. PR #18211 merged (merge commit ddf25bb46d). Evidence: the |z| ≥ q cutoff is gone from _phi_q_util.phi_q, mass_endomorphism Phi_q/Phi_q_mp, substrate/hecke_core.Phi_q and habiro_exact_mass_endomorphism.Phi_q_mpfr, so Φ_q is defined at every z off its poles at z = q^k, as the owner chose on the card at 07:12:00Z ("Extend to all z off the poles"). The PR lists the five refreshed witnesses before and after. The gates passed at head 790a0bcdb6.
