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

## Addendum 1 (2026-12-26, before these runs): the other 60 %

U4 moved the A^(2/3) residual from 2.27 to 1.37. Three more attribution arms on the same F1 base, each a diagnostic and
none a proposal. The harness gains the switches MINCAP and NOOCT; nothing else changes.

- **M.** Every cell cap is the min of its vertex caps instead of their geometric mean (the admissible projection, arm M
  of the earlier probe). On the B2 base it moved a_surf by +4.26 and a_vol by −0.23.
  - **PM1.** a_surf rises by 3 to 5 MeV, and the A^(2/3) residual overshoots to between −3 and −1.
  - **PM2.** The light median (A ≤ 16) rises above 10 %.
- **UM.** U4 and M together.
  - **PUM.** The two shifts of the A^(2/3) residual add to within 0.3 MeV.
- **X.** F1 without the octahedral weight (w_oct back to production's).
  - **PX1.** The A^(2/3) residual rises by 0.5 to 1.5 over F1.
  - **PX2.** a_vol falls by 0.5 to 1.0.

**Reading rule.** Each arm's share of the 2.27 surface gap is its shift of the A^(2/3) coefficient over 2.27. The cap
rule counts as the remaining carrier if M alone spans the gap, as it did on B2. No interpolation between the geometric
mean and the min is computed, because choosing the point that closes the gap would be a fit.

## Addendum 2 (2026-12-26, after Addendum 1's runs, before this one): a pooled-port cell cap

**What Addendum 1 found** (details in RESULTS.md):
- M alone shifts the A^(2/3) residual by −4.41, overshooting the 2.27 gap.
- U4 and M add exactly (−5.30).
- Dropping the octahedral weight raises the residual by +1.04.

So the cell-cap rule spans the gap. The target lies between the geometric mean of the vertex caps and their minimum.

**Candidate (one only; no other mean is tried).** The vertex cap is c_i = P/e_i: P ports, shared among e_i = max(P, deg_i)
neighbours.
- **Pooled reading.** The cell pools its ports, so its cap is the total ports kP divided by the total demand Σe_i:
  c_cell = P/mean(e_i). This is the harmonic mean of the vertex caps.
- **Where it lies.** By AM–GM it sits between the min and the geometric mean, for every cell.
- **Status.** It is chosen as a structural reading, not derived. Because it was picked knowing it lies inside the
  interval, a landing would be a Reading that still needs a derivation, not evidence.

**Arm H.** F1 with c_cell = harmonic mean of the vertex caps (switch HARMCAP).
- **PH1.** The A^(2/3) residual lies between −2.14 and +2.27; predicted inside [−1.0, +1.5].
- **PH2.** The light median (A ≤ 16) lies between F1's 4.77 % and M's 12.25 %.
- **PH3.** Q_α stays above 46 %, because a surface fix alone does not repair the level (the same lesson as U4).
