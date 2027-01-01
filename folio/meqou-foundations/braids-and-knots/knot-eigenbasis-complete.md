Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$, with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$ and $V$ the fundamental representation over $R$, free with basis $e_+, e_-$, where $K e_\pm = q^{\pm 1} e_\pm$ and $E e_- = e_+$. Let $n \geq 1$, and let $q \in R$ be a unit such that $q^{2k} - 1$ is a unit for $1 \leq k \leq \max(n, 2)$. Over a field, of any characteristic, this holds for all $n$ when $q$ is nonzero and not a root of unity.

1. **Splitting.** For $\lambda \vdash n$ let $S_\lambda$ be the free $R$-module on the standard tableaux of shape $\lambda$, with the seminormal action of the Iwahori--Hecke algebra. These actions give an isomorphism $H_n(R, q) \cong \prod_{\lambda \vdash n} \mathrm{End}_R(S_\lambda)$.
2. **The commutant.** $H_n(R, q)$ acts on $V^{\otimes n}$ through its Temperley--Lieb quotient $H_n(R, q) \twoheadrightarrow \mathrm{TL}_n(q)$, $\sigma_i \mapsto q - e_i$, and $\mathrm{TL}_n(q) \cong \mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$.
3. **Decomposition.** As a module over $\mathrm{SU}_q(2)$ and $H_n(R, q)$,

$$
  V^{\otimes n}
   \cong 
  \bigoplus_{\lambda \vdash n}
  V_\lambda \otimes S_\lambda,
$$

where $\lambda$ ranges over the partitions of $n$ with at most two parts. For $\lambda = (\lambda_1, \lambda_2)$, $V_\lambda$ is the submodule of those $x \in V^{\otimes n}$ with $\sigma_i x = -q^{-1} x$ for $i = 1, 3, \ldots, 2\lambda_2 - 1$ and $\sigma_i x = q x$ for $i > 2 \lambda_2$.

4. **Spin.** Let $j = (\lambda_1 - \lambda_2)/2$. $V_\lambda$ is free of rank $2j + 1$, with a basis $v, Fv, \ldots, F^{2j} v$ such that $E v = 0$ and $K F^k v = q^{2j - 2k} F^k v$.
5. **Irreducibility.** Every $R$-linear endomorphism of $V_\lambda$ is the action of an element of $\mathrm{SU}_q(2)$ that acts as zero on all $V_\mu$ with $\mu \neq \lambda$. Hence the $\mathrm{SU}_q(2)$-submodules of $V_\lambda$ are the $I V_\lambda$ for the ideals $I$ of $R$, and there is no nonzero $\mathrm{SU}_q(2)$-map $V_\lambda \to V_\mu$ for $\mu \neq \lambda$. The same holds for the $S_\lambda$ over $H_n(R, q)$.

If $R$ is a field, then $H_n(R, q)$ is semisimple, the $V_\lambda$ are irreducible and pairwise non-isomorphic, and so are the $S_\lambda$.

A reading of this decomposition as a knot-type eigenbasis is given in [the knot-type tensor-tower basis remark](#rem:knot-eigenbasis-complete-reading).
