# Dossier 2B findings: cubic splitting leaves 82 standing, threatens 126 at c_fcc, and is a boundary-shape effect

Preregistration: `PREREGISTRATION.md`, pushed as 6f6b24cab before the probe existed. Probe
`oh_splitting_probe.py`, output `result.json`, log `run.out.txt`. Scope (a): diagnostic only.
Nothing fitted, nothing wired, no paper block changed, no measured value in any proof.

The comparator imports `computations/probes/shell_well_depth_gap2/shell_well_depth_probe.py`
from PR 14440 (head e8fd021c3) unchanged; its own `score()` reproduces the published G2a
closures (5 of 7 at A = 100, 7 of 7 at A = 208).

## 1. The orbital shells survive on the lattice

Spin-free closures (2 per spatial level, the 7 largest gaps) of the Dirichlet hopping operator:

| cluster | closures |
|---|---|
| site 201, octa 236 | 2, 8, 18, 20, 40 or 34, 58, 92 |
| site 225, octa 188 | 2, 8, 18, 20, 34, 40 or 52, 58 |
| corpus `fcc_ball(208)` (not O_h-invariant) | 2, 8, 18, 20, 34, 58, 92 |
| corpus `fcc_ball(100)` | 2, 8, 18, 20, 34, 36, 54 |
| corpus `fcc_ball(40)` | 2, 6, 8, 18, 22, 28, 52 |

At A ≈ 200 these are the spherical-box closures 2, 8, 18, 20, 34, 40, 58, 92. The cubic lattice
and the faceted boundary do not destroy the orbital shell structure there, even on the corpus
cluster, whose cut shell lifts all but one degeneracy. Every O_h-invariant eigenspace reduced to
whole irreps (the probe asserts this). The free-boundary graph Laplacian (check N) gives
different closures on every cluster, so the boundary condition matters as much as the lattice.

## 2. The cubic spread of each orbital multiplet

W_nl = top minus bottom level of the (n, l) multiplet, in t_hop and in ħω(A) at c_fcc / c = 1
(t_hop/ħω uses d = (3/2) λ̄_π and d = 1.81 λ̄_π):

| cluster | 1f | 1g | 1h | 1i |
|---|---|---|---|---|
| site 201 | 0.61 t (0.28 / 0.19 ħω) | 0.47 t (0.21 / 0.15) | 0.50 t (0.23 / 0.16) | 0.79 t (0.36 / 0.25) |
| site 225 | 0.14 t (0.07 / 0.05) | 0.23 t (0.11 / 0.07) | 0.86 t (0.41 / 0.28) | 1.14 t (0.54 / 0.37) |
| octa 188 | 0.50 t (0.22 / 0.15) | 1.10 t (0.49 / 0.34) | 0.83 t (0.37 / 0.25) | 1.43 t (0.64 / 0.44) |
| octa 236 | 0.24 t (0.12 / 0.08) | 0.47 t (0.23 / 0.16) | 0.59 t (0.28 / 0.19) | 0.62 t (0.30 / 0.20) |

The spread varies by a factor of up to 4 between clusters of nearly the same size (1f: 0.14 t
at site 225, 0.61 t at site 201). So it is set by the shape of the boundary facets, not by the
bulk FCC dispersion. The dossier's other suspect, the band anisotropy at k_F, would give a
smooth trend in A.

## 3. Verdicts against the production well's gaps

Production well gaps (PR 14440 G2a, read off its level list): 28 = 1f7/2 | 1f5/2, g = 0.385 ħω;
50 = 1g9/2 | 1g7/2, 0.495 ħω; 82 = 3s1/2 | 1h9/2, 0.584 ħω; 126 = 3p1/2 | 1i11/2, 0.460 ħω.
(Note: in this well 82 and 126 sit next to an s or p level, which has no cubic spread at all.)

