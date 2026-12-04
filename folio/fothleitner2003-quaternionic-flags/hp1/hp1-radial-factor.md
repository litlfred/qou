We would like more natural coordinates for $\mathbb{H}$, namely if $v=\rho\cdot\exp(\theta_1 i)\exp(\theta_2 j)\exp(\theta_3 k)\in\mathbb{H}$, then we have $\aleph = \frac{g(\rho)}{\rho^3}\,\partial_\rho\wedge\Theta$, for $\Theta=\partial_{\theta_1}\wedge\partial_{\theta_2}\wedge\partial_{\theta_3}$, the $\mathrm{Sp}(1)$-invariant $3$-vector field on $\mathrm{Sp}(1)\simeq S^3$. To find $g(\rho)$, we divide $\aleph$ by its value at $v=0$, the South pole. After a computer assisted computation we see that $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$. Thus we have proved that:

**Proposition 4.2.** *The invariant quatrisson structure on $S^4\simeq\mathbb{HP}^1$ is given by*

$$
\chi := \frac{(1+\rho^2)^4}{\rho^3}\,\partial_\rho\wedge\Theta
$$

*and the Bruhat quatrisson structure is given by*

$$
\aleph = \frac{(1+\rho^2)(1+3\rho^4)}{\rho^3}\,\partial_\rho\wedge\Theta .
$$

*In particular we have that* $\aleph = \frac{1+3\rho^4}{(1+\rho^2)^3}\,\chi$.

> **Erratum E4.2 (proposed, awaiting the author).** The two displays of Proposition 4.2 agree with each other (Lean: `FothLeitner2003.HP1.aleph_eq_ratio_mul_chi`), but the sentence before it does not: with $\aleph=\frac{g(\rho)}{\rho^3}\partial_\rho\wedge\Theta$, Proposition 4.2 gives $g(\rho)=(1+\rho^2)(1+3\rho^4)$, and the printed $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$ is the ratio $\aleph/\chi$. The two differ at every $\rho\ne 0$ (Lean: `FothLeitner2003.HP1.printed_g_ne`). This is a check of internal consistency only; the computation of $\aleph$ itself is not redone here.

**Corrected sentence (this edition, erratum E4.2, reading Proposition 4.2 as right).** After a computer assisted computation we see that $g(\rho)=(1+\rho^2)(1+3\rho^4)$, so that $\aleph/\chi = \frac{1+3\rho^4}{(1+\rho^2)^3}$.
