For $w < w_0$ the [Demazure-fiber functional](#prop:demazure-fiber-markov-trace)
$T^{\mathrm{Dem}}(\lambda; w)$ is $y_\lambda$ times a share of $V(\lambda)$. By
[the formula for standard column sequences](#prop:demazure-standard-columns), $D_w(\lambda)$ is the
sum of $x^T$ over a set $B_w$ of tableaux, and $B_w \subseteq B_{w_0}$.

*The share.* At $x_i = q^{i-1}$ with $q > 0$, let $q^{\lvert T \rvert}$ be the value of $x^T$. Then
$$
  0 \;<\; \frac{D_w(\lambda)}{D_{w_0}(\lambda)}
  \;=\; \frac{\sum_{T \in B_w} q^{\,\lvert T \rvert}}{\sum_{T \in B_{w_0}} q^{\,\lvert T \rvert}}
  \;\le\; 1 .
$$
This is the $q$-weighted share of the tableaux cut out by $w$, and $T^{\mathrm{Dem}}$ is $y_\lambda$ times it. The share
does not decrease when $w$ grows in the Bruhat order.

*The classical limit.* At $q = 1$ the share is $\lvert B_w \rvert / \lvert B_{w_0} \rvert$, and $\lvert B_{w_0} \rvert$ is the number of
semistandard tableaux of shape $\lambda$, which is $\dim V(\lambda)$ \cite{fulton-harris1991}. By Demazure's character formula
\cite{kashiwara1990-duke}, $\lvert B_w \rvert$ is the dimension of the Demazure module $V_w(\lambda)$. That
identification is cited.

So for $w < w_0$ the functional gives the structural resonance width: the
$q$-weighted share of $V(\lambda)$ cut out by $w$,
which at $q = 1$ is $\dim V_w(\lambda)/\dim V(\lambda)$.

*Intended use.* The functional is meant to replace heuristic cutoffs in the LP/SDP
programmes by the explicit sets $B_w$ for Bruhat prefixes $w$. That it bounds the LP/SDP
costs is pending.
