# Results: lattice Pauli filling and a |D|-linear term (bean qou-w1dk, route 2)

Preregistration: `PREREGISTRATION_w1dk_fcc_pauli_linear_d.md` (80c8d2a244, with amendment A1 committed before any output was read). Probe: `w1dk_fcc_pauli_linear_d_probe.py`; output: `w1dk-fcc-pauli-linear-d.result.json`. Exact rational arithmetic; `selected = "none"`.

**Verdict (preregistered rule): absent.** 0 of 6 windows of A satisfy c > 0 with c/std > 3.

| window of A | slope | intercept | c = slope/intercept |
|---|---|---|---|
| 40–59 | +0.025 | 0.0125 | +2 (sub-window std 3.9, not significant) |
| 60–79 | −0.025 | 0.0125 | −2 |
| 80–99 | +0.025 | 0.0125 | +2 (not significant) |
| 100–119 | 0 | 0 | undefined |
| 120–139 | −0.025 | 0.0125 | −2 |
| 140–159 | +0.025 | 0.0125 | +2 (not significant) |

**Reading.** With the production lattice degeneracies (2, 8, 20, 40, 70 per species) and equal level spacing, the kinetic symmetry energy has no sustained |D|-linear term. The apparent ±2 and undefined values follow the fill phase of the window relative to the shell closures: the sign flips and the amplitude is a shell oscillation, which is the Brack et al. expectation. The windows do not average to a D(D+4) shape (c = 4) at all, and the D(D+2) shape (c = 2) appears only in the three windows where it is not statistically distinguishable from zero.

**Limits (scope a).** Only the degeneracies come from the lattice. The level spacing is equal by construction, so this does not test a lattice-specific level ordering with unequal gaps. Window-aligned magic numbers make the windows fill-phase dependent, so the table shows the shell oscillation rather than a smooth coefficient. A smooth-limit comparison would need a window average over complete shell periods (not preregistered; not run).

**Consequence for qou-w1dk.** Route 2 as preregistered gives a negative: Pauli filling on these degeneracies does not supply the D(D+4) half. Route 1 (odd-L channels beyond s-wave contact) stays open. Nothing is wired; production unchanged.
