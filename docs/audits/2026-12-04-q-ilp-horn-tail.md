# q-ILP partition function: horn split and certified tail (2026-12-04)

Owner card (20:21Z, "Which sieve should the horn speed up?"): **q-tetrahedra ILP partition sum**.
Probe: `computations/probes/q_ilp/q_ilp_horn_tail.py` (+ witness). Builds on PR 11348 (`q_ilp_partition_probe.py`,
`q_ilp_ehrhart_extend.py`, box k ≤ 12, m ≤ 4, 770 feasible states).

## Split

`Z(q) = Σ_feasible q^{−cost}`, `cost = 2(k₀+k₁+k₂) + 4(m₀+m₁)`.

* **Area**: the free sum over states that pass only the single-strand test (`2T_k(−s/2) ≥ 0`, closed form),
  `A = (Σ_{k passes} q^{−2k})³ · (Σ_{m≥1} q^{−4m})²`, a product of geometric series: closed form, diverges as `q → 1`
  like a q-Pochhammer (the horn's divergent area).
* **Volume**: the feasible density `Z/A` on the box, in `[0, 1]` (the block constraints). At q₀ on the k ≤ 12, m ≤ 4
  box it is 0.6368.

## Certified tail (all terms positive, block constraints dropped)

`Z − Z_box ≤ A_all − A_box`. At q₀:

| box (K, M) | tail bound / Z_box |
|---|---|
| (12, 4) — the PR 11348 box | 1.65 |
| (24, 8) | 0.35 |
| (48, 16) | 9.0e−3 |
| (96, 32) | 1.0e−5 |
| (200, 64) | 1.6e−11 |
| (400, 128) | 4.1e−23 |

## Findings

1. **The k ≤ 12, m ≤ 4 value of Z(q₀) is not converged.** The certified bound allows the true Z to be up to 2.65× the box
   value (the decreasing ILP share 15.7% → 4.8% → 2.4% across caps is the same effect). Any spread read off Z(q₀)
   (Ruling A, probe B) needs a box of at least (48, 16) for 1% or (96, 32) for 1e−5.
2. **Speed.** The tail bound is closed form, so the enumerator can stop at the first box whose bound meets the target,
   instead of sweeping caps. The block check is the cost: `|passing k ≤ K|³ · M²` states, each with five 27-term
   polynomials.
3. **Single strand at q₀** passes k ∈ {3, 6, …, 21, 23, 24, 26, 27, …}: multiples of 3 up to 21, then the Sturmian
   pattern (as recorded in PR 11348).

## Literature

Chapoton's q-Ehrhart polynomials (already ingested, `reading3_closed_form.segment_L`); the area/volume split is the
q-analogue of Ehrhart's leading coefficient (volume) times the cone's generating function (area).
