# Is c(A) the surface term of a fixed-d lattice? Partly: c(3) = 1.013 q0^2 comes out, the ruled constant skin does not (2026-12-05)

Bean `qou-mbfv`; issues 12062 and 12125. Preregistration (pushed first, 6 tests): [`PREREGISTRATION.md`](../../computations/probes/bond_length_missing_structure/PREREGISTRATION.md). Probe `c_eff_probe.py`, witness `c-eff.witness.json` (mpmath, proton pin, no nuclear datum read). Nothing wired. Scope (a).

## Literature first
Droplet-model radii R = r0(A^(1/3) + const) (Myers-Swiatecki), surface offsets of finite packed clusters (Bohr-Mottelson vol. 1), and the corpus laws L1/L2 for c(A) (`PREREGISTRATION-c-of-A.md`, PR 11820 family).

## Idea
PR 12131 found d*(A) rising from 1.32 to 2.07 lambda_pi when the cell is held at c = q0^2. Read the other way: hold d = 3/2 lambda_pi fixed and ask what uniform-ball cell the site sum implies, c_eff(A) = R_eff/(lambda A^(1/3)) with e_site = (6/5) alpha hbar c / R_eff. If this runs from about q0^2 at A = 3 to c_fcc = 0.829 at large A, the missing "A-dependent cell" is not a new structure, only the finite-size term of the lattice, and d and c are one free datum.

## Results (uniform-ball equivalent, d = 3/2 lambda_pi)
| A | 3 | 4 | 7 | 12 | 16 | 24 | 40 | 60 | 200 | 500 | 1000 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| c_eff, point charges (P) | 1.2481 | 1.1921 | 1.0721 | 0.9956 | 0.9604 | 0.9506 | 0.9185 | 0.8918 | 0.8586 | 0.8472 | 0.8398 |
| c_eff, Yukawa a = lambda/2 (Y) | 1.4255 | 1.3464 | 1.1942 | 1.0881 | 1.0413 | 1.0146 | 0.9663 | 0.9305 | | | |

(A >= 200 from a one-off point-charge run, not stored in the witness.) q0^2 = 1.2321, c_fcc = 0.8290.

* **c_eff(3) = (9/5)/3^(1/3) = 1.2481 in arm P, 1.3 % above q0^2.** A closed form: three sites at pair distance 3/2 lambda have mean 1/r = 2/(3 lambda), so R_eff = (6/5)(3/2) lambda = 9/5 lambda. Arm Y: 15.7 % above (not a match). So a point-site triangle at d = 3/2 reproduces the ruled cell c(3) = q0^2 to 1.3 %, with no data. This is the same near coincidence that R2 and PR 11829 found from the strand-pair fold (0.83 %); it is not independent of them (3/2 and q0^2 are both Conditional rulings, 1.3 % apart, no mechanism).
* T1 (linear in A^(1/3), R^2 > 0.999, A = 11..59): **fails**, R^2 0.9984 (P), 0.9986 (Y). The approach to the bulk is slower than a constant offset.
* T2 (c_inf of the fit within 3 % of c_fcc): **fails** (0.755 P, 0.716 Y). The fit over A <= 59 is biased low; the true limit is checked by the A = 200..1000 run, which does tend to 0.829 (0.840 at A = 1000, still 1.3 % above), so the probe is sound and the fit window is too small.
* T3 (constant skin, within 25 % of the L2 skin 0.4031): **fails.** The skin R_eff/lambda - c_fcc A^(1/3) is 0.246 at A = 60, 0.173 at 200, 0.145 at 500, 0.108 at 1000. It shrinks with A; the discrete sum does not produce a constant one-cell skin.

## Reading (scope a)
1. **d and c(A) are one free datum, not two.** At fixed d the lattice supplies the whole A-dependence of the cell: 1.25 at A = 3 falling toward 0.829. The "missing A-law" of the cell is therefore not a missing structure; it is the surface term of the packing. What the corpus does not have is the scale (3/2, or equivalently the cell c(3)) that anchors it.
2. **The ruled law L2 is not this surface term.** L2 uses a constant skin of 0.403; the lattice skin decays from 0.57 at A = 3 to 0.11 at A = 1000. L2 is a two-end-point interpolation that happens to be close at light A, and will overstate the radius at heavy A relative to the lattice. This is a scope-(a) statement about the point-site sum with the FCC sequence used here.
3. **A real prediction left for the owner:** replacing the constant skin by the lattice sum (one relation, no new constant) is what a derived c(A) looks like. Not wired: it would be a Conditional row that needs a Lean class (not written) and the owner's decision.
4. **d is still not derived.** The structure that would fix d must give a length from the strand-pair bond: stiffness at d is an anti-spring (2026-12-05-bond-stiffness-at-d), needs a repulsive partner, the unit eps (U-1) and a mass ratio. None of this is touched here.

## Not done
No Lean statement; `precision-gates.sh --changed` not run (the fit statistics use numpy floats and are diagnostics only; the tabulated radii are mpmath).
