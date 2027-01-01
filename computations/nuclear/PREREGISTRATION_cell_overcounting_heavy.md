# Preregistration: do the cells over-count at heavy A? (target 5, step 11)

Written and pushed before `cell_overcounting_heavy_probe.py` is run on any data.

**Owner choice**, 2026-12-30 02:51Z, verbatim: "Look for overcounting in the cells".

## Literature and corpus first

**Literature.**
- The energy of a cluster is the sum of its connected increments: the Möbius inversion over subsets, in the cluster expansion of Kikuchi (Phys. Rev. 81, 988, 1951) and in the Ursell–Mayer expansion.
- A model that adds full cell energies on top of the energies of their sub-cells counts the sub-cells twice.
- Port budgets are b-matchings (Tutte 1952; Schrijver 2003, ch. 31–33).

**Corpus.** Production's strong volume coefficient is 16.1345 MeV per nucleon:

| channel | MeV per nucleon |
|---|---|
| like edges | 2.389 |
| pn edge excess | 3.685 |
| faces | 6.475 |
| tetrahedra | 1.976 |
| hinges | 0.629 |
| octahedra | 0.981 |

Already established:
- The edges already carry a sharing rule: an edge in k cells gets `z_m q^{-k/2}`.
- The face, tetrahedron and octahedron masses carry a per-corner cap `(3/deg)^{1/m}`.
- Tower cumulants (Möbius increments of the braid energy, 2026-12-24) give the wrong sign for three-nucleon cells.
- The shelling rule cannot derive `bρ²` or `bρ⁴` (`2026-12-27-cell-weight-shelling.md`).
- Production's face mass exceeds the three-bond port capacity from ⁸Be to ⁴⁰Ca, by 1.46 to 2.27 times for whole placements (`2026-12-27-face-port-sharing.md`). It equals the uniform fractional value in the bulk.
- Lean `card_triangles_le_card`: a graph with maximum degree three has at most A triangles.

**Reference.** L1 with the Coulomb energy completed by the derived exchange term (step 10b). Its mean
signed residual is +28.9 MeV at A 151–270 and +18.2 MeV at A 57–150.

## Readings tested (no free number)

- **K1, no hinges.** A hinge is a pair of tetrahedra sharing an edge. It is not a cell of the FCC complex (V, E, F, T, O; Euler characteristic 1, step 4b). It counts the shared edge's neighbourhood a second time, so the hinge channel is dropped.
- **K2, whole-face port cap.** The face mass is capped at A, the most triangles a graph of maximum degree three can hold (`card_triangles_le_card`).
- **K1 + K2** together.

**Diagnostic only, never an arm.** For each of the six channels, the fraction `s` of that channel whose
removal would close the reference residual on A ≥ 50 (exact least squares), and the rms after.

## Predictions

- **P1** K1 over-corrects: the mean signed residual at A 151–270 goes below −20 MeV.
- **P2** K2 over-corrects more: the mean signed residual at A 151–270 goes below −200 MeV.
- **P3** Every channel's needed removal fraction is below 25 %. The gap is a small correction, not a whole channel.
- **P4** No arm meets target 5 (light ≤ 10 %, heavy ≤ 0.12 %, all ≤ 0.20 %).

A failed prediction is reported as failed. Nothing is wired.
