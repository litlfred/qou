> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:sl2-adjoint-symmetric-square-decomposition](#meqou-geometry-and-mass:prop:sl2-adjoint-symmetric-square-decomposition); here we record its Standard Model reading.

*Let $G = \mathrm{Aut}^{\otimes}(\tau) \cong \mathrm{SU}(2)$ be the gauge group of [the emergence theorem](#meqou-foundations:thm:su2-emergence), with simple objects $V_j$ labelled by [spin](#meqou-foundations:prop:spin-labels) and adjoint $V_1 \cong \mathrm{Ad}(A)$. Then*

$$
  \mathrm{Sym}^2(V_1) \;\cong\; V_0 \oplus V_2,
  \qquad
  \dim:\; 6 = 1 + 5 ,
$$

*so the traceless part $\mathrm{Sym}^2(V_1) \ominus V_0$ is the single simple object $V_2$, of spin $2$ and dimension $5$.*

**Proof.** By the [Clebsch–Gordan decomposition](#meqou-foundations:prop:su2-clebsch-gordan), $V_1 \otimes V_1 \cong V_0 \oplus V_1 \oplus V_2$, with $V_0$ and $V_2$ in $\mathrm{Sym}^2(V_1)$ and $V_1$ in $\Lambda^2(V_1)$. The summand $V_0$ is spanned by the invariant symmetric form on $V_1$, and removing it leaves $V_2$. Its dimension is $2 \cdot 2 + 1 = 5$, the [spin-$2$ entry](#meqou-foundations:ex:spin-labels-su2) of the dimension table, and $1 + 5 = 6 = \binom{4}{2}$. $\square$
