# q-Bessel dispersion, q^k resonance and cable-strand average: findings (issue 13867, PR 13868)

Scope (a), Conditional at most, nothing wired, in-sample only. Preregistration committed first: `2026-12-12-qbessel-dispersion-preregistration.md` (d2b29d2a36). Probe `computations/probes/diatomic_qbessel_dispersion_probe.py`; output `2026-12-12-qbessel-dispersion-output.json` (the first run timed out and was rewritten with cumulative products, same arms).

## T1 lattice dispersion of the q^k tower
Second difference on q^{ik...} modes: omega^2 = 4 sin^2(theta/2). The Reeb mode omega^2 = P = 0.0108969 (q = 1.10997858275) gives theta = 0.1044355 and a half-wavelength of N = pi/theta = 30.082 steps. pi/ln q = 30.109, deviation 0.091 percent. PQ1 held. The pure number is about 30 steps, set by ln q; it is not 1/r = 0.5763, r = 1.7352, or any O(1) factor. Exact: sinh(ln q / 2) = sqrt(P)/2, so theta = 2 asin(sinh(ln q/2)) (ring-level identity, no measured value).

## T2 Hahn-Exton q-Bessel zeros (p = 1/q)
nu = 0, 1/2, 1: first five zeros lie in 0.61 to 1.22, spacings 0.150, 0.148, 0.146, 0.143 (nu = 1/2), shrinking slowly; successive ratios 1.25, 1.19, 1.16, 1.14 (nu = 1/2), drifting down toward the lattice ratio q = 1.11. No ratio is near 1 + 1/r = 1.576 (PQ2 held in its weak form: no match; the asymptotic geometric ratio q is only suggested by the trend, not established at five zeros). Zeros fix a length only after a choice of the argument scale, as the corpus note says (dilation symmetry fixes no length).

## T3 scaling factor
Pure numbers that fall out: N = pi/theta = 30.08, ln q = 0.10459, ratios tending to q. None is the period factor f(p) = 1 + (p-1)/r, and none carries a unit: a node spacing is in lattice steps, so converting steps to a length needs the one calibrated length per sector (U-1/CAL), as PR 13841 and the length thread (PR 13879) found. PQ3 held. Negative for the period factor; it narrows the unit question to the step-to-length calibration.

## Cable-strand average on the Tait network (owner 17:36Z)
A k-cable on an edge is k parallel strands, so the cable-symmetrised edge weight is the strand average times a multiplicity. A uniform cable multiplies every conductance by one constant, so G*A max/min is exactly unchanged (6.2 to 6.6, see the filtration findings). A cable only on interface letters is an interface rescaling by a constant in (0.011, 1): F1 (0.395) and E1 (P) bracket that range and gave 6.2 to 6.4. No new run is needed; a cable-weighted bond average changes the level, not the A-shape, because bonds enter as independent factors. Diatomic level-average of the shell rule was already negative (cable-average findings). Negative.
