# Yukawa-folded edge well and the depth needed for the 126 level (scope a)

Preregistration: `computations/probes/spin_orbit_yukawa_edge/PREREGISTRATION.md` (committed before the run). Probe and `result.json` in the same directory. Follow-up of PRs 12343, 12360, 12362. Nothing wired, nothing Derived.

## Literature
Bohr-Mottelson vol. 1 ch. 2 (diffuse edge imitates the l^2 term), Moeller-Nix and Strutinsky folded-Yukawa wells, and the corpus production shape in `computations/nuclear_shell_term.py`. Prior corpus results as in the preregistration.

## Method
V(r) = -V0 F(r)/F(0), F the closed-form folded-Yukawa shape of the production term (range lambda_bar_pi/2), V0 = E_F = (1/2)(9 pi/8)^(2/3) (rho = 3/(4 pi lambda_bar_pi^3), no binding term). Radial levels from a second-order finite-difference matrix, mpf, `mp.eigsy`. C is the l.s coefficient as in the corpus. Closure test as in PR 12343.

## Results (hits of 7 against 2, 8, 20, 28, 50, 82, 126)
| A | C = 0 | C = -(q0-1) | C = -(q0-1)/2 | bound states |
|---|---|---|---|---|
| 40 | 2 | 2 | 2 | 20 |
| 100 | 3 | 4 | 4 | 40 |
| 208 | 3 | **6** [2, 8, 14, 20, 28, 50, 82] | 4 | 92 |

h = 1/10 and h = 1/20 give identical hits and closures at A = 40 and 100 (A = 208 only at h = 1/10, cost). Depth sensitivity at A = 208, full C (exploratory, depth not derived): f = V0/E_F = 1.0: 6 hits (92 states); 1.1: 6; **1.2 and 1.3: 7 of 7, closures 2, 8, 20, 28, 50, 82, 126 (138 states)**; 1.5: 6; 2.0: 6.

## Findings
1. At A = 208 with the corpus C = -(q0-1) and depth E_F the folded edge scores 6, same as the sharp well of PR 12362, and half C scores 4. Full C beats half C again (and ties it at A = 40).
2. A depth of 1.2 to 1.3 E_F binds the 126 level and gives all seven closures. That window is not derived. The corpus production depth is E_F + B_pre/A with a binding term, which is not used here, so whether it lands in the window is not shown.
3. At A = 40 and 100 the E_F well binds only 20 and 40 states, so the closures above 20 or 40 are unreachable; 6 of 7 is an A = 208 statement only.
4. The edge shape alone does not supply D: the 7/7 case is a depth choice in the presence of the corpus C.

## Predictions versus outcome
P1 (fewer than 6 hits at depth E_F, A = 208): MISSED, 6 hits. P2 (full C >= half C in hits at every A): held. P3 (f = 1.3 binds 126 but does not reach 6): MISSED, it reaches 7 of 7. Both misses are reported as found.

## Verdict (scope a)
The folded edge with corpus C reproduces the closure pattern at A = 208, and 7 of 7 at 1.2 to 1.3 E_F, but the depth is a scan, not a derivation. The factor 1/2 of N43 stays a convention result (kappa = -C/2); no derived D or mu. Nonexact audit on this branch merged with main: `[python] non-exact compute gate green: 2390 files in baseline, 0 new, 0 grown`.

## Open
Where the production depth E_F + B_pre/A sits relative to the 1.2 to 1.3 window (needs the binding term, circular if B_pre is a fit). A derived l-resolved edge term for D and mu is still absent (Weyl law l-blind; cell terms give A-shape).
