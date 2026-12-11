# M_tower F10n: nucleon coloured-Jones recursions and Newton slopes (F12f H7, route (a))

**Date:** 2026-12-01. **Epic:** `qou-mfx2`. **Branch / PR:** `claude/mtower-f10n-nucleon-recursions-2026-12-01`, #10634.
**Pre-registration:** [`computations/probes/mtower/briefs/f10n_recursions_register.md`](../../computations/probes/mtower/briefs/f10n_recursions_register.md)
(committed before any guess; amendment 1, the q-degree route, committed before it was computed).
Owner, relayed by the lead: "work all tractable".

## Tools (exact arithmetic only)

- [`f10n_jk_engine.c`](../../computations/probes/mtower/f10n_jk_engine.c): the F12f recoupling multisum compiled in C
  with OpenMP over GF(P), P < 2³⁰. The shared (σ₀σ₁⁻¹)³ prefix is formed once per channel. It has a multi-q mode for
  interpolation. Its output is identical to `f12f_jones_modp.py` for k = 1..12 on the 6 lift words and 3 controls.
  Cost ~k⁴ per colour (k = 200: 1.9 s on 4 cores).
- [`f10n_guess.py`](../../computations/probes/mtower/f10n_guess.py): an exact GF(P) guesser using the same acceptance
  rule as `f12f_guess.py`. It tests D_max per order, then bisects for the minimal D.
- [`f10n_degrees.py`](../../computations/probes/mtower/f10n_degrees.py): exact q-degrees of J_k(q). These come from an
  inverse NTT mod 998244353 of the values at q = gωʲ (N = 8192). The true exponents are recovered from g vs 2g, and
  span < N is checked.

## Controls (all pass)

| control | guessed recursion (q = 2, P = 1073741789) | δ_min(k), δ_max(k) (exact, k ≤ 12) |
|---|---|---|
| trefoil | order 2, z-degree 10, slopes {6, 0} | −3k² − 6k, −k |
| Hopf | order 2, z-degree 8, slopes {4, 0} | −2k² − 4k, 0 |
| T # T | order 3, z-degree 34, slopes {12, 6, 0} | −6k² − 11k, −3k |

Degree rule, calibrated here: the outer Newton slopes at ∞ are 2a_max and −2a_min, where a is the k² coefficient of
δ. Interior slopes (T # T's 6) are not visible from degrees.

## Results

**Recursions: none found; final lower bound at K = 450** (owner card "Record, finish 450"; q = 2, P = 1073741789,
file `f10n_guess_K450.out.txt`, table `f10n_jk_lift_q2_P1073741789.txt`). No recursion of order ≤ 8 exists for p, n or
any single lift word a–f with (r+1)(D+1) ≤ K − r − 10. That excludes z-degree D ≤ 218, 145, 108, 86, 71, 61, 53, 47 for
order r = 1, …, 8 respectively. The exclusion is exact over GF(P), modulo the specialisation caveat: a recursion over ℚ(q)
could reduce to zero at (q = 2, P), which is unlikely but possible, and no second (q, P) was run, per the owner's card.
F16n's a priori bound is ~10²¹ (Garoufalidis–Lê), so it gives no useful K. Compute stopped here, as instructed.

**Newton slopes via q-degrees (exact for k = 1..20, verified at every k).**

| word | δ_min(k) | δ_max(k) | slopes read off (−2a_min at z = 0, 2a_max at z = ∞) |
|---|---|---|---|
| **p** | −7k² − 11k | 4k² + 4k | **{14, 8}** |
| **n** | −7k² − 11k | 6k² + 6k | **{14, 12}** |
| a | −7k² − 11k | k²/2 − 2k (− ½ for odd k) | {14, 1} |
| b | −7k² − 11k | 4k² + 2k | {14, 8} |
| c | −5k² − 9k | 2k² | {10, 4} |
| d = e | −5k² − 7k | 4k² + 4k | {10, 8} |
| f | irregular to k = 20 (not yet quasi-polynomial) | 6k² + 6k | {?, 12} |

These match F16n's predictions from k ≤ 7 exactly (p {8, 14}, n {12, 14}); see the correction below for which end each slope sits at. The 20-colour range confirms them on 13 further
colours. Word a's period 2 is confirmed. f's δ_min has not stabilised by k = 20 and is left open.

**Correction (2026-12-01, after merge; F16p, PR #10676).** By Garoufalidis's theorem (Thm 1.2/1.4, cited), the
δ_max quadratic gives a slope at z = ∞ and the δ_min quadratic gives a slope at **z = 0**. An earlier version of this
section placed both at ∞, following F16n's empirical rule. F16p reports the δ formulas proven for all k ≥ 1 by the
state-sum bound plus adequacy (Lickorish Lemma 5.4 / Kalfagianni–Lee): δ_max for b, c, d = e and f, and δ_min for a and
b, with a replaced by its min-adequate 9-crossing equivalent a′. They are cited here, not re-checked.

**A nonzero slope c ≠ 0: SHOWN for p and n.** z = ∞: 8 (p), 12 (n). z = 0: 14 (both). Every control had slope 0 at
each end; here neither end shows 0.
- **NOT shown by degrees:** two distinct slopes at the SAME end, which is what Stokes data at that end needs.
  - On the three controls the guessed polygon was symmetric, so each end carried the same slope set.
  - If p's polygon is symmetric too, both ends carry {8, 14}. That is an expectation, not a result.
  - Only an accepted recursion settles it, and none exists below the K = 450 bound.
- A coefficient divisible by the prime would hide a term, so the exact degrees hold modulo that event. The extreme
  coefficients are tracked, and each sequence's quadratic holds at all 20 colours.

## Open

- The minimal recursion order and z-degree of p and n. F16n's lower bounds are r ≥ 2 and D ≥ 22 (p), 26 (n). This
  front's exact exclusion at K = 450 is stated above. F16n's heuristic (order 4–8, D ≈ 40–60) is already excluded up to
  D ≤ 47 (r = 8) up to D ≤ 86 (r = 4). The recursion is therefore larger than that heuristic, or of order > 8.
- The interior slopes. The degree route cannot see them; only an accepted recursion can.
