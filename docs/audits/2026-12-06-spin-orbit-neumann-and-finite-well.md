# Spin-orbit in an l-resolved well: Neumann ball and finite-depth sharp well (scope a)

Follow-up of PRs 12343 and 12360. Preregistration: `computations/probes/spin_orbit_neumann_well/PREREGISTRATION.md` (committed before the run). Nothing wired, nothing Derived, no measured value used.

## Convention result (N43)
The factor-1/2 question of N43 is now a convention result. The Lean definition (`FramingSpinOrbitDiracScale.lean`) has C as the l.s coefficient with C = -2 kappa_Nilsson, and the corpus C is -(q0-1). So (q0-1)/2 is kappa, half the corpus C: the factor 2 is Nilsson's kappa = -C/2, not an underived halving. Any use of C = (q0-1)/2 as the l.s coefficient is a different, smaller coupling.

## Literature first
Bohr-Mottelson vol. 1 ch. 2 (flat-bottomed well, l^2 term imitates it); Mayer 1949 and Haxel-Jensen-Suess 1949; Nilsson. Corpus: PR 12323 (Neumann sign derived from the cell complex), PR 12360, PR 12343.

## Method
Zeros by sign-change isolation (intermediate value theorem), each interval refined to width < 1e-25, signs required equal at 60 and 80 digits. Completeness: Neumann zeros of j_l' certified by interlacing with the zeros of j_l; finite-well roots certified by the bound-state counting theorem (the count equals the number of zeros of j_{l-1} below U), asserted per l and A. Honest limit: sign-change isolation certifies one zero per interval, not that an interval holds only one; the two counting certificates close that. Finite well: sharp, radius R = lambda_bar_pi A^(1/3), depth the corpus Fermi energy E_F(rho = 3/(4 pi lambda_bar_pi^3)) only, so U^2 = (9 pi/8)^(2/3) A^(2/3). The Yukawa-folded shape of the production shell term is not used.

## Results (hits of the seven magic numbers; closure criterion of PR 12343)
| case | C = 0 | C = -(q0-1) | C = -(q0-1)/2 |
|---|---|---|---|
| Neumann ball, A = 40, 100, 208 | 0 | 0 | 0 |
| finite well A = 40 (20 bound states) | 2 | 2 | 2 |
| finite well A = 100 (58 bound) | 3 | 5 (2,8,14,20,28,34,50) | 4 |
| finite well A = 208 (92 bound) | 3 | 6 (2,8,20,28,50,58,82) | 5 (2,8,20,34,50,58,82) |

- P1 held (Neumann C = 0: 0 hits). P2 held (the Neumann ball never reaches 6). P3 FAILED: the finite well reaches 6 at A = 208 with the corpus C. P4 held: the full C scores at least as many hits as the half C at every A, and strictly more at A = 100 and 208 (at 208 the half C loses 28).
- The Neumann ball is not a nuclear spectrum: it has no confinement scale and its levels are in the wrong order (first closure at 6, not 2). It is the derived boundary sign, and with it the closure test gives 0.
- Finite well at A = 208: all six magic numbers reachable by this well (2, 8, 20, 28, 50, 82) are the six hits; the seventh, 126, cannot appear because depth E_F binds only 92 states, so this is 6 of 6 reachable, not 6 of 7 in the PR 12343 sense. The false positive is 58.

## Exploratory (not preregistered): depth sensitivity at A = 208
Depth scaled by 0.8, 0.9, 1.0, 1.1, 1.2: hits 5, 6, 6, 5, 5 with the corpus C, and 5, 5, 5, 4, 4 with half C. So the full C is ahead at every depth, and the 6-hit region is narrow (0.9 to 1.0 of the corpus depth, the lower edge at 14 instead of 20 beside 28).

## What this says
- The l-resolved surface (finite depth, sharp edge) does supply the l-dependence the oscillator needs a D for, and with the corpus depth, radius and C = -(q0-1) it reaches the 28, 50, 82 closures that the hard-wall and Neumann cases do not. Nothing was tuned: the depth, radius, hbar omega and C are corpus values; only the sharp-edge shape is a modelling choice, and the production shell term uses a Yukawa-folded edge instead.
- This does not derive D or the Nilsson mu. The sharp-edge result is one A-dependent comparison; the 6-hit region in depth is narrow; 126 is unreachable at this depth by construction.
- The factor 1/2 is not favoured: halving C is worse at every A.

## Not done
The Yukawa-folded (range lambda_bar_pi/2) edge; depth with a binding term (needs the model's own binding, hence a circular input here); reading D/C off this well directly; the Neumann sign in a confined (finite) setting.

## Checks
mpf only, no float64. `scripts/nonexact-compute-audit.py --check` output is quoted in the PR.
