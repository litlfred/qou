Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with :refterm[recursive brane tower]{#recursive-brane-tower} $\{A_n\}_{n \geq 0}$ and :refterm[aether deformation parameter]{#aether-parameter} $q$. Given Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$ ([Yekutieli triple](#def:yekutieli-triple)) and the distributional connection $A_\infty = \sum_{n,i} c_{n,i} \alpha_{n,i}$ ([distributional connection](#rem:distributional-connection)), let $\{U_i\}$ be a good cover trivialising the tower. Assume given a central extension $1 \to \mathcal{O}_M^{\times} \to \mathcal{E} \to \mathcal{G} \to 1$ of sheaves of groups on $M$, the same at every level, and a $1$-cocycle $\gamma_{ij}$ of $\mathcal{G}$ on the cover. Assume that the transition functions $g^{(n)}_{ij} \in \mathcal{E}(U_i \cap U_j)$ lift $\gamma_{ij}$ at every level $n$, and that consecutive levels differ by the $2$-morphisms: $g^{(n+1)}_{ij} = a^{(n)}_{ij}\, g^{(n)}_{ij}$ with $a^{(n)}_{ij} \in \mathcal{O}_M^{\times}(U_i \cap U_j)$. Let $g^{(n)}_{ijk} = g_{ij}^{(n)} \cdot g_{jk}^{(n)} \cdot (g_{ik}^{(n)})^{-1}$ be the cocycle deviation at level $n$, a section over $U_i \cap U_j \cap U_k$. Then:

1. each $g^{(n)} = (g^{(n)}_{ijk})$ is a Čech $2$-cocycle with values in $\mathcal{O}_M^{\times}$, and its class in $\check{H}^2(\{U_i\}, \mathcal{O}_M^{\times})$ is the obstruction class $\kappa_n$ ([quantum characteristic classes](#def:quantum-characteristic-classes)) read on this cover, independent of the lifts chosen;
2. the deviations satisfy the *twisted $2$-cocycle condition*

```tex
\begin{equation}\label{eq:twisted-2-cocycle}
  g^{(n+1)} = \delta a^{(n)} \cdot g^{(n)},
  \qquad
  (\delta a^{(n)})_{ijk} = a_{ij}^{(n)}\, a_{jk}^{(n)}\, \bigl(a_{ik}^{(n)}\bigr)^{-1},
\end{equation}
```

where the $a_{ij}^{(n)}$ are the $2$-morphisms (quantum deformation feedback from $\mathrm{SU}_{q_n}(2)$), so the twist changes $g^{(n)}$ by a coboundary;
3. call $A_\infty$ *globally consistent* if at every level $n$ there are $\mathcal{O}_M^{\times}$-valued $1$-cochains $b^{(n)}$ on the cover such that the corrected transition functions $b^{(n)}_{ij} g^{(n)}_{ij}$ satisfy the cocycle condition on every triple overlap; then $A_\infty$ is globally consistent if and only if $\kappa_n = 0$ for every $n$, that is, if and only if each $g^{(n)}$ is a Čech coboundary.

The statements concern the chosen cover. When the cover is acyclic for $\mathcal{O}_M^{\times}$, the group $\check{H}^2(\{U_i\}, \mathcal{O}_M^{\times})$ is $H^2(M, \mathcal{O}_M^{\times})$ by Leray's comparison \cite[Ch. III, Ex. 4.11]{hartshorne-1977}, and $\kappa_n$ is a class of $M$.
