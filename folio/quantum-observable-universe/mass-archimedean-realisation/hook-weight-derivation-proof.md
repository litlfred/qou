*Argument sketch.*
The Wedderburn-Artin decomposition of $H_n(R, q)$ assigns weight
$w_\lambda = \dim_q(\lambda)^2 / [n]_q!$ to each irreducible
representation $\lambda$.  The mass formula uses the Markov
trace, which decomposes as
$\mathrm{tr}_M = \sum_\lambda w_\lambda \cdot
\mathrm{tr}_\lambda / \dim_\lambda$.

For the nuclear braid $H_A(R, q)$ with $A \geq 4$ strands, the
hook partition $[A{-}2, 2]$ contributes a fourth independent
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

The factor $\tfrac{1}{2}$ arises from the same pn doubling
convention as in $\beta_2$: each $\mathfrak{p}\mathfrak{n}$
crossing uses $c = 2$ in the hook channel, and $\beta_4$
compensates.  The sign is negative because the hook character
$\chi_{[2,2]}(\sigma_i)$ has trace $\mathrm{tr} = [2]_q - 2$
on a single generator — the $-2$ subtracts the symmetric and
alternating eigenvalues already counted in the extremal channels.

At $q_0 \approx 1.110$:
$\beta_4 \approx -0.083$, giving a hook correction scale of
$|\beta_4| \cdot \alpha \approx 0.083 \times 3.74 \approx
0.31$ MeV per unit $\Phi_4$.

Evaluated at the auxiliary loop parameter $z_{\mathrm{aux}} = 1/(q^{1/2}+q^{-1/2})$ across $Z = 1\text{--}20$, adding this fourth channel shifts the mean mass-formula error from $0.074\%$ to $0.072\%$ (per-atom shifts: Be $0.192\% \to 0.108\%$, C $0.081\% \to 0.002\%$; at the canonical Markov parameter $z = q^3/(q^2+1)$, the three-invariant baseline mean error across $Z = 1\text{--}20$ is $0.183\%$, see [Comparison with semi-empirical mass formula](../observations/feynman-qou-comparison.md)).
The hook trace vanishes at magic numbers
([shell-transition knot](#conj:shell-transition-knot)),
providing the discrete shell structure that the three extremal
channels miss.  $\square$
