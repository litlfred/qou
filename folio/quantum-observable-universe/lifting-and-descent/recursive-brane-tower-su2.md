Continuing the [jet prolongation for SU(2)](#ex:jet-prolongation-su2), one constructs the [recursive brane tower](#def:recursive-brane-tower) for $G = \mathrm{SU}(2)$.

**Level 0.** $A_0 = \mathcal{O}(\mathrm{SU}(2))$, the coordinate ring of polynomial functions on $\mathrm{SU}(2)$. As a representation of $\mathrm{SU}(2) \times \mathrm{SU}(2)$ it decomposes by Peter–Weyl as $A_0 \cong \bigoplus_{j} V_j \otimes V_j^*$, where $V_j$ is the spin-$j$ representation of dimension $2j + 1$.

**Level 1.** $A_1 = T(A_0) = \mathrm{Sym}_{A_0}(\Omega^1_{A_0}) = A_0[\omega_1, \omega_2, \omega_3] = \mathcal{O}(T\,\mathrm{SU}(2))$, the coordinate ring of the tangent group $T\,\mathrm{SU}(2) \cong \mathrm{SU}(2) \ltimes \mathfrak{su}(2)$. The forms $\omega_a$ span a copy of $\mathfrak{su}(2)^* \cong V_1$, so $A_1 \cong A_0 \otimes \mathrm{Sym}(V_1)$ as an $A_0$-module.

**Level $n$.** By [the definition](#def:recursive-brane-tower), $A_n = \mathcal{O}(T^n G)$, the coordinate ring of the $n$-fold iterated tangent group. The tangent group of a group of dimension $d$ has dimension $2d$, so $\dim T^n\,\mathrm{SU}(2) = 3 \cdot 2^n$. Concretely, $T^n\,\mathrm{SU}(2) \cong \mathrm{SU}(2) \ltimes N_n$, where $N_n = \exp(\mathfrak{n}_n)$ is the unipotent group with Lie algebra $\mathfrak{n}_n = \mathfrak{su}(2) \otimes \mathfrak{m}_n$ (abelian only for $n = 1$) and $\mathfrak{m}_n$ is the maximal ideal of $\mathbb{R}[\varepsilon_1, \dots, \varepsilon_n]/(\varepsilon_1^2, \dots, \varepsilon_n^2)$. Hence
$$
  A_n \cong A_0 \otimes \mathrm{Sym}\bigl(V_1^{\oplus (2^n - 1)}\bigr)
$$
as an $A_0$-module: $A_{n+1}$ adjoins to $A_n$ one new coordinate for each of the $3 \cdot 2^n$ coordinates of $T^n\,\mathrm{SU}(2)$. These are iterated tangent groups, not first-order jets: the first-order jet $J^1(A_n) = A_n \oplus \Omega^1_{A_n}$ is only the part of $A_{n+1}$ of degree at most $1$ in the new coordinates.

**No stabilisation.** The dimension $3 \cdot 2^n$ of $T^n\,\mathrm{SU}(2)$ doubles at each level, so the embeddings $\ell_{n+1}$ are never isomorphisms and the tower does not stabilise.

**The tower.** The complete brane tower for $\mathrm{SU}(2)$ is
$$
  A_0 \hookrightarrow A_1 \hookrightarrow A_2 \hookrightarrow \cdots ,
$$
where each embedding $\ell_{n+1}$ is pullback along the projection $T^{n+1} G \to T^n G$, and each augmentation $r_{n+1}$ is pullback along the zero section.
