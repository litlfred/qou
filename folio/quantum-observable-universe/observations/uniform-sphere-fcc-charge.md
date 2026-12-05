**Conjecture.** A nucleus of mass number $A$ carries its charge as a uniform sphere of radius $r_0^{\mathrm{FCC}} A^{1/3}$, with $r_0^{\mathrm{FCC}} = \bigl(3/(4\pi\sqrt2)\bigr)^{1/3}\,\ell_{\mathrm{bond}}$, the radius of a ball with the volume of one FCC lattice site.

Under it the charge ball has the volume of its $A$ sites (`ball_volume_eq_sites`). The sign and the $2:1$ ratio of the $d + d$ mirror split are derived without it; only the MeV size uses the sphere.

Lean: class `UniformSphereFccCharge` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
**Conjecture.** The protons of a nucleus of mass number $A$ are spread uniformly over a ball whose volume is $A$ Wigner–Seitz cells of the face-centred cubic lattice with nearest-neighbour distance $\ell = \tfrac32\bar\lambda_\pi$, so $R_A = r_0^{\mathrm{FCC}} A^{1/3}$ with $\tfrac{4\pi}{3}(r_0^{\mathrm{FCC}})^3 = \ell^3/\sqrt2$, and the Coulomb energy is the uniform-sphere law $E_C = \tfrac35 Z(Z-1)\,\alpha\hbar c/R_A$.

The cell volume $\ell^3/\sqrt2$ is a property of the lattice, and $\tfrac35 Z(Z-1)$ is $Z(Z-1)/2$ proton pairs at the mean inverse distance $6/(5R)$ of two independent uniform points in a ball; both are classical. The hypotheses are that the charge is uniform over that ball and that the nearest-neighbour distance is $\tfrac32\bar\lambda_\pi$. For ${}^3\mathrm{He}$, with one pp pair, the conjecture gives $E_C R = \tfrac65\alpha\hbar c$.

Lean: class `UniformSphereFccCharge` and theorem `UniformSphereFccCharge.he3` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean).

A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 ("Keep tapped forms, bin the others").
