*Argument sketch.*
The Wedderburn-Artin decomposition of $H_n(R, q)$ assigns weight
$w_\lambda = \dim_q(\lambda)^2 / [n]_q!$ to each irreducible
representation $\lambda$.  The mass formula uses the trace
with these weights, which decomposes as
$\mathrm{tr}_w = \sum_\lambda w_\lambda \cdot
\mathrm{tr}_\lambda / \dim_\lambda$.

For the nuclear braid $H_A(R, q)$ with $A \geq 4$ strands, the
two-row partition $[A{-}2, 2]$ (called the hook channel here, although $[2,2]$ is not a hook) contributes a fourth independent
invariant $\Phi_4 = \sum_i \ln|\mathrm{tr}_{[A-2,2]}(\text{chain}_i)|$
beyond the three extremal channels.

The coefficient $\beta_4$ is set by the **baryon scale**: the
hook correction to nuclear binding originates from the internal
structure of each nucleon (the Borromean braid $\mathcal{B}_3$
in $H_3(R, q)$, promoted to $H_4(R, q)$ via stabilisation).  At the
baryon level $n = 4$:

$$
  \dim_q([2,2])
  = \frac{[4]_q!}{[3]_q \cdot [2]_q \cdot [2]_q \cdot [1]_q}
  = \frac{[4]_q!}{[3]_q \cdot [2]_q^2}
  \approx 2.044
$$

$$
  w_{[2,2]}(4) = \frac{\dim_q([2,2])^2}{[4]_q!}
  = \frac{[4]_q!}{[3]_q^2 \cdot [2]_q^4}
  \approx 0.166
$$

The factor $\tfrac{1}{2}$ is a convention, the same pn doubling
as in $\beta_2$, and is not derived: each $\mathfrak{p}\mathfrak{n}$
crossing uses $c = 2$ in the hook channel, and $\beta_4$
compensates.  The negative sign is
part of the same convention. On a single generator the character of
$[2,2]$ is $\chi_{[2,2]}(\sigma_i) = q - q^{-1}$, one eigenvalue $q$ and
one eigenvalue $-q^{-1}$, which does not by itself fix a sign for $\beta_4$.

At $q_0 \approx 1.110$:
$\beta_4 \approx -0.083$, giving a hook correction scale of
$|\beta_4| \cdot \alpha \approx 0.083 \times 3.74 \approx
0.31$ MeV per unit $\Phi_4$.

That the hook trace vanishes at magic numbers is part of the
[shell-transition reading](#rem:shell-transition-knot-interpretation), on which this
sketch is conditional. $\square$
