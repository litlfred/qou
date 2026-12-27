# Bonds and cells at the neighbour distance: preregistration 3 (2026-12-24)

Bean `qou-o16c`; issue #18350. Diagnostic only. `medium.py` spread the bond over all distances with the radial law of premise B1. That premise was made
for the stiffness of one bond. The binding model itself gives a fixed weight to neighbours at distance `d` and to the triangles and tetrahedra they
form, and no weight at other distances. This is the same calculation with that rule.

## Calculation

Uniform matter with filled levels at `r₀ = 1.172 fm`. A cell of nucleons at mutual distance `d` has the probability `det(δ_ab f(k_a d))` for each choice
of spins and kinds (same spin and same kind exchange), `f(y) = 3 j₁(y)/y`. The model's rules: a pair has `w_like` or `w_pn`; a triangle counts when it
holds both kinds; a tetrahedron counts when it holds two and two. Per nucleon 6 pairs, 8 triangles, 2 tetrahedra, weights as in the volume energy. The
motion at `N = Z`, `3ε_F/5` per nucleon, is shared equally by the 6 pairs, whatever their kinds. Each sum keeps its size at `N = Z`. Then the
coefficient of `x²` with the fillings free, `x` = 0.05. Octahedra are left out, as before.

## Predictions

- **J1** The coefficient is within 1.5 MeV of 17.8 MeV, because `f(k_F d)²` is only 0.019.
- **J2** It stays below production's 23.4 MeV by more than 3 MeV.
- **J3** Triangles and tetrahedra change by less than 0.5 MeV against fixed fillings.

Known beforehand: `f²` = 0.019, 17.8 and 15.9 MeV. If J1 holds, this value replaces 15.9 MeV, because it uses the model's own counting rule and not
premise B1. That is decided here, before the run.
