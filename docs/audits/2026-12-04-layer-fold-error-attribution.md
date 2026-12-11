# Why layer folding raised the binding error (29.73 % → 31.57 %)

Date: 2026-12-04. Preregistration: `2026-12-04-layer-fold-error-attribution-PREREGISTRATION.md`.
Probe: `computations/probes/tetra_fold_magic/layer_error_attribution.py`, witness
`layer-error-attribution.witness.json`. AME2020 (2548 nuclides, A ≤ 420) is a comparison
only. On this set the mean abs error is radial 30.12 %, layers 31.96 % (the mass table's
29.73 / 31.57 is the same comparison on its 2542-nuclide set).

## 1. Where the extra error sits (layers minus radial, nucleus by nucleus)

Columns: change in |error| (percentage points), and the change in each strong term as a
percentage of the measured binding. Negative term change = less binding.

| group | n | Δ\|err\| | bonds E | faces F | tetrahedra T | hinges H | edges per nucleon |
|---|---|---|---|---|---|---|---|
| A 2–16 | 71 | 0.00 | 0 | 0 | 0 | 0 | 0 |
| A 17–56 | 327 | +1.44 | +0.10 | −0.25 | **−1.11** | −0.24 | +0.030 |
| A 57–150 | 1083 | +2.06 | +0.04 | −0.59 | **−1.14** | −0.38 | +0.014 |
| A 151–420 | 1067 | +1.86 | +0.06 | −0.72 | **−0.84** | −0.35 | +0.023 |
| closed layer (A = 40, 80, 140, ...) | 52 | +1.15 | +0.08 | −0.30 | −0.68 | −0.25 | +0.034 |
| layer fill 0–0.2 | 601 | +1.24 | +0.11 | −0.27 | −0.78 | −0.30 | +0.037 |
| layer fill 0.2–0.8 | 1462 | +2.08 | +0.03 | −0.68 | −1.09 | −0.36 | +0.013 |
| layer fill 0.8–1 | 433 | +1.92 | +0.05 | −0.71 | −0.93 | −0.33 | +0.016 |
| \|N−Z\| ≤ 4 | 359 | +1.18 | +0.12 | +0.23 | −1.23 | −0.30 | +0.020 |
| \|N−Z\| 5–20 | 922 | +1.71 | +0.06 | −0.38 | −1.07 | −0.34 | +0.017 |
| \|N−Z\| > 20 | 1267 | +2.12 | +0.03 | **−0.96** | −0.84 | −0.34 | +0.021 |
| magic Z or N | 238 | +1.50 | +0.07 | −0.46 | −0.84 | −0.27 | +0.022 |

Coulomb contributes exactly zero (the corpus Coulomb depends only on Z and A).

## 2. Verdicts

| | prediction | result |
|---|---|---|
| R1 | Coulomb contributes zero | holds (by construction) |
| R2 | loss near zero at full layers, largest mid-layer | **half**: largest mid-layer (+2.08), but full layers still lose +1.15 |
| R3 | loss mostly in bonds E | **failed**: layers have slightly MORE contacts; the loss is tetrahedra (about 60 %), faces and hinges |
| R4 | no strong N−Z dependence | holds within a factor 2 (1.18 / 1.71 / 2.12), but the face loss grows with \|N−Z\| |

## 3. The mechanism

1. **Fewer complete tetrahedra, not fewer contacts.** A taxicab layer is an octahedron.
   For the same number of nucleons it has as many nearest-neighbour contacts as a sphere
   (edges per nucleon +0.01 to +0.04), but fewer complete tetrahedral cells: ¹²⁰Sn 135 → 127,
   ²⁰⁸Pb 257 → 246. The model pays its largest per-cell weight on tetrahedra, so binding falls.
2. **Protons pushed inward.** The proton sites are fixed by sublattice parity and taken in
   placement order. With layers the in-layer greedy rule leaves protons more central
   (mean square radius ratio p/n: ²⁰⁸Pb 44.0/56.6 radial, 46.4/59.8 layers; the neutron skin
   grows), so fewer faces are mixed p–n. That is the face loss growing with \|N−Z\|.
3. **The big gaps at N = 20 and 28 were lopsided filling, not the layer closure.** Fix F1
   below keeps layers as the primary key and only makes each partial layer compact. Its
   gaps at 8, 20 and 28 are identical to radial (1.76, 7.87, 7.53 MeV). So the 16.8 and
   13.3 MeV gaps reported for layers came from the order inside a layer. I reported them
   earlier as an effect of layer folding; that reading was wrong.

## 4. Candidate fixes (no fitted parameters)

| ordering | mean abs error | S2n drop N = 8 / 20 / 28 / 50 / 82 / 126 (MeV) |
|---|---|---|
| radial (old production) | 30.12 % | 1.76 / 7.87 / 7.53 / 2.31 / 0.31 / −0.04 |
| layers, greedy in layer (current production) | 31.96 % | 0.36 / 16.81 / 13.29 / 0.48 / 0.12 / −0.34 |
| **F1: layers, compact in layer** | **30.76 %** | 1.76 / 7.87 / 7.53 / −0.71 / −0.56 / **3.12** |
| F2: layers, Cook cylinder (largest j first) | 33.08 % | −2.56 / −5.28 / 5.28 / 0.62 / 0.49 / 1.39 |
| AME2020 | — | 7.66 / 4.42 / 5.17 / 4.64 / 4.50 / 3.60 |

- F1 recovers 1.2 of the 1.84 points, keeps the layer closures as the primary key, and is the
  only ordering with a gap at N = 126 near the measured one. It has negative gaps at 50 and 82.
- F2, the FCC-model spin-orbit order, is worse on every count. Ordering sites alone does not
  produce spin-orbit.

What this points at: the remaining fault is the **surface**. Whatever the ordering, the
surface cells (incomplete tetrahedra) and the proton placement decide the number; no
ordering can make 50 and 82 appear. Both point to a surface or spin-orbit term rather than
to the fold count. That is the open item for the Dirac thread (bean `qou-jn4w`).

## Addendum: F1 in production (owner card 2026-12-04, "Switch to F1")

`build_fcc_shell_ordering(layers=True)` now sorts each layer by squared distance to
the hole, then contacts (F1). Regenerated `mass-table-comprehensive.witness.json` and
the scorecard: binding error on the 2,542-nuclide cohort is **30.37 % mean / 31.78 %
median** (layers with the greedy fill: 31.57 % / 33.13 %; radial: 29.73 %). 42 of 2,542
within 10 % (was 36). The remaining gap to radial (0.6 points) is the tetrahedron count
loss at partial layers; the N = 50, 82 gaps still need a surface / spin–orbit term.
