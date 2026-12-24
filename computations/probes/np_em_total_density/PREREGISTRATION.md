# Pre-registration: n − p EM term with the strands' own cloud energy (total-density bookkeeping)

Date 2026-12-03, written and committed before the probe. Builds on PR #10962
(`computations/probes/np_em_shared_cell/`, Lean `QOU/Nuclear/NucleonEMSharedCell.lean`).

## Question

#10962 kept only the pair terms `Σ_{a≠b} Q_a Q_b` of the nucleon's three strands, and listed the
strand self-energy as missing because it "needs a strand size". Under H-cell each strand's charge
is spread over the nucleon cell's 0s density, so the strand's size *is* the cell. The electrostatic
energy of one cloud of charge `Q_a` with density `ρ` is `½ Q_a² I`, where `I = ∫∫ ρρ/|r−r'|` is the
same double integral the pair term uses (`Q_aQ_b I` for two uncorrelated clouds of the same shape).
So no new length enters. The total is `½ I (Σ_a Q_a)²`: the energy of the nucleon's whole charge
density.

## Two bookkeepings (both kept; neither adopted here)

* **(P) pair only** (#10962): each strand's own-cloud energy is booked to the strand. QM-correct
  for point quarks; the u/d self-energy difference then still has to be supplied somewhere, and
  needs a strand length the corpus does not have.
* **(T) total density**: the own-cloud energy is booked to the nucleon (the strand has no smaller
  cell than the nucleon under H-cell). This is the electrostatic energy of the charge density,
  the same object as the Cottingham elastic term. Its own-cloud part is the Hartree
  self-interaction of a single particle, which QM would exclude for a point particle.

Nucleus side (³He − ³H) is pair-only in both: each proton's own-cloud energy is on its own cell
`R_1` and already in `m_p`.

## Predictions (q = 1 charges u = 2/3, d = −1/3; same ordered `Z(Z−1)` convention as #10962)

* P1. Charge factor of n − p: (P) `−2/3`; (T) `(ΣQ)²`: p 1, n 0, so `−1`. Ratio (T)/(P) = 3/2 exactly.
* P2. c-free ratio EM(n−p)/ΔE_C(³He−³H) under (T): `−3^{1/3}/2 = −0.721125`, cube `−3/8`.
* P3. Arms (T): A (c = 1) `−0.6837` MeV, B (c³ = 3/2) `−0.5973` MeV; both inside the literature
  band −0.58 … −1.30 (comparison only).
* P4. c-free value × measured ³H/³He split 0.7638: `−0.5508` MeV, **still just short** of −0.58 (by ~5 %).
* P5. With the existing strong flavour cell `2E₀ ln q₀ = 0.8735` MeV (order zero), total
  n − p = `0.323` MeV (25 % of 1.2933). So (T) does not close the n − p break; the strong cell's
  unit stays the blocker (needs ×2.11 instead of ×1.90 under (P)).

Data (literature QED band, AME split, CODATA Δm) enter only at the comparison rows.
No fitting; the choice between (P) and (T) is not made by which is closer.
