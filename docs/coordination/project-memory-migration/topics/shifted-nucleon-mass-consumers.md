---
name: shifted-nucleon-mass-consumers
description: 2026-12-06 vertex-shifted m_n columns; PR 12556, issue 12555; stale pauli witness
---
- Thread "Recompute binding and Q with shifted nucleon mass"; PR 12556, issue 12555; audit docs/audits/2026-12-06-shifted-nucleon-mass-consumers.md; code computations/probes/shifted_nucleon_mass/.
- Shift: Q' = Q(1+o)^-2 = 0.778137577 MeV, dm_n = -0.170206602 MeV. All consumers read canonical_mass.proton_neutron_mass_mev. Mass-table m columns shift by N*dm analytically (full rerun takes over 50 min); B columns do not move.
- Results: mass err m_symbolic 0.0622 to 0.0522 %, binding 6.107 % unchanged, composite beta- 1009 transitions ruled median 81.99 to 84.64 %.
- Probe fix: composite_beta_writhe_coulomb_accuracy_probe needed the q0sq Coulomb cell and median pin 81.985.
- pauli-ladder-conditional.witness.json is stale (inputs predate 2026-12-05 mass table; records 35.0 % vs live 11.2 %); ACCURACY.md row 290 too. Not regenerated, owner call.
- Remaining precision-gate reds belong to the neutron thread probes and the electron_scale_term probe.
- HANDOFF SECTION (draft, for bean qou-cohd when its per-sibling section exists; thread cmsg_011bkBLBMGfXd4kzKFRJBWKu33d5MPvxwPx2hgTFB1LJNv): 2026-12-06 pushed PR 12556 twice (shifted-mass columns; then pauli-ladder-conditional witness + scorecard regenerated, 12:58 ET "refresh compute"). Composite beta- Q conditional median worsens 46.4 to 69.2 %. Waiting on owner OK to merge; PR assigned to litlfred (cannot self-request review). Next: none beyond merge; neutron and beta-decay threads informed. Beans mount absent in this container, so section not yet written into the bean.
