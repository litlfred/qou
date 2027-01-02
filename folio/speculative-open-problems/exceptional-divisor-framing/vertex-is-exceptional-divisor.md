*This remark records a reading of the model, not a derived statement.*

Let $\mathcal{S}$ be the [state bundle](#meqou-foundations:ex:c-quantum-universe) of a QOU, and let

$$
  \mathcal{S}_p = \pi^{-1}(p) \cong \mathbb{P}^1(\mathbb{C})
$$

be the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor} at a :refterm[brane]{#meqou-annexes:brane} point $p$, with $\mathcal{R}_p$ the :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle} over $\mathcal{S}_p$.

1. **Localisation.** Every Hecke generator $\sigma_i \in H_n(R, q)$ acting on $V^{\otimes n}$ factors through the fibre functor restricted to $\mathcal{S}_p$. The :refterm[vertex operator]{#meqou-foundations:vertex-operator} $\sigma_i \colon V^{\otimes n} \to V^{\otimes n}$ is supported entirely on $\mathcal{S}_p$ and acts as the identity on the base algebra $A_0$.
2. **Confinement.** Every Skein resolution is evaluated within the Reeb bundle $\mathcal{R}_p$. The braid word $\beta \in B_n$ evaluates as a Markov trace over $\mathcal{R}_p$, projecting to $A_0$ via the blow-down map.

**Why it is a reading.** The term "supported on $\mathcal{S}_p$" has no precise definition, so the two items can be neither proved nor refuted inside the model; read abstractly, the localisation property holds for some actions on the same data and fails for others. The intended argument uses the braiding $\sigma_i = \tau_i \circ R_{i,i+1}$ ([R-matrix braiding](#meqou-foundations:rem:r-matrix-braiding)). Suppose that, under the fibre functor, $V$ is a module over $\mathcal{O}(G_q)$, read as the structure sheaf of $\mathcal{S}_p$. Then the $R$-matrix acts fibrewise and $\sigma_i$ never meets $A_0$, which is item 1. The Skein relation is the image of the Hecke relation under the Markov trace. If that trace is computed over $\mathcal{R}_p$, every Skein resolution stays in $\mathcal{R}_p$, which is item 2. Neither assumption is established.
