# Spin-orbit source hunt, round 1: eight frozen derived pairs (2026-12-20)

This is the hunt half of the owner card of 2026-12-20, "What should the next magic-numbers
step be?" (option "Both, write-up first"). The probe is `computations/probes/so_source_hunt/`,
preregistered in its `PREREGISTRATION.md` with the candidate list frozen before the first run.
Scoring uses the exact 7-largest-gaps test from
[`2026-12-20-magic-numbers-exact-region.md`](2026-12-20-magic-numbers-exact-region.md),
with levels N ≤ 8, cut-offs 140, 168 and 184, and both the plain and the centroid
conventions. q₀ comes from the repo's exact string; no measured value is used.

## Results (hits of 7; * marks 7 of 7)

| id | C | D | C/D | plain 140/168/184 | centroid 140/168/184 |
|---|---|---|---|---|---|
| K1 | −2c_so | −c_reeb | 18.19 | 6/6/6 | 6/6/6 |
| K2 | −c_so | −c_reeb | 9.09 | 5/5/4 | 4/4/3 |
| K3 | −2c_so | −c_reeb/2 | 36.37 | 4/4/4 | 3/3/3 |
| K4 (control) | −(q−1) | −(q−1)² | 9.09 | 6/6/6 | 5/5/4 |
| K5 | −(q−q⁻¹) | −(q−q⁻¹)²/4 | 19.13 | 4/4/4 | 5/5/5 |
| K6 | −2c_so | −c_so/2 | 4 | 3/3/3 | 5/5/4 |
| K7 | −(1−q⁻¹) | −(1−q⁻¹)/4 | 4 | 6/6/6 | 6/6/6 |
| K8 (control) | −(q−1) | −(q−1)/4 | 4 | 6/6/6 | 7*/6/6 |

Here c_so = q⁻¹(1−q⁻¹) and c_reeb = (1−q⁻¹)², from the Dirac three-term partition
c_orb + 2c_so + c_reeb = 1. In total 48 scorings were made: 8 pairs × 2 conventions × 3
cut-offs.

- **P10 holds.** No derived candidate (K1 to K7) gives 7 of 7 at any cut-off.
- **P11 fails.** The bare kinetic pair K4 reaches 6 of 7 in the plain convention, not ≤ 5.
- **P12 holds.** The control K8 passes only at cut-off 140, as in PR #16202.

## Reading

None of the frozen derived pairs produces the ladder. The best, K1 (the Dirac cross term as
l·s and the Reeb term as orbit-orbit), reaches 6 of 7 at every cut-off, with C/D ≈ 18. That
ratio is inside the old numeric window (2.2 to 22), but the strength misses. The only 7-of-7
point is the μ = ½ control at the lenient cut-off. So the derived-scale question stays open,
and this round adds an exact negative for eight natural pairs.

## Next

- A second round needs a new source of D that does not come from the same q-monomials, for
  example the l-resolved finite-well surface of the 2026-12-06 audits, in exact form. It
  must be preregistered before it is scored.
