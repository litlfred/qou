*This definition records choices of the model, not derived statements.*

For a nucleus with $Z$ protons, $N$ neutrons and $A = Z + N \ge 17$ nucleons, the model takes the following terms in its binding energy at the [deformation parameter](#meqou-foundations:def:aether-parameter) $q_0$.

1. *Coulomb energy.* The charge is a uniform ball of radius $R_c = \bar\lambda_\pi A^{1/3}$ folded with a Yukawa profile of width $a = \tfrac12\bar\lambda_\pi$, half the reduced Compton wavelength of the charged pion. Its energy is the closed form of Davies and Nix in $\xi = a/R_c$ \cite{davies-nix1976}, taken for $Z(Z-1)$ ordered pairs.
2. *Symmetry energy.* The binding energy loses
$$
  \frac{a_{\mathrm{kin}}}{1 + \kappa A^{-1/3}}\cdot\frac{(N-Z)^2 + 2|N-Z|}{A},
  \qquad \kappa = \frac{9}{4 q_0},
$$
where $a_{\mathrm{kin}}$ is the kinetic symmetry coefficient of the nucleon lattice. This is the droplet form \cite{myers-swiatecki1969,danielewicz2003}.
3. *Deformation.* Let $\beta_2$ be the deformation of [the polar placement](#def:prolate-fcc-quadrupole-wkb). The binding energy gains $\tfrac12 C_2(Z, A)\,\beta_2^2$, with $C_2 \ge 0$ the liquid-drop stiffness \cite{bohr-wheeler1939}, and the shell energy is multiplied by $e^{-\theta^2}$, where $\theta = \beta_2/(\sqrt{4\pi/5}\,A^{-1/3})$.

Three things are chosen here besides the polar placement:

- *The surface ratio $\kappa = 9/(4q_0)$.* The droplet form itself follows from [the cheapest split of the neutron excess](#prop:droplet-skin-ratio-free) between volume and surface. Its ratio $\kappa$ does not: every positive number is the ratio of some pair of stiffnesses. In the droplet model $\kappa = 9J/(4Q)$, with $J$ the symmetry energy and $Q$ the stiffness of the neutron skin, so the choice made here is $Q = q_0 J$. The count of broken bonds on a $(111)$ facet of the lattice, $3$ of $12$, does not give this number.
- *The charge width $a = \tfrac12\bar\lambda_\pi$.* The closed form holds for every width $a > 0$.
- *The damping $e^{-\theta^2}$.* No derivation from the levels of a deformed well is known for it. Other computations of the model use $e^{-4\theta^2}$ for [a second part of the shell energy](#meqou-empirics:def:surface-skin-exchange-quartet-terms), or replace $\theta^2$ by $\theta^2/(1+\theta^2)$.

The computed tables show the spherical version, which uses only items 1 and 2, and the prolate version, which uses all three.
