# Cook's density-derived spacing and the bond length d (2026-12-05)

Scope (a), comparison only. No empirical value enters a proof or production column. Issue 12190.

## How the spacing is derived
Cook (arXiv:1310.3338) places nucleons on an FCC lattice. With nearest-neighbour spacing d, the cubic cell has side d*sqrt2 and holds 4 sites, so the number density is rho = 4/(d*sqrt2)^3 = sqrt2/d^3. Setting rho to the measured nuclear-matter density 0.170 nucleons/fm^3 gives d = (sqrt2/0.170)^(1/3) = 2.0262 fm. In lambda_pi units (lambda_pi = 1.41382 fm) that is 1.43316. So the spacing is one empirical number (rho0) passed through a geometric identity; it is not derived from anything else.

## Can we adapt it for d
Probe `computations/probes/cook_density_spacing` (preregistered first, all five predictions held):

| d | rho = sqrt2/d^3 (fm^-3) | vs 0.170 |
|---|---|---|
| 3/2 lambda_pi (ruled) | 0.1483 | -12.8% |
| 1.4746 lambda_pi (d*, cell plus strand-pair fold) | 0.1561 | -8.2% |
| 1.37 lambda_pi (mirror window low end) | 0.1946 | +14.5% |
| 1.45 lambda_pi (mirror window high end) | 0.1641 | -3.4% |

Reading: the density identity turns the question "what is d" into "what is the saturation density in lambda_pi units, rho0 lambda_pi^3 = 0.4803". The ruled d gives 0.419, d* gives 0.440. Both lie below saturation, and the window needed by the Coulomb column (mirror pairs, smearing a = lambda_pi/2) brackets saturation.

Data-free analogue: it needs a derived rho0 lambda_pi^3. None exists in the corpus. The small family tried (q0^3, q0^4, 1+1/2, 1+1/3) misses 1.4332 by 4.6% or more, so no coincidence to flag. The construction does not fix d: it moves the datum from d to rho0, matching the earlier finding that d and c(A) are one free datum.

## Next step (not done)
A derivation of saturation density needs the repulsive partner (eps = U-1) and the cell c(A); the Coulomb column then becomes a check rather than the input. Owner call whether to pursue as the same bean (qou-mbfv).
