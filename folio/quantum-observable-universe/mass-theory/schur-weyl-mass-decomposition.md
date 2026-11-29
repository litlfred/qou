*The Markov trace of the :refterm[atomic braid]{#atomic-braid} $\mathcal{A} \in H_{3A}(q)$ decomposes over partitions $\lambda \vdash 3A$ as:*

$$
  \mathrm{tr}_M(\mathcal{A})
  \;=\;
  \sum_{\lambda \,\vdash\, 3A}
    \frac{s_\lambda(\mathbf{q})}{H_q(\lambda)}
    \cdot
    \chi^\lambda(\mathcal{A})
  \;=\;
  \sum_{\lambda \,\vdash\, 3A} w_\lambda(q)\, \mathrm{tr}_\lambda,
$$

*where $s_\lambda$ is the Schur function, $H_q(\lambda)$ is the $q$-hook product, and $\chi^\lambda$ is the Specht-module character.*

For a single nucleon ($A=1$), the $H_3(q)$ partitions $\{(3), (2,1), (1,1,1)\}$ correspond to the symmetric, standard, and antisymmetric Wedderburn blocks. The $w_\lambda$ weights recover the three-parameter Wedderburn mass formula precisely.

The additive-Wedderburn approximation sums the $A=1$ weights over each generator of the $A$-nucleon braid. This approximation discards all partitions with rows longer than 3, corresponding to inter-nucleon entanglement. For light atoms, the discarded weights remain negligible. For $A \ge 6$, the excluded boundary partitions $\lambda = (3A-1, 1)$ and pair partitions $\lambda = (3A-2, 2)$ accumulate massive $q$-hook products, causing the observed $5\%$--$20\%$ binding-energy drift in the approximation.

Schur-Weyl duality isolates the physical origin of each correction into specific partition geometries. The base volume derives from the symmetric partition $(3A)$. The surface correction derives from the boundary partition $(3A-1, 1)$. The pair-crossing interaction derives from the $(3A-2, 2)$ pair partition. Magic shell-closure peaks derive from sharp hook-product factorization at rectangular partitions.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It applies $q$-deformation identities over an abstract coefficient ring and specializes them to real-valued physical observables at $q_0$.
