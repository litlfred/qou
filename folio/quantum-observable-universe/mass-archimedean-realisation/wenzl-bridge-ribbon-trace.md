*Let $R$ be a commutative ring and $\mathbf{C}$ an $R$-linear ribbon category, with braiding $\beta$, twist $\theta$, right duals and ribbon trace $\mathrm{tr}$. Let $A$ be an object of $\mathbf{C}$ and $q, q' \in R$ with $q q' = 1$, and suppose that*

1. *the braiding of $A$ with itself satisfies the Hecke relation $\beta_{A,A}^2 = (q - q')\,\beta_{A,A} + q q' \cdot \mathrm{id}_{A \otimes A}$;*
2. *the twist of $A$ is a scalar, $\theta_A = \vartheta \cdot \mathrm{id}_A$ with $\vartheta \in R$;*
3. *the quantum dimension of $A$ is a unit scalar, $\dim A = \delta \cdot \mathrm{id}_{\mathbf 1}$ with $\delta \delta' = 1$;*
4. *$\mathrm{ev} \colon \mathrm{End}(\mathbf 1) \to R$ is an $R$-linear map with $\mathrm{ev}(\mathrm{id}_{\mathbf 1}) = 1$.*

*Then sending $\sigma_i$ to the braiding of the factors $i+1$ and $i+2$ defines an algebra map $\rho_n \colon H_n(R, q) \to \mathrm{End}(A^{\otimes (n+1)})$ for every $n$, compatible with the inclusions $H_n \subset H_{n+1}$, and the normalised ribbon trace*

$$
  \mathrm{tr}_n(x) \;=\; \delta'^{\,n+1}\, \mathrm{ev}\bigl(\mathrm{tr}(\rho_n(x))\bigr)
$$

*is a normalised Markov trace on the Hecke tower with parameter $z = \vartheta \delta'$. Every normalised Markov trace with that parameter equals it.*

Combined with [the Wenzl bridge for the Jimbo model](#prop:wenzl-bridge-jimbo-model): if $\vartheta\delta' = z_d$, Wenzl's rank-$d$ parameter, and $q$ and $[d]_{q^2}$ are units, the normalised ribbon trace of $A$ is the Jimbo trace; if moreover every $1 - q^m$ ($m \ge 1$) is a unit, it is Wenzl's trace. Hypothesis 4 holds, for example, when $R$ is a field and the unit object is simple, so that $\mathrm{End}(\mathbf 1) = R$.
