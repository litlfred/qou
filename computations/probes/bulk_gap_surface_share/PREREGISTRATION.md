# Preregistration: where the surface softness of the derived bulk stack comes from (bean qou-k0za)

Thread "Close the binding-energy accuracy gap", 2026-12-26. Owner card 12:18Z: "Bulk gap with site-sum Coulomb".
Written and pushed before any run. Diagnostic only: nothing here is a candidate for production, nothing is wired,
nothing is fitted, and no measured value enters a model number or a proof. AME2020 is the comparison boundary.

## Base
Arm F1 of `computations/probes/bulk_terms_site_geometry/` (site-sum Coulomb + Slater exchange, octahedral weight at
j = 1, split-Fermi kinetic surface factor). It is the best fully derived stack on record: binding 2.11 %, Q_α 46.5 %,
Q_β 17.9 %. Its bulk residual (2,150 nuclides, A ≥ 57) is dB = −0.295·A + 2.28·A^(2/3) + 0.98·(N−Z)²/A, rms 1.98 MeV
(dB = B_model − B_AME). So the model's surface is too soft by about 2.3 MeV·A^(2/3).

The harness runs F1 at 30 digits instead of 110. That reproduces F1 to 2.12 % / 46.1 % / 17.9 % (checked before this
file was written; the only run made so far).

## The mechanism under test
The TFCG edge share is z_D·q₀^(−k/2), where k = edge_nt + edge_no is the number of tetrahedra plus octahedra holding
the edge. A bulk FCC edge has k = 4 (two of each). A surface edge sits in fewer cells, so its share is larger by
q₀^(1/2) per missing cell. The model therefore binds a surface edge more strongly than a bulk one, which softens the
surface.

## Arm U4 (attribution only)
Every edge takes the bulk share z_D·q₀^(−2), whatever its k. The deg ≤ 3 exception, and everything else, is held. This
is not a proposal: choosing k = 4 everywhere is not derived. It measures how much of the surface softness the
k-dependence carries.

## Predictions
- **P1.** a_surf_tfcg rises by between 1 and 4 MeV (from 16.98).
- **P2.** a_vol_tfcg moves by less than 0.3 MeV, because bulk-shell edges are already at k = 4.
- **P3.** The A^(2/3) coefficient of the bulk residual (same three-term fit) falls from 2.28 to below 1.0 in absolute
  value.
- **P4.** Light nuclei (A ≤ 16) lose binding. If the light code shares the same rule, their median |error| rises above
  the F1 value.
- **Pass reading.** If P1 and P3 hold, the surface gap is carried by the share's cell-count dependence. The open
  question then becomes how a surface edge's share should depend on its cells, which is a derivation question and is
  not answered here.
- **Fail reading.** If P3 fails, the surface softness sits elsewhere (cell caps, octahedral weight, Coulomb surface).
