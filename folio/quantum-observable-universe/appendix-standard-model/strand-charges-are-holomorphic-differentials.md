*Let $R$ be a commutative ring in which $30$ is a unit, and let $\iota \in R$ satisfy $\iota^2 = -1$, for instance $R = \mathbb{C}$. Let $S_5$ act on the charge vectors $y \in R^5$ with $\sum_i y_i = 0$ by permuting the five strands. This is the standard representation $[4,1]$, with character $\chi_{[4,1]}(g) = \#\{i : g(i) = i\} - 1$, and $[2,1,1,1] = [4,1] \otimes \operatorname{sgn}$. Let $H^1(B;R)$ be the first cohomology of :refterm[Bring's surface]{#brings-surface}, computed from the cells of [the Bring map](#lem:bring-map-euler-characteristic), and let $c^*$ be the action on it of the orientation-reversing symmetry of the map, right multiplication of the darts by $(2\,4)$. Let $J$ be an endomorphism of $H^1(B;R)$ that commutes with $S_5$, with $J^2 = -1$ and $c^*J = -Jc^*$. Then:*

1. *$H^1(B;R)$ is the direct sum of the eigenspaces $\ker(J - \iota)$ and $\ker(J + \iota)$, and $c^*$ exchanges them.*
2. *Each of the two eigenspaces is isomorphic, as an $S_5$-module, to the traceless charge vectors with the action $g \cdot y = \operatorname{sgn}(g)\, y \circ g^{-1}$, that is to $[2,1,1,1]$.*
3. *For $R = \mathbb{C}$ and $J$ the Hodge star of the complex structure of Bring's surface, the two eigenspaces are the space $H^0(B,K)$ of holomorphic differentials and its complex conjugate. The space $H^0(B, K) \cong [4,1] \otimes \operatorname{sgn}$ is the traceless strand charge space twisted by the sign character.*
4. *The only $4$-dimensional irreducibles of $S_5$ over $\mathbb{C}$ are $[4,1]$ and $[2,1,1,1]$. If the traceless charges on $n$ strands have the dimension of $H^0(B,K)$, then $n - 1 = 4$, so $n = 5$.*

*Proof.* **Item 1.** Since $30$ is a unit, so is $2$. For $x \in H^1(B;R)$ write

$$
x = \tfrac12\,(x - \iota Jx) + \tfrac12\,(x + \iota Jx).
$$

From $J^2 = -1$ and $\iota^2 = -1$, $J(x - \iota J x) = Jx + \iota x = \iota\,(x - \iota J x)$, so the first summand lies in $\ker(J - \iota)$, and in the same way the second lies in $\ker(J + \iota)$. If $x$ lies in both, then $2\iota x = 0$, and $2\iota$ is a unit, so $x = 0$. If $Jx = \iota x$ then $J c^* x = -c^* J x = -\iota\, c^* x$, so $c^*$ carries one eigenspace into the other, and it is its own inverse.

**Item 2.** The point is that $H^1$ is two copies of one module, and $J$ mixes the copies like a rotation; an eigenvector is then determined by its part in the first copy. In detail, [the periods over eight explicit cycles](ckm-fibre-is-h1-multiplicity-plane.md) identify $H^1(B;R)$ with pairs $(u, v)$ of vectors in $[2,1,1,1]$, compatibly with $S_5$, and the coordinates can be chosen so that $J(u,v) = (-v, u)$. For $c = \pm\iota$ the equation $J(u,v) = c\,(u,v)$ says $v = -cu$ and $u = cv$, and the second follows from the first because $c^2 = -1$. So $(u, v) \mapsto u$ is an isomorphism from $\ker(J - c)$ to $[2,1,1,1]$, and it commutes with $S_5$ because $S_5$ acts on $u$ and $v$ separately.

The representation in the period coordinates is the one on charge vectors: a traceless $y$ is determined by $y_0, \dots, y_3$, with $y_4 = -(y_0 + \dots + y_3)$, and in these coordinates the relabelling $y \mapsto y \circ g^{-1}$ has the matrix entries $[g(k) = i] - [g(4) = i]$, which are those of $[4,1]$ in the basis $e_k - e_4$. The cycles carry the additional factor $\operatorname{sgn}(g)$.

**Item 3.** The Hodge star of a compact Riemann surface acts on the harmonic $1$-forms, which represent $H^1$. It has square $-1$, commutes with holomorphic automorphisms and anticommutes with antiholomorphic ones, and its two eigenspaces on complex harmonic forms are the holomorphic differentials and their conjugates \cite{farkas-kra1992}. On Bring's surface the holomorphic automorphisms are $S_5$ and $c$ is antiholomorphic, so items 1 and 2 apply. That $H^0(B,K)$ is $[4,1] \otimes \operatorname{sgn}$ also has a direct proof, without the Hodge star: a traceless $y$ goes to the differential $\omega_y$ of the linear form $\sum y_i x_i$ in the coordinates of the curve, and $g$ sends $\omega_y$ to $\operatorname{sgn}(g)\,\omega_{y \circ g^{-1}}$ ([the holomorphic differentials of Bring's surface](#prop:bring-holomorphic-differentials)).

**Item 4.** The dimensions of the seven irreducibles are $1, 1, 4, 4, 5, 5, 6$, and $\dim [2,1,1,1] = 4$ gives $n - 1 = 4$. $\square$

**What is cited.** The first two items are proved from the finite map. The representation on $H^0(B,K)$ in item 3 is proved on the Riemann surface itself. The sentence about the Hodge star of a compact Riemann surface is cited. It is used only to identify the two eigenspaces with $H^0(B,K)$ and its conjugate.

**Scope.** This shows that the two $S_5$-modules agree up to the sign character. It does not show that relabelling strands *is* an automorphism of Bring's surface. It also does not identify the sign twist with the open hypercharge sign of [the chirality--hypercharge sign proposition](chirality-sign-is-hypercharge-sign.md): the twist is the sign of a strand permutation, and the open sign is which parity of strand subsets is matter. It replaces the bare hypothesis $n - 1 = g$ in [the Bring strand-count proposition](strand-count-from-bring.md) with a statement about the $S_5$-module.
