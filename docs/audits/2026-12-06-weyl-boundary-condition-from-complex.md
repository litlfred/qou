# Boundary condition of the nuclear single-particle levels, read from the cell complex, and the Weyl level-law class

Scope (a): audit, probe and a Lean class with no instance. Nothing is wired, nothing is Derived, no paper text changed. No nuclear data enters: the check uses only the eigenvalues of the finite FCC cell complex. Follow-up of PR 12314 (heavy-drift thread), which found the light-nuclei error is the equal-spacing linearisation and that a Neumann surface term scored best, with the sign declared and not derived. Preregistration: `computations/probes/weyl_boundary/PREREGISTRATION.md` (committed before the run). The data preference reported by PR 12314 was known to me when I wrote it; the derivation below does not use it.

## 1. Derivation of the boundary condition from the complex
The operator is the Laplacian of the cochain complex of the finite cell complex: its quadratic form is the sum over **interior** faces of w (f_u - f_v)^2 (PR 12303 P8: all face weights equal and equal to the DEC weights). An outer face has no neighbouring cell, so it has no term; f is unconstrained at the boundary. That is the natural (Neumann, zero-flux) condition of the absolute complex. A Dirichlet condition needs a ghost value 0 across every outer face, i.e. the relative complex (C, boundary C), an enlargement of the data; it adds w f_u^2 per outer face, which is the "12 - degree" diagonal of GD. So the complex alone gives GN. The sign +1 of the Weyl surface term is therefore the complex's own, not a selected one. Literature: Weyl's law with Neumann boundary has N(k) = V k^3/(6 pi^2) + S k^2/(16 pi) per orbital species (Weyl 1911; Baltes-Hilf, Spectra of Finite Systems, 1976, MEMORY, not read this session).

## 2. Graph-intrinsic check (probe `boundary_probe.py`, witness `boundary.witness.json`)
FCC shell clusters, GN and GD eigenvalues by arb at 40 digits, lowest max(6, A/10) levels, mean relative error of k_j = sqrt(lambda_j / 4) against the three Weyl arms (V = A b^3/sqrt2, S = (12A - 2 n_e) b^2 sqrt2/4):

| A | GN vs W0 / W2(+) / W1(-) | GD vs W0 / W2(+) / W1(-) |
|---|---|---|
| 20 | 0.579 / **0.386** / 0.759 | **0.135** / 0.497 / 0.487 |
| 40 | 0.544 / **0.336** / 0.739 | **0.123** / 0.645 / 0.432 |
| 60 | 0.512 / **0.289** / 0.721 | **0.130** / 0.723 / 0.408 |
| 100 | 0.456 / **0.233** / 0.673 | **0.128** / 0.636 / 0.376 |
| 140 | 0.421 / **0.211** / 0.634 | **0.111** / 0.568 / 0.341 |

P1 (GN closest to the + arm at every A) **held**. P2 (GD closest to the - arm) **failed**: GD is closest to the volume-only arm. P3 (best arm below 0.15) failed for GN (0.21 at A = 140, falling with A) and passed for GD only through W0.
Exploratory, not preregistered (`fit_sg.py`, `fit_sg.json`; a recorded diagnostic of the finite complex's own levels, a grid scan of one coefficient against graph eigenvalues with no nuclear data. It is not a fitted parameter: nothing reads it, no arm, row, class or score uses it, and the Lean class leaves sigma free): the best-fit surface coefficient sigma on the same levels is GN 2.6, 1.7, 1.8 and GD -0.1, -0.3, -0.2 at A = 20, 60, 140 (errors 5 to 8 %). So the sign of GN's surface correction is the complex's own and positive, but its size at A <= 140 is about 1.8 times the leading Weyl coefficient; and GD (the form with 12 diagonal) is NOT the hard-wall Dirichlet of the Weyl law: its surface correction is about -0.2 of it.

## 3. What this changes for PR 12314
* The Neumann sign of arm W2 is derived from the complex (section 1), so W2 is no longer a selection against the target as to sign.
* The magnitude is not derived: W2 uses the leading coefficient (sigma = 1) while the complex's own levels want about 1.8 at these sizes. Whether that excess is a finite-size correction (curvature and edge terms, convergence is visible in the error falling with A) or a lattice effect is untested. A W2 with the complex's coefficient would be a different arm, and not scored here.
* W1 (hard wall) is not what the complex's GD is, so the W1 versus W2 pair of PR 12314 was a pair of continuum arms, not of operators the model has.
Scope (a): this excludes "the surface sign is a free choice" and excludes GD as a Dirichlet realisation; it does not show the leading Weyl surface coefficient is right for the nuclear score.

## 4. Lean class (no instance)
`folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/WeylLevelLaw.lean`: class `QOU.Nuclear.WeylLaw.WeylLevelLaw` (volume, area, boundary sign sigma, kinetic scale kappa, wave numbers, the Weyl counting equation `vol k^3/(6 pi^2) + sigma area k^2/(16 pi) = j + 1/2`, levels = kappa k^2). Hypotheses only, no measured value, no instance. Proved from it: `kmode_cubed_of_sigma_zero` (the volume law, the module's one archimedean step). Monotonicity theorems were written and removed to keep the per-theorem strangler debt of the module at zero. `lean -DautoImplicit=false -s 65536` exit 0, `#print axioms` on the theorem: propext, Classical.choice, Quot.sound only, no sorryAx. Base ring is the reals because the statement uses pi and the order. This is the compiled class a Conditional row for arm W2 would need; the class leaves sigma free, so it does not by itself fix the Neumann sign: that is the content of section 1, to be carried by the row note when and if wired. Not wired, no scorecard row, no content block, no jsonld added.

## 5. Not done
A scored arm with the complex's own surface coefficient; curvature terms; A > 140; the identification "outer faces carry no term" as a Lean statement about the finite cochain complex.
