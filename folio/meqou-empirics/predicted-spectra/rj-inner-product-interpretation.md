The Rosso--Jones inner product $\langle -, - \rangle_{\mathrm{RJ}}$ ([canonical inner product](#meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form)) is the archimedean :refterm[descent]{#meqou-foundations:descent} of the categorical trace $\mathrm{tr} \colon \mathrm{End}_{\mathbf{C}}(A) \to R$ to the Iwahori--Hecke subalgebra.

The chain of identifications is:

| Level               | Object                                                                                                                                     | Role                                                                   |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------- |
| Categorical         | $\mathrm{tr} = \mathrm{ev}_A \circ (\mathrm{id}_{A^\vee} \otimes -) \circ \mathrm{coev}_A$                                                 | Integration in the action $\mathfrak{S}_q = \mathrm{tr}(\mathcal{L}_q)$ |
| Archimedean         | Markov trace $\mathrm{tr}_M$ on $H_r(q)$                                                                                                   | :refterm[Descent]{#meqou-foundations:descent} of $\mathrm{tr}$ to the Hecke algebra      |
| Representation ring | $\langle -, - \rangle_{\mathrm{RJ}} = \sum_\lambda d_\lambda(q) \cdot \mathrm{tr}_\lambda(-) \cdot \mathrm{tr}_\lambda(-)$                 | Diagonal form via Schur orthogonality                                  |
| Q-value             | $F_{\mathrm{deg2}} = \sum_\tau J(\tau) \cdot \mathrm{tr}_M(\tau \cdot \Delta_\beta) / \sum_\tau J(\tau) \cdot \mathrm{tr}_M(\Delta_\beta)$ | RJ-weighted spectral projection                                        |

The :refterm[categorical action]{#meqou-foundations:categorical-action} ([canonical action](#meqou-foundations:prop:qou-canonical-action)) integrates the Lagrangian via $\mathrm{tr}$. In the archimedean realization, this becomes the Markov trace on the Hecke algebra. The Markov trace decomposes via Schur orthogonality into quantum-dimension weights $d_\lambda(q)$. These are the Rosso--Jones weights. The shell correction $F_{\mathrm{deg2}}$ in the Q-value formula ([spectral decomposition](#meqou-standard-model:cor:spectral-decomposition-qvalue)) uses exactly this inner product to weight the degree-$2$ torus knots $\tau(2,9)$ and $\tau(3,4)$.

Schur orthogonality leaves no freedom in the weighting ([Proposition (ii)](#meqou-geometry-and-mass:prop:rosso-jones-hecke-canonical-bilinear-form)). The quantum dimensions are determined by $q$ alone.
