Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_{\mathrm f} \in \mathbf{C}$, let $V = \tau(V_{\mathrm f})$ be free with basis $e_0, e_1$, and let $q, r \in R^\times$. Suppose that $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}}) = r\,c_q$, where
$$
  c_q(e_i \otimes e_i) = q\, e_i \otimes e_i, \qquad c_q(e_0 \otimes e_1) = e_1 \otimes e_0, \qquad c_q(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1})\, e_1 \otimes e_0 ,
$$
and that $q^2 - 1$ is not a zero divisor.

1. For every $f \in \operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$ there is exactly one $s \in R$ with $\tau(f) = s \cdot \mathrm{id}_V$.
2. If $\mathbf{C}$ and $\tau$ are $R$-linear and $\tau$ is injective on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$, then for every $f \in \operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$ there is exactly one $s \in R$ with $f = s \cdot \mathrm{id}_{V_{\mathrm f}}$. So
$$
  \operatorname{End}_{\mathbf{C}}(V_{\mathrm f}) = R \cdot \mathrm{id}_{V_{\mathrm f}} \cong R .
$$

This is the former named choice N68: the [fundamental object](#def:fundamental-object) $V_{\mathrm f}$ of a [quantum observable universe](#def:quantum-observable-universe) is simple when its braiding is a multiple of $c_q$.

**What it says.** A non-scalar idempotent $p \in \operatorname{End}(V_{\mathrm f})$ would split $V_{\mathrm f} = pV_{\mathrm f} \oplus (1-p)V_{\mathrm f}$ into two sectors, so $V_{\mathrm f}$ would be a composite. The fundamental object has no such internal parts: it is elementary in the sense of Wigner, for whom an elementary system is an irreducible representation \cite{wigner1939}. When $\epsilon$ identifies $V_{\mathrm f}$ with its dual, morphisms $V_{\mathrm f} \otimes V_{\mathrm f} \to \varnothing$ correspond to endomorphisms of $V_{\mathrm f}$, and item 2 says that every such pairing is $s\,\epsilon$ for some $s \in R$: there is one volume form on $V_{\mathrm f}$, up to a scalar.

**What it needs.** The definition of a fundamental object alone does not imply it: $V_{\mathrm f} \oplus V_{\mathrm f}$ with the block-diagonal volume form satisfies that definition and has a matrix algebra of endomorphisms. The axioms of a quantum observable universe other than N1 do not imply it either. In the [weight model](#prop:weight-model), which satisfies all of these, $V_{\mathrm f}$ is the sum of two objects of opposite weight, the braiding exchanges the weight vectors up to powers of $q$, and the projections onto the two summands are endomorphisms. N1 excludes this model. Whether N1 together with the other axioms gives simplicity is not settled here. What excludes this is the term $(q - q^{-1})\, e_1 \otimes e_0$ of $c_q$. The injectivity of $\tau$ in item 2 cannot be dropped: with $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f}) = R[x]/(x^2)$ and $\tau(x) = 0$ the conditions on the transcribed model hold. It follows from injectivity of $\tau$ on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f} \otimes V_{\mathrm f})$, the hypothesis of the [fusion rule](#thm:fusion-from-simple-fundamental-object), when $V_{\mathrm f}$ has a cup $\eta$ and a cap $\epsilon$ that satisfy the snake identity $(\epsilon \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \eta) = \mathrm{id}$: the round trip
$$
  h \;\longmapsto\; (\epsilon \otimes \mathrm{id}) \circ (\mathrm{id} \otimes h) \circ (\mathrm{id} \otimes \eta)
$$
takes $\mathrm{id} \otimes f$ back to $f$, so $f \mapsto \mathrm{id} \otimes f$ is injective.
