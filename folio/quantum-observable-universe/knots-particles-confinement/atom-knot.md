*An **:defterm[atom]{#atom} of type $(Z, N)$** is a closed braid $K$ whose Gröbner–Shirshov normal form in $H_{n(K)}(q)$ admits a block decomposition:*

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

**:defterm[The atom is a knot.]{#atom-knot}**
*The atom is the closed braid $\hat K = \hat\beta$ obtained via the Markov closure of any braid representative $\beta$ that realizes $T_w$.*
