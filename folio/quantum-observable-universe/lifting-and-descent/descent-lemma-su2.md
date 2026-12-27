One verifies the [descent lemma](#lem:descent) at the first level of the [brane tower for SU(2)](#ex:recursive-brane-tower-su2), on the infinitesimal symmetries of $A_1 = \mathcal{O}(T\,\mathrm{SU}(2))$ described in [the descent projection for SU(2)](#ex:descent-involution-su2).

**The descent map.** For a linear endomorphism $\varphi$ of $A_1$, descent is $\mathfrak{d}_1(\varphi) = r \circ \varphi \circ \ell$: include a function on the base, apply $\varphi$, and set the fibre coordinates $\omega_a$ to $0$. On a left-invariant derivation it is $\mathfrak{d}_1(D_{(X, Y)}) = L_X$.

**Dimensions.** The domain $\mathfrak{g}_1 = \mathfrak{su}(2) \ltimes \mathfrak{su}(2)_{\mathrm{ab}}$ has dimension $6$. The codomain, the left-invariant derivations of $\mathcal{O}(\mathrm{SU}(2))$, is $\mathfrak{su}(2)$ and has dimension $3$. The kernel $\{D_{(0, Y)}\}$ has dimension $3$.

**Surjectivity.** Every $L_X$ lifts to $D_{(X, 0)}$, and $\mathfrak{d}_1(D_{(X, 0)}) = L_X$.

**Brackets.** Each $D_{(X, Y)}$ maps the subalgebra $\ell(A)$ to itself, so $D_{(X, Y)} \circ \ell = \ell \circ L_X$ and
$$
  \mathfrak{d}_1\bigl(D \circ D'\bigr) = r \circ D \circ D' \circ \ell = r \circ \ell \circ L_X \circ L_{X'} = L_X \circ L_{X'}
$$
for $D = D_{(X, Y)}$ and $D' = D_{(X', Y')}$. So $\mathfrak{d}_1$ is a homomorphism of Lie algebras on $\mathfrak{g}_1$, although $D_{(0, Y)}$ is block-diagonal only for $Y = 0$: it sends $\omega_a$ to the constant $Y_a$.

**Equivariance.** For $g \in \mathrm{SU}(2)$ let $\alpha_g$ be the conjugation by $g$ on $A$ and on $A_1$. Both $r$ and $\ell$ commute with $\alpha_g$, so
$$
  \mathfrak{d}_1(\alpha_g \circ \varphi \circ \alpha_g^{-1}) = \alpha_g \circ \mathfrak{d}_1(\varphi) \circ \alpha_g^{-1} .
$$
On $\mathfrak{g}_1$ this action is $(X, Y) \mapsto (\mathrm{Ad}_g X, \mathrm{Ad}_g Y)$, and $\mathfrak{d}_1$ is the projection to the first component.
