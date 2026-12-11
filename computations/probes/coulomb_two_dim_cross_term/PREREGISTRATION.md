# Preregistration: the two-dimensional representation cross term in the Coulomb channel

Date 2026-12-05, written and pushed before any code. Issue litlfred/qou#12125. Beans: `qou-922d`, `qou-usft`, `qou-mbfv`.
Nothing is wired. AME2020 is the comparison boundary only. No float64.

## Question (owner)

Production Coulomb treats charge as a one-dimensional channel (a diagonal scalar per nucleon, `Z(Z-1)` pairs). Charge actually lives
in higher-dimensional representations. Is a cross term missing, and does it close the known gaps (3H outlier, mirror displacement, heavy drift)?

## Literature first (comparison, not inputs)

Slater/Bethe-Bacher Coulomb exchange; Nolen-Schiffer 1969 and Auerbach 1983 (Phys. Rep. 98, 273): anomaly 0.3-0.5 MeV, sources
(exchange, finite nucleon size, charge-symmetry-breaking force, isospin mixing); Friar-Negele 1975 and Davies-Nix 1976 (folded densities);
Bohr-Mottelson vol. 1 (isospin Coulomb as rank 0,1,2 tensor, IMME), Auerbach (isospin mixing, second order).
Corpus: `2026-11-27-coulomb-isospin-channel.md` (ranks 0,1,2 in the T_z basis: `a + b T_z + c T_z^2`, derived), `2026-12-05-coulomb-site-sum-heavy-drift.md`
(site-pair sum, `Z(Z-1)`, no self term), `2026-12-05-nucleon-su4-characters-proved.md` (4-dim nucleon rep, exchange signs).

## Where the 2-dim representations are (the reading being tested)

R-A. **Strand 2-block.** A nucleon is three strands; the charge vector `(2/3,2/3,-1/3) = (1/3)(1,1,1) + v`, `v = (1/3,1/3,-2/3)` in the
standard 2-dim irrep of S_3 (the (2,1) block). Production uses only the trivial part. The pair energy of two nucleons
`sum_ab q_a q_b V(r_ab)` splits into trivial*trivial + trivial*v + v*v. Averaged over the odd-strand choice with independent orientations the
trivial*v and v*v pieces vanish (exact: `E[v]=0`), so a cross term needs correlated orientation (locked frame).
R-B. **Spin-isospin 4-dim rep, Fock exchange.** The antisymmetrised pair energy is direct minus exchange. For orthogonal site-localised orbitals the
exchange integral vanishes except for the self term, which the `Z(Z-1)` site sum already removes. Exchange is nonzero only for overlapping orbitals.
R-C. **Isospin tensor ranks.** Rank 1,2 pieces connect different T inside a multiplet (off-diagonal in T): second-order isospin mixing. Not computed here (needs dynamics); named as the
remaining place.

## Tests (trial count fixed now)

Geometry: site-centred FCC ball (same sequence as the site-sum probe), `d = 3/2 lambda_pi` (D2, the corpus value; no spacing scan), proton pin, alpha from
the Form-B solver, charges at points (no Yukawa) so the strand structure is the only smear.

* **T1 (strand 2-block), 2 primary trials.** Each nucleon = equilateral strand triangle of side `s = lambda_pi/2` in the plane perpendicular to (111),
  charges `(2/3,2/3,-1/3)`. Arm I: odd strand averaged (S_3 average, exactly 1/9 per strand pair; scalar triangle form factor). Arm L: odd strand
  locked to one fixed direction on every proton (maximal cross term). Reported against the point-site baseline (D2, a=0) on the 8 mirror pairs.
  Diagnostic sensitivity (not a trial, no selection): `s in {lambda/4, lambda/2, lambda}`.
* **T2 (exchange), 1 trial.** Uniform-ball Dirac exchange `E_ex = -(3/4)(3/pi)^(1/3) alpha hbar c Z rho_p^(1/3)`, `rho_p = 3Z/(4 pi R^3)`, `R` the production radius
  (`c = q0^2`), reported as the mirror shift and as a fraction of the self term removed by `Z(Z-1)`.

Total trials: 3 primary (T1-I, T1-L, T2). No parameter is tuned. No arm is adopted by this probe.

## Pre-stated expectations (to be checked, not fitted)

* E1. Arm I changes the 3H/3He displacement by less than 5 % relative to point sites (a three-point smear at s = 0.5 lambda against d = 1.5 lambda is a (s/d)^2 effect).
* E2. Arm L changes it by less than 5 % as well (quadrupole in (s/d)^2). If so the 2-dim strand cross term cannot close the -22 % 3H outlier: scope-(a) negative.
* E3. T2 is larger than T1 by an order of magnitude and has the wrong sign for the over-predicted pairs; it overlaps the self term, so it must not be added to the site sum.

## Scope

Scope-(a) negatives only unless a proved invariant forbids the ingredient. Lean: statement of the exact decomposition `V_trivial + V_cross` and the vanishing of the
trivial*v piece under the S_3 average, no measured values in it.
