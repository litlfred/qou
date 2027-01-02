# Preregistration: edge and corner energy of the Wulff shape of arm_4's cell count

**Date:** 2026-12-26, written and committed before any run. **Bean:** qou-k0za. **Scope:** exploration. Nothing is wired.

## Question
On the fully derived bulk stack (`computations/probes/bulk_coefficients_derived`, RESULTS §18), the heavy-nucleus residual
is a volume-plus-surface pair. a_surf^W = 18.360 MeV is about 4.8 % below what the data ask for, about 19.24 (not used).
a_surf^W counts only the facet energies of the Wulff shape (wulff.py). The energy of the shape's edges and corners is
missing; it scales as A^(1/3) and A^0. RESULTS §6 estimates it at about 7 % of the shell-fit surface.

This probe derives it from the cell count itself, with no new weight and no AME input.

## Method
- **Clusters.** FCC sites inside the Wulff polyhedron scaled by λ: |x_i| ≤ λσ(100); |±x±y±z|/√3 ≤ λσ(111);
  |x±y|/√2 ≤ λσ(110). The σ values are wulff.json's production values, in units u = d/√2.
- **Centres.** Two: a lattice site, and an octahedral hole (1, 0, 0). λ is stepped so that N runs from about 150 to
  about 2,500.
- **Energy.** E(N) is the total ordered-isospin cell energy from derive.py's `cells()`, with production weights. It is
  exact mpmath, with no Coulomb and no shell term.
- **Residual.** R(N) = E(N) − a_vol∞·N + a_surf^W·N^(2/3), with a_vol∞ and a_surf^W fixed at their derived values.
- **Fits.** Least squares on R(N), over the model's own numbers only, with no data:
  - **F1.** R = a_c·N^(1/3) + c₀.
  - **F2 (check).** E − a_vol∞·N = −a_s·N^(2/3) + a_c·N^(1/3) + c₀, with a_s free.
  Fitting the model's own asymptotic expansion is numerics, not a fit to measurements.

## Predictions
- **P1.** The edge and corner energy is a cost: a_c < 0 in F1 (R becomes more negative as N grows).
- **P2.** |a_c| lies in [3, 12] MeV.
- **P3.** F2's free a_s lies within 1.0 of 18.360, which checks the facet derivation.
- **P4.** At A = 208 the edge-and-corner cost |a_c|·A^(1/3) is between 15 and 70 MeV. The surface demand of RESULTS §18
  is 0.879·A^(2/3), which is 31 MeV at A = 208.

## Reading rule
- **If P1 and P2 hold:** the next step is a preregistered score arm. It adds a_c·A^(1/3) to the derived stack
  (WXLT-Z2), to test whether the vol + surf demand of §18 shrinks.
- **If they fail:** the edge-and-corner energy is not the missing surface piece, and the result is recorded as
  scope (a).

No weight is changed and nothing is chosen.
