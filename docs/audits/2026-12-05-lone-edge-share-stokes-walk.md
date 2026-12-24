# What share does an edge carry in the Stokes walk? Applied to ²H and ³H (issue 12135)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/lone_edge_share/PREREGISTRATION.md), committed first · **Probe:** `lone_edge_share_probe.py` (needs `strong_contact_budget_mev` from PR 12115; mpmath only, 0 fitted parameters) · Scope (a)/(b). Nothing wired. Split with the Stokes pairing thread (PR 12113, owns the Markov-trace share).

## Literature
Yekutieli (arXiv 1007.1250, held): the boundary product of a 2-cell equals the integral of curvature over it; an interior edge is walked twice, once per face, in opposite orientations. A lone edge bounds a degenerate bigon (out and back, g·g⁻¹ = 1), so there is no enclosed curvature and nothing to share with. Corpus: `2026-08-30-nonabelian-stokes-and-the-surface-term`, `2026-12-05-port-cap-is-the-valence-budget`, PR 12113's edge-share preregistration.

## Two geometric facts
1. **The ½ is z_D at q = 1.** The Markov weight z_D = q³/(q²+1) equals ½ at q = 1, and the Hecke relation gives the average of the σ and σ⁻¹ edge shares as (q⁴+1)/(2q(q²+1)) = ½·(q²+q⁻²)/(q+q⁻¹) → ½. At q₀ these are 0.6127 (σ) and 0.5079 (average). So production's s = ½ is the classical limit of the walk's Markov share, not an independent constant (scope b, from PR 12113's P1 and the Hecke relation).
2. **Decomposition of production light nuclei** (PR 12115 evaluator): ²H: one edge, 2.2783 MeV, no cell. ³H: edges 6.3521, face cell 2.7803, Coulomb 0. The share that would give AME exactly is 0.9765 (²H) and 0.8975 (³H): a lone edge wants a share near 1, the edges of a triangle somewhat less. Those two numbers are targets, never rules.

## Result (5 rules, 8 preregistered checks)
Error vs AME, strong − corpus Coulomb only (the production shell term is not reproduced, so A ≥ 6 columns are not production numbers):

| rule | share | ²H | ³H | ⁴He | median \|err\| A=2..30 | within 10 % (of 198) |
|---|---|---|---|---|---|---|
| R0 production | ½ | −48.8 % | −29.8 % | −28.7 % | 13.1 % | 79 |
| R1 | z_D = 0.6127 | −37.3 | −21.3 | −23.7 | **8.6 %** | **116** |
| R2 | z_D − h/2 | −48.0 | −29.2 | −28.4 | 13.2 | 81 |
| R3 | 1/max(1,t_e) | +2.4 | +7.7 | −28.7 | 21.0 | 31 |
| R4 | min(1, 2/t_e) | **+2.4** | **+7.7** | **−6.3** | 13.8 | 66 |

t_e = number of triangles through the edge. Median and within-10 % columns are post hoc (the preregistered criterion was the mean, below).

- **Preregistered light-nucleus criterion** (≤ 10 % for ²H, ³H, ⁴He): only R4 passes (+2.4, +7.7, −6.3). R4 is "each of the two orientations of a walk through the edge takes half, capped at the whole edge": a lone edge and a triangle edge keep share 1, a bulk FCC edge (four triangles) keeps ½. It was declared before any share was computed and has no parameter.
- **Preregistered mean criterion** (mean |err| over A = 2..30 not worse than R0): **every rule fails**, R0 56.2 %, R1 64.4, R2 56.7, R3 72.7, R4 106.5. This criterion was badly chosen: the mean is dominated by near-unbound exotics (⁵Be: R0 +6708 %, ⁵B −502 %, ⁷He/⁶H +300 to +340 %), where AME binding is tiny. It carries no information and I report it as written; a rank statistic would have been the right test and is only post hoc here.
- **R1 (the Stokes thread's lone-edge share z_D) does not fix ²H** (−37 %), but is the best bulk rule by median (8.6 % vs 13.1 %, 116 vs 79 nuclei within 10 %). Post hoc, and the shell term is missing from all columns.

## Verdict
(a) The walk-count share R4 reproduces ²H, ³H, ⁴He to ≤ 8 % with zero parameters and leaves the bulk median essentially unchanged (13.8 vs 13.1 %), so the s = ½ of PR 12115 looks like the bulk value of a geometric count (an interior edge is walked twice) misapplied to edges that are walked once. This is a reading, not a derivation: that equal shares per walk is the right rule is exactly what R3 versus R4 shows is sensitive (R3 fails ⁴He by −29 %). ³He carries Coulomb: R4 gives +8.4 % there before the Coulomb site-sum refinements. (b) ½ = z_D(q=1) is exact.
Trial count 8 checks, 5 rules; fitted parameters 0; R3 and R4 differ by one convention and I cannot tell from this data which is "the" Stokes rule. Not tested: the 6-strand ordered product behind z_D (PR 12113), the Q_β and g channels, Coulomb on the lone edge.

## Options (owner / bond-share thread)
1. Do nothing (default): production stays at s = ½, ²H −48.8 %.
2. Wire R4 as a Conditional row behind a Lean class "an edge's share is min(1, 2/triangles through it)" (needs the class compiled first, owner go, rerun of the 2542-nucleus table including the shell term). Recommendation (judgement): this one, after the table rerun; it is the only non-fitted rule that fixes the light nuclei without moving the bulk median.
3. Ask the Stokes thread whether the ordered-product walk gives R4 or R3 (distinguishes them at ⁴He).

## Addendum (paired test, preregistered in `PREREGISTRATION_PAIRED.md` before the run): R4 fails the bulk, R1 passes it
Population: 162 AME nuclei with 2 ≤ A ≤ 40 and B/A ≥ 5 MeV (exotics excluded by a cut fixed in advance). 8 checks, 4 rules.

| rule | wins vs R0 | median \|err\| | median signed err | within 10 % |
|---|---|---|---|---|
| R0 (½) | n/a | 11.0 % | **−10.0 %** | 73 |
| R1 (z_D) | **75.9 %** | **6.7 %** | **−0.4 %** | 110 |
| R2 (z_D − h/2) | 83.3 % | 10.6 % | −9.3 % | 75 |
| R3 (1/t) | 12.3 % | 21.0 % | −21.0 % | 22 |
| R4 (min(1,2/t)) | 43.2 % | 11.4 % | **+11.4 %** | 63 |

- **R4 fails** (wins 43 % < 60 %): it fixes ²H, ³H, ⁴He but over-binds every A ≥ 6 by about +11 % (per-A medians +8 % to +18 %), because most FCC edges have t ≤ 2 and keep share 1. The recommendation in the verdict above to wire R4 is **withdrawn**; R4 is a light-nucleus fit of shape, not a share law.
- **R1 passes** and is nearly unbiased in the bulk (−0.4 %) with the shell term still absent from every column, so with production's shell term added it would over-bind; this is not a claim that z_D is the bulk share. R0 is biased −10 % and R2 the same, so the bulk wants about z_D = 0.6127 and not ½, while the lone edge (²H) and a triangle edge (³H) want about 0.98 and 0.90.
- **Net:** no single share reproduces light and bulk. A geometric rule must give about 1 at t = 0, about 0.9 at t = 1 and about 0.61 in the bulk; min(1, 2/t) gives the first two and ½ in the bulk, z_D gives the bulk and −37 % at ²H. Declared per-A medians are in the witness. Which function of the walk count s(t) the ordered product gives is the open question for the Stokes thread (their PR 12113 probe measures it for 2 and 3 edges), and I have not fitted one.
