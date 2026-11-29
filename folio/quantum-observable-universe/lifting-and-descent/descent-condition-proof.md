**Proof sketch.** The twisted equation of the statement is not index-consistent: its left side $d(g^{(n)}_{ijk})$ is a Čech $3$-cochain, indexed by quadruple overlaps, while its right side is indexed by the triple $(i,j,k)$; and [cocycle deviation as a twisted Čech 2-cocycle](#lem:descent-cocycle-deviation) records only the recursion $g^{(n+1)}_{ijk} = a^{(n)}_{ij}a^{(n)}_{jk}(a^{(n)}_{ik})^{-1}g^{(n)}_{ijk}$, not a cocycle equation. The argument below therefore reduces the descent condition to the lifting criterion of \cite{yekutieli2010} and does not derive the displayed equation.

Let $\{U_i\}$ be a good cover trivialising the tower. On $U_i \cap U_j$ the gauge transition function $g_{ij}^{(n)}$ patches the connection $A_n$:

$$
  A_n|_{U_j} =  g_{ij}^{(n)} \cdot A_n|_{U_i} \cdot
  (g_{ij}^{(n)})^{-1} + (g_{ij}^{(n)})^{-1} dg_{ij}^{(n)}.
$$

On a triple overlap $U_i \cap U_j \cap U_k$, the ordinary cocycle condition $g_{ij}^{(n)} \cdot g_{jk}^{(n)} = g_{ik}^{(n)}$ holds if and only if the connection $A_n$ is globally well-defined at level $n$ without twists. Passing from level $n$ to $n{+}1$ via the central extension $\mathfrak{G}_{n+1} \to \mathfrak{G}_n$ introduces the $2$-morphism twist.

By [cocycle deviation as a twisted Čech 2-cocycle](#lem:descent-cocycle-deviation), the cocycle deviation at level $n+1$ differs from that at level $n$ by the Čech coboundary $a^{(n)}_{ij}a^{(n)}_{jk}(a^{(n)}_{ik})^{-1}$ of the lift data; for a central extension by $\mathcal{O}_M^{\times}$ the standard argument for lifting transition functions shows that the deviation $g^{(n)}_{ijk}$ is a Čech $2$-cocycle with values in $\mathcal{O}_M^{\times}$, and its class in $H^2(M, \mathcal{O}_M^{\times})$ is independent of the lift data. This is exactly the obstruction class $\kappa_n$ of [quantum characteristic classes](#def:quantum-characteristic-classes). It vanishes if and only if the cocycle deviation at level $n$ can be absorbed by the $2$-morphism data, meaning the lift from $\mathfrak{G}_n$ to $\mathfrak{G}_{n+1}$ is unobstructed.

By \cite{yekutieli2010}, this is equivalent to the vanishing of the obstruction class, completing the lifting criterion ([Yekutieli lifting](#prop:yekutieli-lifting)). $\square$
