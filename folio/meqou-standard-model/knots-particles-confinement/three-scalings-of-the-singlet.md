*Let $R$ be a commutative ring with a unit $q$, and let $\sigma_0, \sigma_1$ be elements of an $R$-algebra with $\sigma_i^2 = (q - q^{-1})\,\sigma_i + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$. For $w \in S_3$ let $\sigma_w$ be its positive lift, and let $\bar\sigma_w$ be the lift with $\sigma_i^{-1}$ in place of $\sigma_i$. Put*

$$
  S = \sum_{w \in S_3} (-q)^{-\ell(w)}\,\sigma_w , \qquad
  \bar S = \sum_{w \in S_3} (-q)^{\ell(w)}\,\bar\sigma_w , \qquad
  c = (1 + q^{-2})(1 + q^{-2} + q^{-4}) = [3]_q!/q^3 .
$$

1. *$\sigma_0 S = \sigma_1 S = -q^{-1} S$ and $S^2 = c\,S$.*
2. *$\bar S = q^6 S$, so $q^3 S = q^{-3}\bar S$: the element $q^3 S$ does not change when $q, \sigma_0, \sigma_1$ are replaced by their inverses.*
3. *Let $t$ be an $R$-linear map to $R$ with $t(S) = c$. Then $t(q^3 S) = [3]_q!$ and $t(\bar S) = q^3\,[3]_q!$. If $c$ is invertible, then $c^{-1}S$ is idempotent and $t(c^{-1}S) = 1$.*

**What this says about the proton's normaliser.** The closure of three strands in the colour trace is such a map $t$ ([colour closure of the singlet](#rem:proton-normaliser-colour-closure)). So the normalisers $[3]_q!/q^3$, $[3]_q!$ and $q^3[3]_q!$ are the closures of one colour singlet in three scalings. The volume form of axiom S0 ([the Standard Model](#def:standard-model)) can be rescaled by a unit without changing the colour vacuum ring, so axiom S0 fixes the singlet only up to a unit and does not choose between them. The [Borromean observable](#meqou-foundations:def:f-bor-borromean-observable) takes $S$, which has coefficient $1$ on the identity braid. The [labelled mass trace](#def:labelled-mass-trace) takes the idempotent $c^{-1}S$, with colour factor $1$. The choice of $S$ is not derived here.
