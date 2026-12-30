The single-level mass of [the Markov-trace proposition](#prop:categorical-mass-markov) is read off a braid representative, and the bare trace changes under Markov stabilisation. The writhe-corrected value removes that dependence on the Hecke algebra itself.

## Statement

*Let $R$ be a commutative ring, $q \in R$ a unit and $1 + q^2$ a unit. Let $\int$ be a Markov trace on the Hecke tower $H_n(R, q)$, relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$, with parameter $z$ satisfying $z\,(1 + q^2) = q^3$; that is, $\int$ is linear, $\int 1 = 1$, $\int xy = \int yx$, $\int \iota(x) = \int x$ and $\int \iota(x)\,\sigma_n = z \int x$ for $x \in H_n$. For a braid $\beta \in B_n$ with writhe $w(\beta)$ and image $\rho(\beta) \in H_n(R, q)$ under $\sigma_i \mapsto \sigma_i$, put*

$$
J(\beta) \;=\; \bigl((1 + q^2)\,q^{-1}\bigr)^{n}\, q^{-2 w(\beta)} \int \rho(\beta).
$$

*Then $J(\gamma\beta\gamma^{-1}) = J(\beta)$ for $\gamma \in B_n$, and $J(\beta\,\sigma_n) = J(\beta) = J(\beta\,\sigma_n^{-1})$ for $\beta \in B_n \subset B_{n+1}$. When $R = K$ is a field and $q$ is not a root of unity, every such trace is the trace $\int$ of [the Markov-trace proposition](#prop:categorical-mass-markov), so $J$ is the framing-corrected single-level value there, and it does not depend on which Markov trace is used.*

By [the Markov theorem](#meqou-foundations:prop:markov-theorem) \cite{markov1936}, two braids have the same closure exactly when they are related by these moves, so $J$ is a function of the closed link.
