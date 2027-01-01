*An **:defterm[atom]{#atom} of type $(Z, N)$**, or **:defterm[atom word]{#atom-word}**, is the image in the Hecke algebra $H_{n(K)}(q)$ of a braid word on $n(K)$ strands*

$$
  \beta \;=\; \beta_{q^Z} \cdot \beta_{\bar q^N} \cdot \beta_{\mathrm{inter}} ,
$$

*in which the connector letters may be averaged, as described below.*

*The components are:*

- *$n(K) = 3(Z+N)$ is the number of strands: three for each nucleon.*
- *$\beta_{q^Z}$ is the proton block: $Z$ copies of the Borromean word $(\sigma_0\sigma_1^{-1})^3$ ([Borromean baryon](#def:borromean-baryon)), each on its own block of $3$ adjacent strands, with strand weights $\mathfrak{u}\mathfrak{u}\mathfrak{d}$.*
- *$\beta_{\bar q^N}$ is the neutron block: $N$ further copies of the Borromean word on disjoint $3$-strand blocks, with strand weights $\mathfrak{u}\mathfrak{d}\mathfrak{d}$.*
- *$\beta_{\mathrm{inter}}$ is the inter-nucleon connector: one crossing $\sigma^{\pm 1}$ between each adjacent pair of nucleon blocks, for the pp, nn and pn pairs; a pn crossing enters with its trace-averaged weight $\tfrac{1}{2}(\sigma + \sigma^{-1})$ ([trace average](#lem:pn-crossing-trace-average)).*

*The Borromean word is a pure braid, so its image in $H_3(q)$ is an $R$-linear combination of several permutation elements $T_w$ ($w \in S_3$), not a single $T_w$; the atom word is therefore described by its braid word, not by one permutation.*

**Branch links.**
*Each averaged letter of the atom word, such as the $\mathfrak{p}\mathfrak{n}$ weight $\tfrac{1}{2}(\sigma + \sigma^{-1})$, is the mean of two braid letters. Fixing one sign at every averaged letter gives a braid word $\beta$ on $n(K)$ strands; its Markov closure $\hat\beta$ is a **:defterm[branch link]{#branch-link}** of the atom. The atom word is the weighted mean of the images $T_\beta$ over all branches, so it is in general not the image of a single braid.*

*Every linear invariant of the atom word, in particular every Markov trace, equals the same weighted mean of its values on the branch links ([trace average](#lem:pn-crossing-trace-average)). Invariants that need one $3$-manifold, such as the link complement, its hyperbolic volume or its JSJ pieces, are defined for each branch link and not for the atom word.*
