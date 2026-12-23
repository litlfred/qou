A product can move the support only where the central idempotents allow it. Inside $H_n(q)$ they allow no move at all. One level up, the idempotent of a block $\mu$ of $H_{n+1}(q)$ meets the idempotent of a block $\lambda$ of $H_n(q)$ only if $\lambda$ lies inside $\mu$, because forgetting the largest entry of a tableau of shape $\mu$ removes one corner. The photon matters only through the strands that it touches.

By [the semisimplicity criterion](#prop:hecke-semisimple-criterion), part (ii), $H_n(q)$ is the product of the matrix algebras of its seminormal representations $S_\lambda$, $\lambda \vdash n$. So it has the central idempotents $e_\lambda$, with sum $1$, and the hypothesis on $\beta_m$ says $\beta_m = e_\lambda\beta_m$.

**Case $b \leq n - 1$.** Every term of $\gamma$ lies in $H_n(q)$; the vertex term $\sigma_a\sigma_b^{-1}$ does too, because $\sigma_b^{-1} = \sigma_b - h$ with $h = q - q^{-1}$. The central idempotent $e_\lambda$ of $H_n(q)$ commutes with every element, and $\beta_m = e_\lambda \beta_m$, so $\gamma\beta_m = \gamma e_\lambda \beta_m = e_\lambda\gamma\beta_m$. Hence $\mathrm{supp}(\gamma\beta_m) \subseteq \{\lambda\}$.

**Case $b = n$.** All four terms lie in $H_{n+1}(q) \supset H_n(q)$. Let $e_\mu$, $\mu \vdash n + 1$, be the central idempotents of $H_{n+1}(q)$. The simple module $S_\mu$ of $H_{n+1}(q)$ has the seminormal basis of standard tableaux of shape $\mu$. The generators of $H_n(q)$ do not move the box that contains $n + 1$, and their matrix entries depend only on the contents of the other boxes. So the tableaux in which this box is a given corner of $\mu$ span a copy of the module of $H_n(q)$ on the remaining shape. Hence $S_\mu$, restricted to $H_n(q)$, is the sum of the $S_\nu$ with $\nu \subset \mu$, $\nu \vdash n$, and $e_\mu e_\lambda = 0$ unless $\mu \supset \lambda$. For any $x \in H_{n+1}(q)$,

$$
  e_\mu\, x\, \beta_m \;=\; x\, e_\mu\, e_\lambda\, \beta_m ,
$$

since $e_\mu$ is central. So $e_\mu \gamma \beta_m = 0$ unless $\mu \supset \lambda$. The partitions $\mu \vdash n + 1$ with $\mu \supset \lambda$ are $(\lambda_1 + 1, \lambda_2)$, $(\lambda_1, \lambda_2 + 1)$ when $\lambda_2 < \lambda_1$, and $(\lambda_1, \lambda_2, 1)$. By [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality) with $N = 2$, the blocks of $H_{n+1}(q)$ with more than two rows act by zero on $V_\square^{\otimes(n+1)}$, so the three-row component is zero there. This gives the stated containment.

**Scope.**
The proposition gives a *containment* of supports, not equality. The
actual coefficients are dictated by the weights $\varphi$ and the Hecke-algebra
6j-symbols (matrix elements of the basis change between the
seminormal basis and the inclusion basis); they are not computed
here. For the purposes of the QOU mass-formula pipeline, only the
support statement is used: it bounds the spectral spread induced by a
single photon coupling to one box.

**Relation to the volume vanishing.** The
[degree-one volume lemma](#lem:degree-one-braid-trivial-volume) says
every braid word in the support of $\gamma$ has volume $0$. The Pieri shift is the
*representation-theoretic* counterpart: it tracks how $\gamma$ moves
the Wedderburn support without itself contributing to the archimedean
volume of any word in the support of $\gamma$. $\blacksquare$
