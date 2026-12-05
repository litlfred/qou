# Preregistration: FCC lattice Green function in the Coulomb site sum (mpmath)

Written and pushed before any code. Date 2026-12-05. Issue #12194 (library re-review), follow-up to
`docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md` (PR 11819) and the float64 scratch run in
`/mnt/project-files/library-rereview/lgf_fcc_kernel_scratch.py` (scratch only, not evidence).

## Question
The site-sum probe (`coulomb_lattice_strand_sum`) puts nucleon charges on the first A sites of the site-centred FCC
ball and sums `V(r)` over distinct pairs. Does replacing the continuum kernel 1/r by the FCC lattice Green function
(the discrete-Poisson kernel on the contact graph, 12 nearest neighbours) change the heavy-pair drift or the spacing d
that the pairs need? Literature: Joyce (1998), Watson-type integrals; Duffin lattice Green functions. The LGF is
the Laplacian kernel, not a derived Coulomb law; this is a kernel-sensitivity test only. Nothing is wired.

## Definitions (fixed now)
* Sites: same `fcc_ball(A)` as the site-sum probe (integer coords, even sum, NN vector (1,1,0), NN distance sqrt2).
* `G(x) = (2pi)^-3 Int_cube e^{ik.x}/(1-lam(k)) d^3k`, `lam=(cos kx cos ky + cos ky cos kz + cos kz cos kx)/3`.
  Exact kx integral: `rho^|x|/sqrt(A^2-B^2)`, A=1-cy cz/3, B=(cy+cz)/3, rho=B/(A+sqrt(A^2-B^2)); remaining 2D integral by mpmath.
  Asymptotics: `G(x) -> 3/(2pi r_int)`.
* Kernel in physical units: `K(x) = (sqrt2/d)(2pi/3) G(x)` times alpha*hbar*c. Point charges, no smearing (the LGF has none).
  Same d arms as the site-sum probe: D1=lam_pi, D2=(3/2)lam_pi, D3=q0^2 lam_pi. Proton pin, alpha from the probe.
* Comparison boundary: AME2020 mirror splits only. Corpus Coulomb column named `coulomb_energy_mev` (via
  `mirror_displacement_mev`, c=1 reference); the lattice column `coul_beta_MeV` of the belt table is NOT used. Both named in output.
* mpmath only, no float64 in the computation.

## Predictions (checks)
* L1: Poisson identity `G(0)-G(1,1,0) = 1` and the Poisson equation at (1,1,2) and (2,2,0) hold to 1e-10.
* L2: ratio `K/(1/r)` at nearest neighbour lies in [0.90,1.10]; at integer radius >= 6 within 1.5 %.
* L3: at D2 with point charges, heavy pairs (A=23,27,39) stay within 10 % of AME (the 1/r point arm gives +0.9..+2.5 %);
  the median |error| over the eight pairs changes by less than 2 percentage points from the 1/r point arm (2.3 %).
* L4: d needed (point charges) over A=13..39 has spread under 6 % (1/r point arm: 1.50..1.60, about 6 %); report either way.
* Scope (a) reading only: a pass says the kernel shape is not the source of the heavy drift; it does not derive d.

## Addendum (before the run; no results seen)
Quadrature cost forced dps 18 for the LGF integrals (parallel `precompute_G.py`, cached to `g_classes.json`); the Poisson check in L1
is therefore at (0,0,0) and (1,1,0) (all neighbour classes in the cache) rather than (1,1,2),(2,2,0), with threshold 1e-10 unchanged.
