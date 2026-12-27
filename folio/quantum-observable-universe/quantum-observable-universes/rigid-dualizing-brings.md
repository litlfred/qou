Let $k$ be a field, $q \in k^\times$ and $A = \mathcal{O}_q(\mathrm{SU}(2))$. Let $\nu$ be the automorphism $(\alpha, \beta, \gamma, \delta) \mapsto (q^2\alpha, \beta, \gamma, q^{-2}\delta)$, and let $\omega$ be the bimodule $A$ with right action twisted by $\nu^{-1}$. The complex $\omega[3]$, which is $\omega$ in degree $-3$, is a :refterm[rigid dualizing complex]{#rigid-dualizing-complex} for $A$ by [this theorem](#thm:rigid-dualizing-examples). One looks at what [the theorem on $\mathcal{O}_q(\mathrm{SU}(2))$](#thm:rigid-dualizing-oq-su2) says in small cases.

**The top group for $N = A$.** Item 4 of that theorem gives
$$
\mathrm{Ext}^3_{A^e}(A, A) \cong A \big/ \langle\, u\,x - x\,\nu(u) \,\rangle .
$$
For $x = 1$ and $u = \alpha$ the relation is $(1 - q^2)\alpha = 0$. So if $q^2 \neq 1$, the class of $\alpha$ is zero, and the class of $\delta$ is zero for the same reason. For $u = \beta$ and $x = \alpha$ the relation is $(1 - q)\beta\alpha = 0$, so for $q \neq 1$ the class of $\beta\alpha$ is zero too.

**The commutative case.** For $q = 1$ the algebra is the coordinate ring of $\mathrm{SL}_2$ and $\nu$ is the identity. Then $\omega = A$ with its usual bimodule structure and $\omega[3] = A[3]$. This agrees with geometry: $\mathrm{SL}_2$ is a smooth variety of dimension $3$, and a left-invariant volume form trivializes its canonical bundle. In this case $\mathrm{Ext}^3_{A^e}(A, A) = A$.

**Twist and inverse.** The bimodule in item 3 of that theorem is $\mathrm{Ext}^3_{A^e}(A, A^e) = A$ with the action $v \cdot x \cdot u = v\,x\,\nu(u)$. It is twisted by $\nu$, and $\omega$ is twisted by $\nu^{-1}$. So $R\mathrm{Hom}_{A^e}(A, A^e)$ is the inverse of $\omega[3]$ for the tensor product over $A$, and the bimodules of the two are isomorphic only when $\nu^2$ is an inner automorphism.
