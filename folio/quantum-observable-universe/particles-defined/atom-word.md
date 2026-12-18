*An **:defterm[atom]{#atom} of type $(Z, N)$**, or **:defterm[atom word]{#atom-word}**, is an element $T_w$ of the Hecke algebra $H_{n(K)}(q)$ whose Gröbner–Shirshov normal form admits a block decomposition:*

$$
  T_w
  \;=\;
  T_{w_{q^Z}} \;\cdot\; T_{w_{\bar q^N}} \;\cdot\; T_{w_{\mathrm{inter}}},
  \qquad
  w \;=\; w_{q^Z} \cdot w_{\bar q^N} \cdot w_{\mathrm{inter}}
  \;\in\; S_{n(K)}.
$$

*The components are:*

- *$n(K)$ is the braid index of $K$. For a $(Z, N)$ atom built from Borromean baryons on $3$ strands each plus inter-nucleon connectors, $n(K) = 3(Z+N)$.*
- *$w_{q^Z} \in S_{n(K)}$ is the proton-quark block. It is the product of $Z$ permutations. Each permutation realizes the :refterm[Borromean baryon]{#borromean-baryon} normal form for one $\mathfrak{u}\mathfrak{u}\mathfrak{d}$ proton-quark substructure on a disjoint $3$-strand block.*
- *$w_{\bar q^N}$ is the neutron-quark block. It consists of $N$ disjoint Borromean normal forms for $\mathfrak{u}\mathfrak{d}\mathfrak{d}$ neutron-quark substructures.*
- *$w_{\mathrm{inter}}$ is the inter-nucleon connector. This permutation realizes the pp, nn, and pn crossings between the $Z + N$ disjoint baryon blocks, one crossing $\sigma^{\pm 1}$ for each adjacent pair; a pn pair is one crossing $\sigma^{\pm 1}$ whose trace-averaged weight is $\tfrac{1}{2}(\sigma + \sigma^{-1})$ ([trace average](#lem:pn-crossing-trace-average)).*

**Branch links.**
*Each averaged letter of the atom word, such as the $\mathfrak{p}\mathfrak{n}$ weight $\tfrac{1}{2}(\sigma + \sigma^{-1})$, is the mean of two braid letters. Fixing one sign at every averaged letter gives a braid word $\beta$ on $n(K)$ strands; its Markov closure $\hat\beta$ is a **:defterm[branch link]{#branch-link}** of the atom. The atom word is the weighted mean of the images $T_\beta$ over all branches, so it is in general not the image of a single braid.*

*Every linear invariant of the atom word, in particular every Markov trace, equals the same weighted mean of its values on the branch links ([trace average](#lem:pn-crossing-trace-average)). Invariants that need one $3$-manifold, such as the link complement, its hyperbolic volume or its JSJ pieces, are defined for each branch link and not for the atom word.*
