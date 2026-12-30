Continuing the [brane tower for SU(2)](#ex:recursive-brane-tower-su2), one describes the [brane boundary](#def:brane-boundary) $\partial A_1$. Level $1$ is the first level with a restriction map to a level below, so it is the first with a boundary.

**The restriction map.** Here $A_1 = A_0[\omega_1, \omega_2, \omega_3]$ with $A_0 = \mathcal{O}(\mathrm{SU}(2))$, and $r_1 \colon A_1 \to A_0$ sends each $\omega_a$ to $0$. Its kernel is the ideal $I = (\omega_1, \omega_2, \omega_3)$ of functions on $T\,\mathrm{SU}(2)$ that vanish on the zero section.

**The boundary.** A subobject $S \hookrightarrow A_1$ belongs to $\partial A_1$ exactly when it contains a non-zero function that vanishes on the zero section:
$$
  \partial A_1 = \bigl\{ S \hookrightarrow A_1 \bigm| S \cap I \neq 0 \bigr\}.
$$

**Examples.**

- The span of $\omega_1, \omega_2, \omega_3$ and the jet object $J^1(A_0) = A_0 \oplus \Omega^1_{A_0}$ are in $\partial A_1$.
- The image $\ell_1(A_0)$ of the level below is not, because $r_1 \circ \ell_1 = \mathrm{id}$.
- The line spanned by $1 + \omega_1^2 + \omega_2^2 + \omega_3^2$, for a basis $\omega_a$ orthonormal for the invariant inner product, is not, because $r_1$ sends this function to $1$. It is a subobject because left and right translation and conjugation all fix the function.

**The subobjects outside the boundary.** If $S \notin \partial A_1$, then $r_1$ maps $S$ isomorphically onto a subobject $S_0 = r_1(S)$ of $A_0$. Writing each element of $S$ as its restriction plus an element of $I$ gives
$$
  S = \{\, \ell_1(s) + h(s) : s \in S_0 \,\}
$$
for a unique morphism $h \colon S_0 \to I$. Conversely every such graph meets $I$ only in $0$. So the subobjects outside the boundary are the graphs of morphisms from subobjects of $A_0$ to $I$.

**Other rings.** All of this holds for the coordinate algebra of $\mathrm{SL}_2$ over every non-zero commutative ring. The invariant function is $1 - \omega_0^2 - \omega_- \omega_+$, with $\omega_0, \omega_\pm$ the entries of $g^{-1} dg$. It is $1 + \omega_1^2 + \omega_2^2 + \omega_3^2$ when $2$ is a unit and $-1$ is a square. The statement on graphs holds for every set of pairs $(g, h)$ acting by left and right translation.
