Let $R$ be a domain and let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over $R$ whose fibre $V = \tau(V_0)$ is free. Write $B = \tau(\beta_{V_0,V_0})$ for the crossing, $w = \tau(\eta)$ for the coform, $d = \epsilon \circ \pi$ for the volume form, $\delta = d \circ w$ for the loop value, and $-s^{-1}$ for the scalar by which $B$ acts on the volume quotient.

1. There is a $p \in R$ with $p^4 \neq 1$ and
$$
  (B - p)(B + s^{-1}) = 0
$$
if and only if the loop value of $V$ is :refterm[generic]{#generic-loop-value}, that is $\delta^2 \neq 4$.
2. If the loop value is generic, then there are $a, b \in R$ with
$$
  B = a \cdot \mathrm{id}_{V \otimes V} + b \cdot w \circ d, \qquad ab = 1 .
$$

So for two strands the Hecke quadratic with $p^4 \neq 1$ is a condition on one scalar. The bound on $p$ cannot be dropped for operators: if $2 \neq 0$ in $R$, $i^2 = -1$ and $\delta = 2$, then $B = i(\mathrm{id} - w \circ d)$ slides past the volume form, differs from its inverse and satisfies $B^2 = -\mathrm{id}$, a quadratic with root $p = i$, although $\delta^2 = 4$. No assumption is made on the endomorphisms of $V_0$ or of $V_0 \otimes V_0$, and the braid relation is not used. Item 2 gives the form of the braiding that the [theorem on the Kauffman crossing](#thm:kauffman-crossing) and its [two-strand companion](#thm:kauffman-fusion) assume. So over a domain, at a generic loop value, the endomorphisms of $V_0$ act on $V$ as scalars, and those of $V_0 \otimes V_0$ act as combinations of the identity and $w \circ d$.

**The condition is needed.** The axioms do not give the quadratic. In the finite model that proves [existence](#prop:quantum-observable-universe-exists), $V_0$ is a sum of two objects of opposite weight and $\delta^2 = 4$. Its crossing is chiral and has the three eigenvalues $q$, $q^{-1}$ and $-q^{-1}$, so it satisfies no quadratic relation. The parameter $q$ of that crossing is generic, but it is not a root of the loop quadratic $x^2 + \delta x + 1$.
