*This definition records choices of the model, not derived statements.*

For a nucleus with $Z$ protons, $N$ neutrons and $A = Z + N$ nucleons, other than ${}^4\mathrm{He}$, the model takes the following terms in its binding energy at the [deformation parameter](#meqou-foundations:def:aether-parameter) $q_0$.

1. *Coulomb energy.* The charge is a uniform ball of radius $R_c = \bar\lambda_\pi A^{1/3}$ folded with a Yukawa profile of width $a = \tfrac12\bar\lambda_\pi$, half the reduced Compton wavelength of the charged pion. Its energy is the closed form of Davies and Nix in $\xi = a/R_c$ \cite{davies-nix1976}, taken for $Z(Z-1)$ ordered pairs.
2. *Symmetry energy.* The binding energy loses
$$
  \frac{a_{\mathrm{kin}}}{1 + \kappa A^{-1/3}}\cdot\frac{(N-Z)^2 + 2|N-Z|}{A},
  \qquad \kappa = \frac{9}{4 q_0},
$$
where $a_{\mathrm{kin}}$ is the kinetic symmetry coefficient of the nucleon lattice. This is the droplet form \cite{myers-swiatecki1969,danielewicz2003}.
3. *Deformation.* Let $\beta_2$ be the deformation of [the polar placement](#def:prolate-fcc-quadrupole-wkb). The binding energy gains $\tfrac12 C_2\,\beta_2^2$, with
$$
  C_2 = \max\bigl(0,\ \tfrac25\,a_{\mathrm{s}} A^{2/3} - \tfrac15 E_{\mathrm{C}}\bigr)
$$
built from the surface energy $a_{\mathrm{s}} A^{2/3}$ and the Coulomb energy $E_{\mathrm{C}}$ as in the liquid drop \cite{bohr-wheeler1939}. The shell energy is multiplied by $e^{-\theta^2}$, where $\theta = \beta_2/(\sqrt{4\pi/5}\,A^{-1/3})$.

Four things are chosen here besides the polar placement:

- *The surface ratio $\kappa = 9/(4q_0)$.* The droplet form itself follows from [the cheapest split of the neutron excess](#prop:droplet-skin-ratio-free) between volume and surface. Its ratio $\kappa$ does not: every positive number is the ratio of some pair of stiffnesses. In the droplet model $\kappa = 9J/(4Q)$, with $J$ the symmetry energy and $Q$ the stiffness of the neutron skin, so the choice made here is $Q = q_0 J$. The count of broken bonds on a $(111)$ facet of the lattice, $3$ of $12$, does not give this number.
- *The charge width $a = \tfrac12\bar\lambda_\pi$.* The closed form holds for every width $a > 0$.
- *The damping $e^{-\theta^2}$.* No derivation from the levels of a deformed well is known for it. Other computations of the model use $e^{-4\theta^2}$ for [a second part of the shell energy](#meqou-empirics:def:surface-skin-exchange-quartet-terms), or replace $\theta^2$ by $\theta^2/(1+\theta^2)$.
- *The sign and size of the deformation term.* For the liquid drop the sign is known: with $\alpha_2^2 = \tfrac{5}{4\pi}\beta_2^2$, [the shape factors of a deformed ball](#meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors) show that deformation changes the surface and Coulomb energies together by $+\tfrac{5}{4\pi}C_2\beta_2^2$ when $C_2 > 0$, to second order in $\beta_2$. This is a cost, so these two energies lower the binding energy by that amount. The model instead counts $\tfrac12 C_2\beta_2^2$ as a gain, with the opposite sign and another factor. A gain of $\tfrac{5}{4\pi}C_2\beta_2^2$ would follow if $\beta_2$ were the stationary point of an energy with a driving term linear in $\beta_2$, as in [item 3 of the droplet theorem](#thm:droplet-isobaric-and-davies-nix-slope-laws). Here $\beta_2$ comes from the placement and no driving term is derived. So the gain is a choice of the model, and it does not agree with the liquid drop by itself. Other computations of the model use a different factor, subtract the term, or leave it out.

The computed tables show the spherical version, which uses only items 1 and 2, and the prolate version, which uses all three.
