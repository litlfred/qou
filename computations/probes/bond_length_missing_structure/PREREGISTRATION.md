# Preregistration: is the A-dependent cell c(A) a consequence of a fixed spacing d (the discrete-lattice surface term)?

Date 2026-12-05, pushed before code. Bean `qou-mbfv`; thread "Identify structure fixing bond length d". Follows PR 12131 (d*(A) rises 1.32 to 2.07 lambda_pi at the production cell c = q0^2) and
`computations/probes/coulomb_alpha_one_radius/PREREGISTRATION-c-of-A.md` (law L2: R = lambda (c_fcc A^(1/3) + (q0^2 - c_fcc)), c_fcc = (3/(4 pi sqrt2))^(1/3) * 3/2 = 0.82900, one-cell skin).
mpmath, proton pin. No nuclear datum is read.

## Literature first
Droplet-model radii R = r0 (A^(1/3) + const) (Myers-Swiatecki); finite packed clusters have a surface-shell offset in the effective radius (Bohr-Mottelson vol. 1; lattice sums for FCC clusters).
Prediction: the missing A-dependent structure is not a new object. It is the discrete site sum itself: at FIXED d the lattice sum, read through the uniform-ball formula, defines an effective cell c_eff(A) = R_eff/(lambda A^(1/3)) that runs from a large value at small A to the FCC packing coefficient.

## Definition (fixed now)
Site-centred FCC ball as in the site-sum probe (first A sites). Mean pair energy e_site(A, d) = S/C(A,2), charges point (arm P) or Yukawa a = lambda/2 (arm Y). Uniform-ball equivalent radius from
e_site = (6/5) alpha hbar c / R_eff. Fixed spacing d = 3/2 lambda (the asserted value; nothing is selected against a datum). c_eff(A) = R_eff/(lambda A^(1/3)).

## Trials (2 arms x 3 tests = 6)
* T1: R_eff/lambda is linear in A^(1/3) over A = 11..59 with R^2 > 0.999; fit R_eff/lambda = c_inf (A^(1/3) + delta), report c_inf and delta.
* T2: arm P: c_inf within 3 % of c_fcc = 0.82900 (this is the volume identity and is a check of the probe, not a finding).
* T3: skin = R_eff/lambda - c_fcc A^(1/3) is constant within 15 % over A = 11..59 and within 25 % of the L2 skin q0^2 - c_fcc = 0.4031 (does the discrete sum reproduce the ruled one-cell skin?).
Reported, not tested: c_eff(3) against q0^2 = 1.2321 (does fixed d = 3/2 imply the ruled cell at A = 3?).

## Pre-stated expectations
E1: T1 holds and T2 holds. E2: T3 is uncertain; the discrete sum has a skin of order one nearest-neighbour step, which is the same order as q0^2 - c_fcc, but the coincidence of values is not expected to be within 25 %. E3: if c_eff(3) lies within 5 % of q0^2, the ruled cell at A = 3 is a consequence of d = 3/2 (or d a consequence of the cell: one relation between two Conditional rulings, not a derivation of either).

## Scope
Scope (a). Nothing wired. A match would show that d and c(A) are ONE free datum, not two; it would not derive that datum. A mismatch rules out only this reading (the sum with these site sets and charges).
