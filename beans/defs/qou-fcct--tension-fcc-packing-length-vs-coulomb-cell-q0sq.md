---
# qou-fcct
title: 'Tension: FCC packing length vs Coulomb cell q0^2 (one radius law)'
status: todo
type: task
priority: high
tags:
    - stability
    - nuclear-radius
created_at: 2026-12-04T16:50:00Z
updated_at: 2026-12-04T16:50:00Z
parent: qou-usft
---

Carl, 2026-12-04 16:44Z: "FCC vs column cell. tension.. need to track/resolve".

The corpus now uses two different lengths on lambda-bar_pi:
- Coulomb cell c = q0^2 = 1.232 (owner tap Dec 4, conj:coulomb-cell-fibre-steps, production Coulomb #11344);
- FCC packing r0 = (3/(4 pi sqrt2))^(1/3) * 3/2 = 0.829 (production binding lattice; Pauli-ladder Fermi density by owner tap Dec 4, 16:43Z, thread "Test the nuclear binding conjectures", PR #11366).

The coefficient each observable needs runs from q0^2 (A <= 7) to ~0.83 (heavy, alpha touching), PR #11341. One-formulation rule: resolve to one radius law c(A) with c(3) = q0^2 and c(inf) = c_fcc, derived, not fitted. Candidate leads: FCC core + one q0^2 skin (#11341, fails alpha); Kron/boundary capacity on the q-weighted contact graph (owner review 16:42Z; note its A^(-1/3) interpolation gives 1.108 at A = 3, not q0^2). Also related: conj:linear-spectral-measure vs two meridian steps (audit docs/audits/2026-12-04-nuclear-binding-conjecture-tests.md §3).

Rules: no fitting, preregister, no empirical values in proofs.
