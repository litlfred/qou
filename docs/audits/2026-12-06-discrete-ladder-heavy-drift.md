# Why the discrete contact-graph ladder loses weighted accuracy for heavy nuclei (issue #12303, follow-up of PR 12298)

Scope (a): audit and probe only. Nothing is wired, nothing is Derived, no paper text changed, no Lean class added. AME2020 enters only as the comparison boundary. Numbers: `computations/probes/discrete_ladder_heavy_drift/` (preregistration committed before any score was computed; witness `heavy-drift.witness.json`), the 2542 rows of `binding_error_budget/rows_cache.json`, mpmath and arb only, `set_compute_dps(30)`. LE arm reproduced PR 12275 first (3.432 / 1.975 / light 27.32).

## 1. Answer in four lines
1. **The drift is mostly the model's own lattice, not the coordination degree.** An infinite periodic FCC band (no boundary, so no degree term) gives the asymmetry coefficient **4.79 MeV against the continuum 11.67 MeV (ratio 0.410)**, converged to 0.1 % between two grids. At the model's own filling the FCC band is far from parabolic: mu(1/4) = 10.33 against 15.19, and the ratio is 0.9 already at filling 0.014.
2. **The mismatch cannot be removed by taking A large.** One nucleon per site and four species put every species at filling 1/4 at every A, so k_F b is fixed near 2.75 (zone corner L at 3.85/b). Any nearest-neighbour discretisation of the kinetic operator on these sites carries this ratio.
3. **Decomposition of the heavy weighted error (A >= 60): LE 1.781 -> bulk lattice 2.204 -> finite graph GD 2.509.** About 58 % of the 0.73-point drift is the bulk band, about 42 % is finite-graph/boundary lowering (the finite graph's coefficient is 0.78 of its own bulk even at A ~ 200). GD and GN differ by only 0.07 points, so the diagonal (12 versus degree) is not what matters; the finite surface is.
4. **The light-nucleus failure of LE is not finite-size stiffness of the Weyl law. It is the equal-spacing linearisation of the level law.** A parameter-free volume-only Weyl ladder (levels from the Fermi-gas counting law, curved) leaves the heavy error where it is (1.778 against 1.781) and already cuts light 27.32 -> 11.56 %. Adding a Neumann surface term from the same complex gives mean 2.16 %, weighted 1.62 %, light 7.3 %. Both pass the "dominates LE" bar, but see section 5: neither is wireable yet.

## 2. Preregistered predictions, scored (they were mine; most failed)
| id | prediction | result |
|---|---|---|
| P1 | a_bulk(lattice) in [3.2, 4.4], ratio in [0.27, 0.38] | **FAIL**: 4.788 MeV, ratio 0.410 |
| P2 | ratio -> 1 as f -> 0 (rho(0.002) in [0.97, 1]), monotone | monotone yes; rho(0.002) = 0.969, **FAIL by 0.001**; rho = 0.915 / 0.866 / 0.764 / 0.645 / 0.554 / 0.479 / 0.414 / 0.354 at f = 0.01 / 0.02 / 0.05 / 0.1 / 0.15 / 0.2 / 0.25 / 0.3 |
| P3 | grid convergence < 1 % | PASS: 4.7934 (Mg 150) vs 4.7881 (Mg 300), 0.11 % (method changed, section 6) |
| P4 | A >= 60 per-nucleus GD/LE medians within 15 % of the bulk ratio, IQR/median < 0.25 | **FAIL**: medians 0.280 / 0.335 / 0.324 against 0.410; IQR/median 0.43 / 0.37 / 0.34 |
| P5 | GD / bulk-lattice shift within [0.9, 1.1] at A >= 150, outside at A <= 20 | **FAIL** at A >= 150 (0.785); A <= 20 outside (0.777) |
| P5b | light gain of GD is mostly the small coefficient | not conditioned (P5 failed); measured: bulk lattice alone light 17.06 %, GD 10.39 %, LE 27.32 %: about 60 % of the gain is the small coefficient, about 40 % finite size |
| P6 | needed scale lambda rises monotonically 0.6 -> 1 | **FAIL** (section 4) |
| P7 | infinite-lattice a_bulk within 15 % of GD A >= 151 median | **FAIL**: 4.788 against 3.787, 21 % |
| P8 | DEC Laplacian equals GN / GD exactly | PASS: 12 F (b/2)/3 - V_c = 0 and (F/b)/V_c * 2 b^2 - 1 = 0 at 30 digits |
| P9 | volume-only Weyl shifts equal LE within 3 % for A >= 60 | PASS on medians (0.986, 0.995, 0.9996); but not at A <= 59 (0.90 - 0.96), which is where the errors diverge |
| P10 | Dirichlet light worse than LE, Neumann light better but above 20 %, heavy within 0.15 | **FAIL** on all three: Dirichlet light 16.35 (better than 27.32), Neumann light 7.34 (below 20) |
| P11 | ratio hybrid keeps heavy within 0.15, light stays above 20 % | **FAIL**: light 10.68 %, weighted 1.675 % |

## 3. Scores (mean / weighted |error| %, shifts subtracted from base E)
| arm | all | light A <= 20 | medium | heavy A >= 60 | median signed, all | bar |
|---|---|---|---|---|---|---|
| E (no ladder) | 3.917 / 3.903 | 14.31 | 4.59 | 3.349 / 3.875 | +2.77 | |
| LE (PR 12275) | 3.432 / 1.975 | 27.32 | 5.95 | 1.977 / 1.781 | -1.46 | reference |
| GD, GN (PR 12298) | 2.735 / 2.584, 2.770 / 2.655 | 10.39, 10.01 | 4.18, 4.21 | 2.171 / 2.509, 2.225 / 2.581 | +1.49, +1.45 | replaces: no |
| BL: infinite-lattice bulk ladder, no graph | 2.781 / 2.296 | 17.06 | 4.15 | 1.933 / 2.204 | +1.00 | replaces: yes (weighted 2.296 <= 2.30, barely); dominates: no |
| W0: volume-only Weyl levels | 2.805 / 1.956 | 11.56 | 5.70 | 1.970 / 1.778 | -1.42 | dominates: yes (weighted by 0.02) |
| W1: Weyl with Dirichlet surface term | 3.581 / 2.483 | 16.35 | 6.84 | 2.511 / 2.278 | -2.26 | no |
| W2: Weyl with Neumann surface term | **2.164 / 1.623** | **7.34** | 4.52 | 1.571 / 1.482 | -0.43 | replaces: yes, dominates: yes |
| H1: LE shift x (GD / bulk lattice) | 2.360 / 1.675 | 10.68 | 4.92 | 1.595 / 1.513 | -0.51 | replaces: yes, dominates: yes (a diagnostic, not a derivation) |

Bars declared before running: "replaces" = light < 20 % and weighted <= 2.30 % and mean <= 4.00 %; "dominates" = mean < 3.43 %, weighted <= 1.98 % and light < 27.3 % together.

## 4. What the data ask for: not a monotone ladder size
Per-band scale lambda applied to the LE shift that minimises weighted error (a diagnostic of what the other terms request; never an input): A <= 20: 0.58; 21-40: 0.52; 41-60: 0.00; 61-100: 0.23; 101-150: 0.52; 151-270: 0.89 (weighted error in that band at lambda = 1 against at the best lambda: 11.18 / 6.77, 5.18 / 3.32, 6.16 / 3.67, 2.96 / 1.06, 2.06 / 0.71, 1.448 / 1.386). Only the 151-270 band, which carries most of the weight, is nearly indifferent to the scale. So the accuracy of LE at the heaviest nuclei is partly the base's own over-binding (E has +3.2 % median heavy bias) being cancelled by an 11.7 MeV ladder; it is not evidence that 11.7 MeV is the right coefficient, and the lower bands would take a much smaller one.

## 5. What this does and does not say about the user's reading
* **"The graph Laplacian measures degree, not a metric operator"**: not supported as the cause. In the bulk D = 12 is constant. The DEC / cotangent Laplacian on the Voronoi complex (rhombic dodecahedra, V_c = b^3/sqrt2, face F = b^2 sqrt2/4) has all edge weights equal, so it is **exactly** GN (free outer faces) or GD (zero outer faces); the metric version is not a different arm on FCC. What drifts is the band at filling 1/4 plus a finite-surface effect.
* **"The raw graph Laplacian does not converge to the Weyl density of states"** is right in a sharper form: it does converge, but only as k b -> 0, and the model's own filling keeps k b fixed.
* **Selection warning.** W2 was one of two declared signs; I did not derive the boundary condition and the data prefer Neumann (W1 Dirichlet is worse than LE on weighted error). Picking W2 because it scores best is selection against the target. W0 has no choice in it and is the clean statement; its pass over LE is small (weighted 1.956 against 1.975) and its large gain is at light A.
* W0 is a different hypothesis from `conj:pauli-ladder-fermi-spacing` (equal spacing d = 8 eps_F / 3A): the Fermi gas's own counting law gives curved levels. A Conditional row would need its own compiled Lean class for that level law; none exists, so nothing is wired.
* For the bridge thread: no contact-graph edge is a cut edge at A = 8..28, so any intra-alpha versus inter-alpha distinction has to live at the 3-cell level. Nothing here tests that.

## 6. Deviations and limits, stated
* The preregistration said the infinite lattice would be sampled on periodic k-grids (M = 48 and 96). A first run did that and **did not converge** (3.82 against 4.96 MeV between the two grids; the second difference of a point-counted staircase is noise), so those numbers were discarded and the method replaced by an exact z-integral (arccos) with a midpoint rule in (x, y), converged to 0.1 %. P3 was scored on the replacement. The finite-graph arb eigenvalues beyond A = 140 use the approximate algorithm, as in PR 12298 (checked there at A = 130 to 5e-31).
* The surface terms use the leading Weyl surface coefficient only; curvature terms are ignored. Level j sits at counting value j + 1/2 (declared before running).
* Single base E (PR 12236 population); the shell term is the cached production one.
* `scripts/nonexact-compute-audit.py --check` on the tree merged with main: python 0 new, 0 grown; rust and lean green; no entry names the new probe. No float64 literal; files added by explicit path.

## 7. Next steps (suggested, not started)
1. Derive the level law, not the surface sign: a Lean class for "levels of the Fermi gas at the FCC density follow the Weyl counting law" (W0), then decide W0 versus equal spacing. Smallest honest step.
2. Decide the boundary condition from the model (what the nucleus surface is in the complex); until then W1 and W2 stay a pair.
3. The lattice-versus-continuum factor 0.41 is a property of the model's own geometry; whichever kinetic operator is chosen, the corpus should say which band it means (this PR only measures).
