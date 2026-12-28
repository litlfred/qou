Let $K$ be a field of characteristic zero and $L$ a finite-dimensional Lie algebra over $K$ with no nonzero solvable ideal. Let $H \subseteq L$ be a Cartan subalgebra over which $L$ is triangularizable, $\Phi \subset H^*$ the roots, and $P \subseteq \Phi$ a set of positive roots: every root is $\alpha$ or $-\alpha$ for exactly one $\alpha \in P$. Choose root vectors $x_\alpha \in L_\alpha$ with $\kappa(x_\alpha, x_{-\alpha}) = 1$ in the Killing form $\kappa$. Let $t_1, \ldots, t_n$ be coordinates on $H$ for a basis, $\mathcal{S}$ the localisation of $K[t_1, \ldots, t_n]$ at $\prod_{\alpha \in P} \alpha$, and $\partial_1, \ldots, \partial_n$ derivations of $\mathcal{S}$ that extend the partial derivatives. Let $M$ be any $L$-module and $h \in K$. Then the operators on $\mathcal{S} \otimes_K M$
$$
  \nabla_i = \partial_i - h \sum_{\alpha \in P} \frac{\partial_i \alpha}{\alpha}\, \bigl(x_\alpha x_{-\alpha} + x_{-\alpha} x_\alpha\bigr), \qquad 1 \le i \le n,
$$
satisfy $\nabla_i \nabla_j = \nabla_j \nabla_i$ for all $i, j$; here $x_\alpha x_{-\alpha}$ is the composite of the two actions on $M$.

For a complex simple Lie algebra and a finite-dimensional module this is
\cite[Theorem 2.2]{toledano-laredo2000}, where it is credited to Millson and Toledano Laredo;
another invariant form only rescales $h$. The field is used only to produce the root vectors:
for elements of any ring that satisfy the relations of root vectors, the same operators
commute over any torsion-free commutative ring of functions on which the roots act linearly
and are invertible, provided the $\partial_i$ commute and distinct positive roots are linearly
independent. In type $A$, over any commutative ring, the operators
$\partial_i - h \sum_{j \ne i} (z_i - z_j)^{-1} (x_{ij} x_{ji} + x_{ji} x_{ij})$ commute
whenever $\partial_i z_j = \delta_{ij}$, the $\partial_i$ commute, $h$ is central, and the
$x_{ij}$ commute with the functions and the $\partial_i$ and satisfy the relations of
$\mathfrak{gl}_n$. The invariant form in Definition \ref{def:colour-tube-casimir-monodromy} is
a constant multiple of $\kappa$, so its $\kappa_\alpha$ are one constant multiple of
$x_\alpha x_{-\alpha} + x_{-\alpha} x_\alpha$, and the flatness cited there is the case
$L = \mathfrak{sl}_3$ with $h$ rescaled.
