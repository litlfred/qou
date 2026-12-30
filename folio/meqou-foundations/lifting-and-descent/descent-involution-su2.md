One constructs the [descent projection](#def:descent-involution) for the first level $A_1 = T(A) = A[\omega_1, \omega_2, \omega_3]$ over $A = \mathcal{O}(\mathrm{SU}(2))$ ([jet prolongation for SU(2)](#ex:jet-prolongation-su2)) and reads it on the infinitesimal symmetries of $A_1$. The ascent $\ell \colon A \hookrightarrow A_1$ is the inclusion, and the restriction $r \colon A_1 \to A$ sends every $\omega_a$ to $0$. Here $\mathcal{O}(\mathrm{SU}(2))$ is the coordinate algebra over $\mathbb{C}$, and $\mathfrak{su}(2)$ stands for its complexification, the Lie algebra of trace-zero $2 \times 2$ matrices.

**The infinitesimal symmetries.** The full endomorphism space of $A_1$ is infinite-dimensional. Inside it lies the Lie algebra of left-invariant derivations of $A_1 = \mathcal{O}(T\,\mathrm{SU}(2))$, which is the Lie algebra of the tangent group:
$$
  \mathfrak{g}_1 = \mathrm{Lie}\bigl(T\,\mathrm{SU}(2)\bigr) = \mathfrak{su}(2) \ltimes \mathfrak{su}(2)_{\mathrm{ab}},
  \qquad
  [(X, Y), (X', Y')] = \bigl([X, X'],\; [X, Y'] - [X', Y]\bigr).
$$
It has dimension $6$: $3$ from the base and $3$ from the fibre. Let $L_X$ be the left-invariant derivation of $A$ in the direction $X \in \mathfrak{su}(2)$, and write $[e_b, e_c] = \sum_a f_{bc}^a\, e_a$. Differentiating the group law $(x, Z)(y, Z') = (xy, \mathrm{Ad}_{y^{-1}} Z + Z')$ in the second factor at the identity gives the derivation $D_{(X, Y)}$ of $A_1$:
$$
  D_{(X, Y)}(f) = L_X f \quad (f \in A),
  \qquad
  D_{(X, Y)}(\omega_a) = Y_a - \sum_{b, c} f_{bc}^a\, X_b\, \omega_c .
$$

**The projection.** Descent is the compression $\mathfrak{d}(\varphi) = r \circ \varphi \circ \ell$. Since $D_{(X, Y)}$ maps $A$ to itself by $L_X$, one has $\mathfrak{d}(D_{(X, Y)}) = L_X$. The descent projection therefore acts by
$$
  \hat{\tau}_0\bigl(D_{(X, Y)}\bigr) = \ell \circ L_X \circ r .
$$
This operator differentiates functions on the base and vanishes on every multiple of an $\omega_a$, so it is not a derivation of $A_1$ unless $X = 0$. Within $\mathfrak{g}_1$ the lift of $L_X$ is $D_{(X, 0)}$, and the corresponding projection is
$$
  p \colon \mathfrak{g}_1 \to \mathfrak{g}_1, \qquad p\bigl(D_{(X, Y)}\bigr) = D_{(X, 0)} .
$$

**Idempotence.** Both maps are idempotent, because $\mathfrak{d}(\ell \circ L_X \circ r) = L_X = \mathfrak{d}(D_{(X, 0)})$. They have the same kernel in $\mathfrak{g}_1$, the derivations $D_{(0, Y)}$, and $\hat{\tau}_0 \circ p = \hat{\tau}_0$ on $\mathfrak{g}_1$.
