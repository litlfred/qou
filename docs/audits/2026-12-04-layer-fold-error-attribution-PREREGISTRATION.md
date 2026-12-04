# Why layer folding raised the binding error (29.73 % → 31.57 %): PREREGISTRATION

Date: 2026-12-04, written before the attribution was computed. Owner asked: *"Now do
error analysis of why error for worse. Should point to something to fix."*
Diagnostic; AME2020 is a comparison only.

Split, nucleus by nucleus (radial vs layers): by A band, by N−Z, by layer fill fraction
f = (A − L_k)/(L_{k+1} − L_k) between layer closures L = 4, 16, 40, 80, 140, 224, 336,
and by term (E bonds, F faces, T tetrahedra, H hinges, Coulomb).

Predictions:
- R1. Coulomb contributes zero (the corpus Coulomb depends only on Z and A).
- R2. The loss is near zero at full layers (f = 0) and largest for mid-layer nuclei
  (0.2 < f < 0.8).
- R3. Most of the loss is in E (fewer nearest-neighbour contacts) rather than F, T, H.
- R4. No strong N−Z dependence (|N−Z| tercile means within a factor 2).

Candidate fixes, no fitted parameters (exploratory, numbers reported whatever they are):
- F1. Keep the layer as the primary key (so closures stay 4, 16, 40, 80, ...), but order
  sites inside a layer by distance from the hole first and contacts second (compact
  partial layers). Expected: most of the loss recovered.
- F2. Inside a layer, order by Cook's cylinder index |2x−1| + |2y−1| descending (largest
  j first, the FCC-model reading of the spin-orbit order). Exploratory; no prediction.
