# Massive graph Laplacian as the nucleon charge cloud: the cell radius it fixes

**Date:** 2026-12-03 · **Pre-registration:** [`preregistration.md`](../../computations/probes/massive_laplacian_coulomb_cell/preregistration.md) (committed first, 3051d88ad)
**Probe:** [`massive_laplacian_coulomb_cell_probe.py`](../../computations/probes/massive_laplacian_coulomb_cell/massive_laplacian_coulomb_cell_probe.py), mpmath 50 dps, proton pin, **10/10 predictions held**.
**Literature context:** project file `pion-em-reeb-lit/report.md`.

## Exact fact

The pion letter σ² has eigenvalues q^{±2}: tr σ² = 2 + h², det σ² = 1 (h = q − q⁻¹). So σ² is the 1-D massive
lattice Laplacian with m² = h², decaying by 2 ln q per step (checked with exact rationals at q = 11/10, 3/2).

## Hypothesis Y (Conditional reading) and result

Y: a nucleon's charge cloud is the Green function of L + m² on the FCC nucleus lattice, and its decay length is
the pion range λ̄_π/s. Then c = ρ_FCC·κ/s with ρ_FCC = (3/(4π√2))^{1/3} = 0.552669 and κ the slowest decay rate
per nn bond. No measured value enters; λ̄_π cancels.

| arm | κ (100, 110, 111) | c (s = 1) | c (s = 2) | q₀²/c (s = 1) |
|---|---|---|---|---|
| A: m² = h² | 0.147761, 0.147744, 0.147738 | 0.08165 | 0.04083 | 15.1 |
| B: m² = 6h² | 0.361121, 0.360877, 0.360797 | 0.19940 | 0.09970 | 6.18 |

Ruled cell (owner, 2026-12-03, unsigned holonomy, Conditional): c = q₀² = 1.232052.
Reaching it would need κ = 2.229 per bond, i.e. m² = 13.0 = 297.6 h².

## Reading

- **Scope (a) negative.** Hypothesis Y fixes c with no data, but 6 to 30 times below the ruled value. The pion
  letter's decay is far too slow to be the charge cloud on the nucleus lattice: its range is about 7 bonds (arm A)
  or 3 bonds (arm B), not under one.
- The ingredient is not excluded (a scope-(b) claim would need an invariant); only this assembly, with these two
  lattice masses, is ruled out as the source of c.
- **What does fit, exactly, as a reading only:** the ruled cell factor c = q₀² equals the eigenvalue q² of σ² on
  its symmetric channel, which is also the unsigned holonomy of one γγ vertex (`absHolonomy_vertex`). So the pion
  letter relates to the cell as a length factor (one letter = one cell), not as a decay range. No Lean class yet.
- Probe 2 (a discrete Dirac operator whose square is L + h²) is not run: with this negative it has no target.

No measured value is in any proof. Nothing is wired.
