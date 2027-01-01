The :refterm[descent projection]{#descent-involution} $\hat{\tau}_n$ ([descent projection](#def:descent-involution)) decomposes the level-$(n{+}1)$ endomorphism algebra into a direct sum of $R$-modules:

$$
  \mathrm{End}_{\mathbf{C}}(A_{n+1})
  = 
  \mathcal{A}_{n+1}^{\mathrm{desc}}  \oplus  \mathcal{A}_{n+1}^{\mathrm{trans}},
$$

where $\mathcal{A}_{n+1}^{\mathrm{desc}} = \mathrm{im}\,\hat{\tau}_n$ is the descended subalgebra (endomorphisms that factor through level $n$) and $\mathcal{A}_{n+1}^{\mathrm{trans}} = \ker\hat{\tau}_n$ is the transient complement (genuinely new endomorphisms at level $n{+}1$). Write $\ell_n(\varphi) = \ell_n \circ \varphi \circ r_{n+1}$ for the lift of an endomorphism $\varphi$ of $A_n$ and $\mathfrak{d}_{n+1}(\psi) = r_{n+1} \circ \psi \circ \ell_n$ for the descent of an endomorphism $\psi$ of $A_{n+1}$, with $r_{n+1} \circ \ell_n = \mathrm{id}$.

1. **What comes up from level $n$.** The descended summand consists of the lifts $\ell_n(\varphi)$. It is closed under composition, $\ell_n(\varphi) \circ \ell_n(\varphi') = \ell_n(\varphi \circ \varphi')$, and a lift returns to itself after a round trip: $\mathfrak{d}_{n+1}(\ell_n(\varphi)) = \varphi$. Two lifts commute exactly when the original endomorphisms do. In particular a mode that commutes with the curvature at level $n$, a bosonic mode in the sense of the [algebraic filter](#rem:algebraic-filter), has a lift that commutes with the lift of the curvature, and a fermionic mode does not.
2. **What is new at level $n{+}1$.** The transient summand consists of the endomorphisms with $\mathfrak{d}_{n+1}(\psi) = 0$. Every $\psi$ is the sum of its descended part $\ell_n(\mathfrak{d}_{n+1}(\psi))$ and its transient part $\psi - \ell_n(\mathfrak{d}_{n+1}(\psi))$. There are nonzero transient modes unless $\ell_n$ is an isomorphism.
