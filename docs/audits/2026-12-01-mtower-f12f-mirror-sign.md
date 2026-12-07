# M_tower F12f: the mirror test. R vs R⁻¹ does NOT fix the tower's sign

2026-12-01. The owner chose "Run the mirror test (Recommended)" on the F12e sign card.
Pre-registered: `computations/probes/mtower/f12f_preregistration.md`. Probe:
`f12f_mirror_probe.py`, output `f12f_mirror_probe.out.txt`. Engine: the F11b link chart
(F2c words) with w_k = τ(P_k), x_k = 1/R̂_k, K = 1..4. These are illustration settings, not
the production chart. No AME value is used to choose anything; the AME column is a
diagnostic only.

**The mirror map.** A Hecke letter cσ + d = aσ + bσ⁻¹ maps to aσ⁻¹ + bσ, i.e.
(c, d) ↦ (c, −c·h − d). It sends σ ↔ σ⁻¹ and fixes (σ + σ⁻¹)/2. It is an involution
(checked exactly). It is the braid mirror evaluated in the same H_n(q) with the same trace,
so it gives the mirror link's invariant.

## Results, K = 4

| piece | S | D = −S | S(mirror) |
|---|---|---|---|
| p | −0.4851 | +0.4851 | −1.5916 |
| n | −0.9629 | +0.9629 | −1.4710 |
| G (γγ V³) | −0.8489 | +0.8489 | −0.8489 (mirror-invariant) |
| bond.p | −1.0875 | +1.0875 | −1.8078 |
| bond.n | −1.4044 | +1.4044 | −1.7330 |

The mirror changes the R̂_k: for p, (1.34, 1.03, 1.40, 3.72) becomes (3.34, 4.17, 7.61, 21.6).
But every mirrored functional stays ≤ 0. Per-bond binding: b_S(p) = +0.602 and
b_mirror(p) = +0.216; b_S(n) = +0.442 and b_mirror(n) = +0.262. **No sign flips.**

| nucleus (MeV, cell P) | B_S | B_D | B_mirror | AME |
|---|---|---|---|---|
| ²H | 0.3454 | −0.3454 | 0.2050 | 2.2246 |
| ³H | 0.6909 | −0.6909 | 0.4100 | 8.4818 |
| ³He | 0.8168 | −0.8168 | 0.3741 | 7.7180 |
| ⁴He | 1.1622 | −1.1622 | 0.5791 | 28.2957 |
| ¹²C | 4.4292 | −4.4292 | 2.0757 | 92.1617 |

⁴He/²H is 3.364 for S and D (the ratio is sign-blind) and 2.825 for the mirror, against
12.72 in AME.

## Verdicts

- **(a) Does the mirror world carry the opposite sign? NO.** S(mirror) ≤ 0 and its binding
  is positive, like S. The mirror world is bound under S and unbound under the mass-positive
  form D, exactly like the original. It changes magnitudes, not the sign.
- **(b) Is it a derived reason to fix the sign? REFUTED.** R vs R⁻¹ (the mirror) is not the
  S ↔ D datum. F12e part 3's prefactor match (Ř⁻¹ has parameter −h) does not survive the
  full mirror, because the R̂_k change too, and the functional g(1/R̂) stays ≤ 0 for any
  R̂ ≥ 1. The sign is therefore fixed by nothing derived so far. It stays ONE open choice
  together with the orientation (modulo ΔΘ, F12e part 3).
- **(c) Ratios.** ⁴He/²H: 3.364 (S or D) and 2.825 (mirror), against 12.72. Both are far
  from it, and the mirror is further. **κ ratios: not computed.** The lead's
  cluster-decomposition κ is not defined in anything I hold. A pointer to its definition is
  needed.

The structural reason the sign cannot come from the words: g(x) = f(x) − f(1) ≤ 0 for every
x ≤ 1, and any word whose R̂_k ≥ 1 gives x_k ≤ 1. So no choice of word (mirror or not) can
reach D from S. The sign lives in the functional (S vs D, or equivalently the orientation),
not in the braid.
