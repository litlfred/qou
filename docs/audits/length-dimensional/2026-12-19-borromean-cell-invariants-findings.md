# Findings: Borromean cell invariants and the pure number in r_p (scope a)

Probe `computations/probes/length_borromean_cell_invariants_probe.py` (needs snappy); output `2026-12-19-borromean-cell-invariants-output.json`; preregistration `2026-12-19-borromean-cell-invariants-prereg.md`.
1 of 98 formulas within 1% of 0.8409 fm: (hbar c/M_p) x (cusp modulus)^2 = 4 hbar/(M_p c) = 0.841235 fm (+0.04%). Null mean hits per target 0.23, so a chance hit in a family this size occurs in about 21% of targets.
That value is the long-known r_p = 4 lambda_p coincidence; the preregistration said so before running. The cusp modulus 2 is the Borromean complement's cusp shape (2i at each cusp, SnapPy), a fact of the cell, but nothing here says why r_p is unit times modulus squared.
Not adopted. A mechanism would need: the nucleon charge radius is the length at which the cusp's meridian-longitude modulus (2) enters squared, and a held-out nucleus (the neutron's cell, deuteron, He-4) would then have to give its own radius from its own cell shape.
Open question for the owner: the pure number 4 = r_p / (hbar/(M_p c)). Does the corpus have any reason for modulus squared, or should the next step be the neutron and deuteron cells (preregistered, held out)?
Scope (a). Nothing wired; no Lean.

## Addendum: held-out nuclei (rule fixed before any radius was looked at)
Rule: r = (hbar c/M) x (cusp modulus of the nucleus cell)^2, M the nucleon mass, applicable only where the cell is hyperbolic with a cusp modulus.
- Neutron: the corpus neutron has the same Borromean link complement (flavour changes the letters, not the complement), so the rule gives the same r^2 = +0.7075 fm^2 (r = 0.8412). Measured mean-square charge radius of the neutron is -0.1155 fm^2 (negative; PDG). The rule fails the sign. A radius of the neutron cannot be a rms length of the cell alone.
- Deuteron: SnapPy reports the Hopf-link complement (L2a1) as degenerate and the trefoil (3_1) as flat, i.e. not hyperbolic (owner ruling A, 2026-08-29: Vol = 0). There is no cusp modulus 2, so the rule is undefined; the deuteron radius (2.1278 fm) cannot be tested.
- He-4: no cell in the corpus was identified as the He-4 link complement in this search, so the rule is undefined. Not tested.
Result: the held-out test is not runnable for two of three nuclei and fails for the third. This weakens the modulus-squared reading (it would predict a positive r^2 for the neutron).
