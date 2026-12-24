---
name: sequential-capture-variance
description: 2026-12-03 h^6 same-receiver product-rule defect carries generator variance 1+hz-z^2 (PR #11094 merged, #11119 cluster, issue #11084)
metadata:
  type: project
  modified: 2026-12-04T04:22:20.997291+00:00
---
- Lean (sorry-free, mass-endomorphism/sequential-capture-variance-factor.lean): Markov trace is a character iff-direction z²=hz+1 ⇒ multiplicative; so product-rule defect X divisible by V=1+hz−z² (probe P1 68/68, P2 148/148 lead m h⁶). PR #11094 merged.
- Under D, V=[3]/[2]² ≈0.753 at q0; He4 relative defect 1.2–2.2e-4; P3 12/16 (miss, pnpn-over 0.49).
- Round 2 (PR #11119): multiplicative cumulants; same-receiver pair h⁶, all cumulants ÷V; "connected" must include triangles {i2,i3,23} (K−1 at h⁷).
- Round 3: fixed-A interval bound of X/(V h⁶ free^|S|) on q∈[1,111/100] (sequential_capture_bound_probe.py). Route card (fixed-A vs linked-cluster vs norm vs stop) posted 22:0xZ; user asked "B?" — told them linked-cluster is right for all A, fixed-A is its base case; card still open.
- Rounds 3-5 (PR #11149 merged, #11151 open): fixed-A rigorous 0.40m<=R<=1.20m (N=256); pair cumulant exactly local A=3 vs 4 (Lean pairCumulant_local(_above)); |K-1| at q0 pair 5.4e-5, triangle 1.9e-5, triple 8e-7; Kotecky-Preiss holds A<=452 assuming locality. Round 6: PR #11160 merged (Lean transportedBond_comm: bond commutes with crossed untouched nucleon; Markov-move factorization still open); A=5 triple locality 6/6 exact (PR #11163). Card closed as option 0 after user "Go". Round 7: PR #11164 proves the Markov move in Lean (towerTr_insHom_mul, insHom gap map; over-bonds only; word identity argued not formalized; under variant open).
- Fraction intervals: use small-denominator grid (111/100 cover), 50-digit q0 grid was 40x slower.
- Verifying content-block Lean: cache lacks MassEndomorphism oleans; build markov-trace-recursive-reducer + markov-trace-hecke-functional with lean -o into a shadow dir (~40 s).
- Round 9 (PR 11193): A=5 size-4 same-receiver cumulant +7.24e-9 (pairs +4.75e-5, triples -7.41e-7), over=under to 75 digits, KP geometric window A<=235, no A-uniform bound. Under 4-bond needs FixedPointTrace (mpf OOMs at 14 GB).
Branch claude/project-thread-qc2vig. See [[coulomb-error-cartan-graph-circuit]].
