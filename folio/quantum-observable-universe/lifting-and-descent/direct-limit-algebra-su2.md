One describes the [direct limit algebra](#def:direct-limit-algebra) $\mathcal{A}_\infty$ for $G = \mathrm{SU}(2)$, built from the [brane tower for SU(2)](#ex:recursive-brane-tower-su2), and locates the universal enveloping algebra $U(\mathfrak{su}(2))$ inside it.

**The tower.** The levels are $A_n = \mathcal{O}(T^n\,\mathrm{SU}(2))$, with ascent $\ell \colon A_n \hookrightarrow A_{n+1}$ and restriction $r \colon A_{n+1} \to A_n$, $r \circ \ell = \mathrm{id}$. Here $\mathrm{End}$ means all linear endomorphisms. The transition maps of the endomorphism algebras are
$$
  \mathrm{End}(A_n) \hookrightarrow \mathrm{End}(A_{n+1}),
  \qquad
  \varphi \longmapsto \ell \circ \varphi \circ r .
$$
They are injective and multiplicative, because $r \circ \ell = \mathrm{id}$. They do not preserve the unit: the identity of $A_n$ goes to the idempotent $\ell \circ r \neq \mathrm{id}$. Every $A_n$ is infinite-dimensional, and so is every $\mathrm{End}(A_n)$.

**The direct limit.** Let $r_{\infty, n} \colon \bigcup_m A_m \to A_n$ set all fibre coordinates introduced after level $n$ to $0$. The class of $\varphi \in \mathrm{End}(A_n)$ acts on $\bigcup_m A_m$ by $\varphi \circ r_{\infty, n}$. So $\mathcal{A}_\infty$ is the algebra of those endomorphisms of $\bigcup_m A_m$ that factor through some level in this way. It has no unit. A unit $u$ would satisfy $u \circ r_{\infty, n} = r_{\infty, n}$ for every $n$, so it would fix every $A_m$ and be the identity, and the identity factors through no level.

**The enveloping algebra at the bottom level.** The left-invariant derivations $L_X$ of $\mathcal{O}(\mathrm{SU}(2))$, $X \in \mathfrak{su}(2)$, generate the algebra of left-invariant differential operators on $\mathrm{SU}(2)$, which is the universal enveloping algebra:
$$
  \mathcal{D}(\mathrm{SU}(2))^{\mathrm{SU}(2)}
   \cong  U(\mathfrak{su}(2))
   \cong  \mathbb{C}\langle e_1, e_2, e_3 \rangle
  \big/ \bigl(e_a e_b - e_b e_a - \textstyle\sum_c \epsilon_{abc} e_c\bigr)
  \;\subset\; \mathrm{End}(A_0).
$$
Through $\mathrm{End}(A_0) \hookrightarrow \mathcal{A}_\infty$ it is a subalgebra of $\mathcal{A}_\infty$, with unit the idempotent $r_{\infty, 0}$. The inclusion is proper already at the bottom level: multiplication by a non-constant function lies in $\mathrm{End}(A_0)$ and does not commute with left translations. A linear operator on $A_0$ is left invariant, $\Delta \circ P = (1 \otimes P) \circ \Delta$, exactly if it commutes with the left translations by $\mathrm{SU}(2)$: evaluate the first tensor factor at the points of $\mathrm{SU}(2)$, and use that a function in $A_0$ that vanishes at all of them is zero.

**Filtration.** The order of a differential operator filters $U(\mathfrak{su}(2))$. By the Poincaré–Birkhoff–Witt theorem the associated graded algebra is $\mathrm{Sym}(\mathfrak{su}(2)) \cong \mathbb{C}[x_1, x_2, x_3]$, the polynomial functions on the dual space $\mathfrak{su}(2)^*$.

**Other rings.** The tower and its limit exist for the coordinate algebra of $\mathrm{SL}_2$ over every non-zero commutative ring, with the same transition maps, and the limit has no left unit and no right unit. When every positive integer is a unit, the ordered monomials in the left-invariant derivations are a basis of the left-invariant differential operators, and the order is the degree. The generators $e_a$ need in addition a square root $i$ of $-1$. They are the left-invariant derivations of $-\tfrac{i}{2}\sigma_a$.
