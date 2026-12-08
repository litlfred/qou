**Proof.** The map $\varphi$ turns an element into the functional "pair with it". Non-degeneracy makes that assignment injective, finite dimension makes it onto, and the bimodule property comes down to one move: symmetry of $\lambda$ lets the factor on the far left of a product be carried round to the far right.

*Linear isomorphism.* The pairing $\langle a, b \rangle_F = \lambda(ab)$ is $k$-bilinear, so $\varphi(a) = \lambda(a\,\cdot\,)$ is a linear map $A \to A^*$. Non-degeneracy says that $\lambda(ab) = 0$ for all $b$ only when $a = 0$, which is injectivity of $\varphi$. Since $A$ is finite-dimensional, $\dim_k A^* = \dim_k A$, and an injective linear map between spaces of the same finite dimension is an isomorphism.

*Bimodule map.* Fix $x, a, y \in A$ and test both sides on $b \in A$. By definition of $\varphi$ and of the bimodule structure on $A^*$,
$$
\varphi(x\,a\,y)(b) = \lambda(x\,a\,y\,b), \qquad \bigl(x \cdot \varphi(a) \cdot y\bigr)(b) = \varphi(a)(y\,b\,x) = \lambda(a\,y\,b\,x).
$$
The two products differ only in where $x$ sits. Grouping $x\,a\,y\,b = x \cdot (a\,y\,b)$ and applying symmetry $\lambda(uv) = \lambda(vu)$ with $u = x$, $v = a\,y\,b$ moves $x$ to the end, giving $\lambda(a\,y\,b\,x)$. So the two functionals agree on every $b$, and $\varphi(x\,a\,y) = x \cdot \varphi(a) \cdot y$.

This is the only place symmetry is used. Without it, $\lambda(ab) = \lambda(b\,\nu(a))$ for the Nakayama automorphism $\nu$, and the same computation moves $x$ to the end only at the cost of replacing it by $\nu(x)$: $\varphi(x\,a)(b) = \varphi(a)(b\,\nu(x))$, so $\varphi$ intertwines the left action on $A$ with a twisted action on $A^*$.

In Lean, the linear isomorphism is `selfDual` (Mathlib's passage from a non-degenerate bilinear form on a finite-dimensional space to its dual), the bimodule identity is `selfDual_bimodule`, proved by the reassociation and the single use of symmetry above, and the twisted form is `selfDual_nakayama`. $\square$
