Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$ (equipped with a Frobenius [invariant integral](#def:quantum-universe) $\int_A$ on $A$ in item 4), with :refterm[categorical Dirac operator]{#categorical-dirac-operator} $\mathcal{D}_\nabla = q^{-1}\nabla + \hbar_q\,\iota_\xi\nabla$ in $\mathrm{End}_{\mathbf{C}}(A)$, where $\hbar_q = 1 - q^{-1}$ and $\nabla$, $\iota_\xi\nabla$ denote the endomorphism representatives of the connection and of its Reeb contraction. Write $X = \nabla$ and $Y = \iota_\xi\nabla$, and let $t \colon \mathrm{End}_{\mathbf{C}}(A) \to R$ be an $R$-linear cyclic trace, $t(UV) = t(VU)$, such as the categorical trace when $A$ is dualisable. Then:

1. **Square.** In $\mathrm{End}_{\mathbf{C}}(A)$,
   $$
     \mathcal{D}_\nabla^{2} = q^{-2}X^2 + q^{-1}\hbar_q\,(XY + YX) + \hbar_q^{2}\,Y^2 .
   $$
2. **Traced square.** In $R$,
   $$
     t(\mathcal{D}_\nabla^{2}) = q^{-2}\,t(X^2) + 2q^{-1}\hbar_q\,t(XY) + \hbar_q^{2}\,t(Y^2).
   $$
3. **Traced fourth power.** In $R$,
   $$
     t(\mathcal{D}_\nabla^{4}) = q^{-4}\,t(X^4) + 4q^{-3}\hbar_q\,t(X^3Y) + 4q^{-2}\hbar_q^{2}\,t(X^2Y^2) + 2q^{-2}\hbar_q^{2}\,t(XYXY) + 4q^{-1}\hbar_q^{3}\,t(XY^3) + \hbar_q^{4}\,t(Y^4).
   $$
4. **State coupling.** If $A$ is a finite free $R$-module, $f \colon A \to R$ is $R$-linear and $s, v \in A$, the rank-one endomorphism $a \mapsto f(s\,a)\,v$ has trace $f(s\,v)$. With $f = \int_A$, $s = S(\psi)$ and $v = \mathcal{D}_\nabla\psi$, the second summand of the :refterm[categorical Lagrangian]{#categorical-lagrangian} has trace $\int_A S(\psi)\cdot\mathcal{D}_\nabla\psi$.
5. **Weights.** $q^{-1} + \hbar_q = 1$, and the weights $q^{-2}$, $q^{-1}\hbar_q$, $\hbar_q^{2}$ lie in $\mathbb{Z}[q^{-1}]$.

The term $X^2$ is the square of the connection's representative. Reading it as the curvature $F_\nabla = \nabla \circ \nabla \colon A \to A \otimes \Omega^2(A)$ requires the representative to respect composition; this is a hypothesis on the representative and is not part of the statement.
