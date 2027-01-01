*Let $R$ be a commutative ring and $\mathbf{C}$ an $R$-linear ribbon category, with braiding $\beta$, time operator $T$, right duals and ribbon trace $\mathrm{tr}$. Let $A$ be an object of $\mathbf{C}$ and $q, q' \in R$ with $q q' = 1$, and suppose that*

1. *the braiding of $A$ with itself satisfies the Hecke relation $\beta_{A,A}^2 = (q - q')\,\beta_{A,A} + q q' \cdot \mathrm{id}_{A \otimes A}$;*
2. *the time operator of $A$ is a scalar, $T_A = \vartheta \cdot \mathrm{id}_A$ with $\vartheta \in R$;*
3. *the quantum dimension of $A$ is a unit scalar, $\dim A = \delta \cdot \mathrm{id}_{\emptystrand}$ with $\delta \delta' = 1$;*
4. *$\mathrm{ev} \colon \mathrm{End}(\emptystrand) \to R$ is an $R$-linear map with $\mathrm{ev}(\mathrm{id}_{\emptystrand}) = 1$.*

*Then sending $\sigma_i$ to the braiding of the factors $i+1$ and $i+2$ defines an algebra map $\rho_n \colon H_n(R, q) \to \mathrm{End}(A^{\otimes (n+1)})$ for every $n$, compatible with the inclusions $H_n \subset H_{n+1}$, and the normalised ribbon trace*

$$
  \mathrm{tr}_n(x) \;=\; \delta'^{\,n+1}\, \mathrm{ev}\bigl(\mathrm{tr}(\rho_n(x))\bigr)
$$

*is a normalised Markov trace on the Hecke tower with parameter $z = \vartheta \delta'$. Every normalised Markov trace with that parameter equals it.*

Combined with [the Wenzl bridge for the Jimbo model](#prop:wenzl-bridge-jimbo-model): if $\vartheta\delta' = z_d$, Wenzl's rank-$d$ parameter, and $q$ and $[d]_{q^2}$ are units, the normalised ribbon trace of $A$ is the Jimbo trace; if moreover every $1 - q^m$ ($m \ge 1$) is a unit, it is Wenzl's trace. Hypothesis 4 holds whenever $R \cdot \mathrm{id}_{\mathbf 1}$ is a direct summand of $\mathrm{End}(\mathbf 1)$: for example when $\mathrm{End}(\emptystrand) = R \cdot \mathrm{id}_{\mathbf 1}$, or when $R$ is a field, where an $R$-linear retraction onto $R \cdot \mathrm{id}_{\mathbf 1}$ always exists.

The same conclusion holds when only a scalar multiple of the braiding is Hecke: if $(c\,\beta_{A,A})^2 = (q - q')\,c\,\beta_{A,A} + q q'$ for some $c \in R$, then sending $\sigma_i$ to $c$ times the braiding of the factors $i+1$ and $i+2$ gives an algebra map from $H_n(R, q)$, and its normalised ribbon trace is the unique normalised Markov trace with parameter $c\,\vartheta\delta'$. The braid and far-commutation relations are homogeneous, so they survive the rescaling, and closing the last strand of $c$ times a crossing gives $c$ times the time operator. This is the form a Kauffman-normalised braiding takes, since there the braiding is a scalar times a Hecke generator ([the trace of a quantum observable universe](#meqou-geometry-and-mass:prop:chiral-qou-temperley-lieb-fullness)).