| closure | c_fcc | c = 1 |
|---|---|---|
| 28 at A = 208 | unresolved (W = 0.28 against g = 0.38) | survives |
| 82 at A = 208 | **survives** (W_1h = 0.41 < 0.58) | survives |
| 126 at A = 208 | **fragmentation likely** (W_1i = 0.64 > 0.46) | survives (0.44 < 0.46, narrowly) |
| 28 at A = 100 | fragmentation likely | fragmentation likely (frozen labels), unresolved (deviation labels) |
| 50 at A = 100 | unresolved (frozen), likely (deviation) | survives (frozen), likely (deviation) |

The A = 208 verdicts are the same under both labellings. The A = 100 verdicts are not, so they
should be read as unreliable (see 4).

## 4. Deviation from the preregistration, and caveats

1. **Labelling deviation.** The frozen label (largest projected weight on r^(2k) h_lm) puts high
   l on small clusters, because there the l ≤ 8 subspaces nearly fill the cluster (for example
   "1j" as the fifth multiplet of site 135). After seeing this I added a second labelling, the
   weight in excess of a random vector's (rank V_l / |C|). It is reported beside the frozen one,
   never instead of it. On the four A ≈ 208 brackets the two agree, multiplet by multiplet,
   through 1i.
2. **The bound is first order.** It assumes the cubic term is small against the spin-orbit
   splitting. Here the two are comparable (W of 0.3 to 0.6 ħω against C·l ħω ≈ 0.3 to 0.7 ħω),
   so "survives" and "fragmentation likely" are estimates, not theorems.
3. **Two models are mixed.** W is the lattice cluster's own anisotropy, carried over to the
   Yukawa well's gaps through t_hop/ħω. The cluster has no spin-orbit term, so a lattice spin-orbit
   operator would be needed to test the closures directly. The corpus has none.
4. At 28 and 50 the two sides are the same orbital (1f, 1g), so the criterion W_lo + W_hi counts
   one spread twice. The true shrink of the gap is at most W, not 2W.
5. A = 40 has no comparator: the production well binds only 20 states there.

## Predictions versus outcome

- P1 (28, 82, 126 never spin-free closures): **missed for 28.** 28 = 2 × 14 appears on site 43,
  octa 92 and `fcc_ball(40)`. That is a 14-orbital box closure, not the spin-orbit 28. 82 and 126
  never appear. Held for 82 and 126.
- P2 (whole irreps; corpus clusters lift degeneracies): held. `fcc_ball(208)` keeps 1 degenerate
  eigenspace of 207.
- P3 (W_1f < W_1h < W_1i at the A ≈ 208 brackets): held on 3 of 4; missed on site 201
  (1f 0.61 > 1h 0.50).
- P4 (28 survives at A = 100 and 208, both c): **missed.** Unresolved at A = 208 at c_fcc, and
  fragmentation likely at A = 100.
- P5 (82 and 126 fragmentation likely at A = 208, c_fcc): **split.** 126 held, 82 missed
  (it survives, because its lower neighbour is 3s1/2).
- P6 (free boundary gives different closures): held, on every cluster.

## What this does and does not show

1. Decision rule: P5 held for 126. So the lattice-native shell model of Option 2B needs an
   O_h-restoring step (orientation averaging, or an isotropic stencil) before it can carry 126
   at c_fcc. 82 does not need it, and at c = 1 none of the A = 208 closures does.
2. The splitting is driven by the facets of the boundary, so the natural restoring step is over
   cluster shapes or orientations, not a change of the bulk stencil. That points at the same
   orientation question as dossier item 1A (flagged in triage: a free cluster takes its
   lowest-energy orientation, so averaging is a modelling choice).
3. Gap 3 caveat stands: the verdict at 126 changes between c_fcc and c = 1, because
   t_hop/ħω ∝ 1/c². This is the same density sensitivity PR 14440 found for the well depth.
4. Nothing here touches the combinatorial closures of Prop. 7.3.4(5) / 7.5.1(5). The probe is a
   diagnostic of Option 2B only.
