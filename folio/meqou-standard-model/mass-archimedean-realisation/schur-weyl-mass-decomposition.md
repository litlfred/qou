> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition](#meqou-geometry-and-mass:prop:two-row-schur-weyl-markov-decomposition); here we record its Standard Model reading.

*Over $K = \mathbb{Q}(q)$, the Markov trace of the :refterm[atomic braid]{#atomic-braid} $\mathcal{A} \in H_{3A}(q)$ decomposes over partitions $\lambda \vdash 3A$ as:*

$$
  \mathrm{tr}_M(\mathcal{A})
  \;=\;
  \sum_{\lambda \,\vdash\, 3A}
    w_\lambda(q)\, \chi^\lambda(\mathcal{A}),
  \qquad
  w_\lambda(q)
  \;=\;
  \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,3A}}
  \;=\;
  \frac{\prod_{x \in \lambda} [2 + c(x)]_q}{[2]_q^{\,3A}\, H_q(\lambda)},
$$

*where $s_\lambda(q, q^{-1})$ is the Schur polynomial in the two variables $q, q^{-1}$, $H_q(\lambda) = \prod_{x \in \lambda} [h(x)]_q$ is the $q$-hook product, $c(x)$ and $h(x)$ are the content and the hook length of the cell $x$, $[m]_q = (q^m - q^{-m})/(q - q^{-1})$, and $\chi^\lambda$ is the character of the irreducible $H_{3A}(q)$-module of shape $\lambda$. In particular $w_\lambda = 0$ for every $\lambda$ with three or more rows.*

For a single nucleon ($A=1$), the $H_3(q)$ partitions $\{(3), (2,1), (1,1,1)\}$ correspond to the symmetric, standard, and antisymmetric Wedderburn blocks. The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$, so the Markov trace sees the symmetric and standard blocks but gives the antisymmetric block zero weight. The weights therefore do not by themselves recover the three-parameter Wedderburn mass formula: its antisymmetric parameter is invisible to $\mathrm{tr}_M$.

The remaining paragraphs are a physical reading of the decomposition and are pending. The additive-Wedderburn approximation sums the $A=1$ weights over each generator of the $A$-nucleon braid. This approximation discards all partitions with rows longer than 3, corresponding to inter-nucleon entanglement. For light atoms, the discarded weights remain negligible. For $A \ge 6$, the excluded boundary partitions $\lambda = (3A-1, 1)$ and pair partitions $\lambda = (3A-2, 2)$ accumulate massive $q$-hook products, causing the observed $5\%$--$20\%$ binding-energy drift in the approximation.

Schur-Weyl duality isolates the physical origin of each correction into specific partition geometries. The base volume derives from the symmetric partition $(3A)$. The surface correction derives from the boundary partition $(3A-1, 1)$. The pair-crossing interaction derives from the $(3A-2, 2)$ pair partition. Magic shell-closure peaks derive from sharp hook-product factorization at rectangular partitions.
