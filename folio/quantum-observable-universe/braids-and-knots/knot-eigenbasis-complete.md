**The splitting over a commutative ring.** Let $R$ be a commutative ring, $V$ free of rank $2$ over $R$, $n \geq 1$, and let $q \in R$ be a unit such that $q^{2k} - 1$ is a unit for $1 \leq k \leq n$. For a partition $\lambda$ of $n$ let $S_\lambda$ be the seminormal $H_n(R, q)$-module, free over $R$ on the standard tableaux of shape $\lambda$. Then $H_n(R, q) \cong \prod_{\lambda \vdash n} \mathrm{End}_R(S_\lambda)$, and

$$
  V^{\otimes n}
   \cong 
  \bigoplus_{\lambda \vdash n}
  V_\lambda \otimes S_\lambda.
$$

Here $H_n(R, q)$ acts on the factor $S_\lambda$ only, each $V_\lambda$ is an $R$-submodule of $V^{\otimes n}$ that the operators of $\mathcal{U}_q(\mathfrak{gl}_2)$ map into itself, and $V_\lambda = 0$ when $\lambda$ has more than two parts.

**Irreducibility over a field.** Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ over a field $\Bbbk$ of characteristic $0$ and $V$ the fundamental representation, and let $q$ be not a root of unity. Then $H_n(\Bbbk, q)$ is semisimple. It acts on $V^{\otimes n}$ through its Temperley--Lieb quotient, $H_n(\Bbbk, q) \twoheadrightarrow \mathrm{TL}_n(q) \cong \mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$. In the decomposition above $V_\lambda \neq 0$ exactly when $\lambda$ has at most two parts. Then $V_\lambda$ is the irreducible $\mathrm{SU}_q(2)$-module of spin $j = (\lambda_1 - \lambda_2)/2$, and $S_\lambda$ is the irreducible $H_n(\Bbbk, q)$-module labelled by $\lambda$; different $\lambda$ give non-isomorphic modules.

A reading of this decomposition as a knot-type eigenbasis is given in [the knot-type tensor-tower basis remark](#rem:knot-eigenbasis-complete-reading).
