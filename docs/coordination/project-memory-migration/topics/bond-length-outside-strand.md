---
name: bond-length-outside-strand
description: 2026-12-06 Pauli kinetic partner cannot fix d or eps; Lindemann no-go on rational d; PR 12349
---
- Issue 12339, PR 12349, bean qou-mbfv. Probe computations/probes/bond_length_outside_strand_expansion/, audit docs/audits/2026-12-06-bond-length-outside-strand-expansion.md.
- Fermi kinetic energy + strand-pair exponential: no bound minimum at any candidate unit; continuum E=-a/d^3+b/d^2 has a max only (attraction ~rho beats rho^(2/3)). K1 failed, K6 post hoc.
- d=3/2 as Morse equilibrium needs c=(2/k')e^(3(k'-2)/2), transcendental: d=3/2 only readable as contact+range 1+1/2. eps stays U-1 (PR 12341: eps is a unit).
- Nonexact audit: no mp.findroot, use set_compute_dps. Open: three-body/strand-crossing repulsion, derivation of contact length lambda_pi.
