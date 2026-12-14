For $w < w_0$ the [Demazure-fiber functional](#prop:demazure-fiber-markov-trace)
$T^{\mathrm{Dem}}(\lambda; w)$ is $y_\lambda$ times a share of $V(\lambda)$. This
reading uses a standard fact not proved in this paper: every Demazure character is the
weight generating function of a Demazure sub-crystal $B_w(\lambda) \subseteq B(\lambda)$
containing the highest-weight element \cite{kashiwara1991}, \cite{lecouvey2007}.

*The share.* Write
$D_w(\lambda) = \sum_{b \in B_w(\lambda)} x^{\mathrm{wt}(b)}$ and
$D_{w_0}(\lambda) = \sum_{b \in B(\lambda)} x^{\mathrm{wt}(b)}$. After principal
specialisation every summand is a power of $q$, hence positive for $q > 0$, and
$B_w(\lambda) \subseteq B(\lambda)$, so
$$
  0 \;<\; \frac{D_w(\lambda)}{D_{w_0}(\lambda)}
  \;=\; \frac{\sum_{b \in B_w(\lambda)} q^{\,|b|}}{\sum_{b \in B(\lambda)} q^{\,|b|}}
  \;\le\; 1,
$$
where $|b|$ is the specialised weight exponent. The lower bound holds because the
highest-weight element lies in every $B_w(\lambda)$. This is the $q$-weighted share of
$V(\lambda)$ carried by the sub-crystal cut out by $w$, and $T^{\mathrm{Dem}}$ is
$y_\lambda$ times it.

*The classical limit.* At $q = 1$ every summand equals $1$, so each sum
counts crystal elements. Since a crystal basis has one element per basis vector,
$|B_w(\lambda)| = \dim V_w(\lambda)$ and $|B(\lambda)| = \dim V(\lambda)$, and the
ratio is $\dim V_w(\lambda)/\dim V(\lambda)$.

So for $w < w_0$ the functional gives the structural resonance width: the
$q$-weighted share of $V(\lambda)$ carried by the Demazure sub-crystal cut by $w$,
which at $q = 1$ is $\dim V_w(\lambda)/\dim V(\lambda)$.

*Intended use.* The functional is meant to replace heuristic cutoffs in the LP/SDP
programmes by explicit Bruhat-prefix Demazure sub-crystals. That it bounds the LP/SDP
costs is not proved here.
