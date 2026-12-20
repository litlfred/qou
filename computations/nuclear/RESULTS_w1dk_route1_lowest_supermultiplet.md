# Results: lowest-supermultiplet shape, even-only vs R1 vs R2 (bean qou-w1dk, route 1, step 3)

Preregistration: step 3 of `PREREGISTRATION_w1dk_route1_odd_L_weights_from_H2_sector.md` (committed before the run). Probe `w1dk_route1_lowest_supermultiplet_probe.py`; output `w1dk-route1-lowest-supermultiplet.result.json`. Casimir arithmetic exact (Fractions); case coefficients c_T, c_G are the 60-dps values of step 2. `selected = "none"`, nothing scored, R1 and R2 both reported, neither chosen (coordinator, 2026-12-12 01:27Z).

ΔE(T) = E(T) − E(0) on A = 4k, S = 0 (k = 10 and 20 give identical ratios, so the shape is k-independent). Ratios ΔE/[T(T+1)] for T = 1..6:

| case | T=1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|
| even only | −16.00 | −8.565 | −8.565 | −7.078 | −7.078 | −6.441 |
| R1 (same isospin) | −11.49 | −6.494 | −6.494 | −5.495 | −5.495 | −5.067 |
| R2 (same spin) | −10.74 | −5.751 | −5.751 | −4.753 | −4.753 | −4.325 |

**Findings.**
- **No case is a pure T(T+1), T(T+4) or 4T(T+2) shape.** None of the three ratios ΔE/[T(T+1)], ΔE/[T(T+4)], ΔE/[4T(T+2)] is constant in T for any case. The shape is **staggered in pairs** (T = 2k and 2k+1 give equal ΔE/[T(T+1)]), a consequence of the supermultiplet labels changing with the parity of T.
- **R2 is the even-only curve times (1 − r) = 0.6715** at every T (10.743/16.00 = 0.6715), as step 2 proved.
- **R1 is a different curve**, closer to the even-only one at large T (ratio R1/even: 0.718 at T=1, 0.757 at T=2, 0.787 at T=6), so the odd-L reading changes the shape, not just the scale.

**Branching check (run after the above, `w1dk_route1_branching_check.py`, exact integer Gelfand–Tsetlin weights, SU(2)×SU(2) multiplicities by differences).** For T = 0..6 the assumed irrep (0,T,0) / (1,T−1,1) contains (S = 0, isospin T) with multiplicity 1 in every case. It is also the lowest-Casimir irrep containing (0,T) among all (P,P′,P″) with each label ≤ T+2 and n ≡ 0 mod 4 (8·C₂ = 0, 32, 48, 96, 128, 192, 240 for T = 0..6). So the irrep rule is confirmed for T ≤ 6 within that search range, and the pair-wise staggering is **not** an artefact of a wrong irrep choice. (Search range limited; outside it not checked.)

**Limits (scope a).** Only the spin-isospin operator is evaluated; the spatial symmetry that fixes which supermultiplet the nucleus is in is assumed. Nothing here is a statement about the real nucleus or production's D(D+4) term.
