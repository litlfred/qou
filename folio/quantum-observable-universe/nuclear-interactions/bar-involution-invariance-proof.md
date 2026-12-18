**Argument sketches**

Throughout, $[k]_q = (q^k - q^{-k})/(q - q^{-1})$ is the balanced quantum integer and the Plancherel weight is $w_\lambda(q) = d_q(\lambda)^2/[n]_q!$ with $d_q(\lambda) = [n]_q!\,/\prod_{x \in \lambda}[h(x)]_q$, so that
$$
  w_\lambda(q) \;=\; \frac{[n]_q!}{\prod_{x \in \lambda} [h(x)]_q^{2}}.
$$

**(1)** Plancherel-weight invariance. Replacing $q$ by $q^{-1}$ multiplies numerator and denominator of $[k]_q$ by $-1$, so $\overline{[k]_q} = [k]_{q^{-1}} = [k]_q$. The bar involution is a ring automorphism of $\mathbb{Q}(q)$, so it fixes every product and quotient of quantum integers, in particular $w_\lambda(q)$. $\square$

**(2)** Transpose-pair equality. Transposition $\lambda \mapsto \lambda^T$ is a bijection of cells that exchanges arm and leg lengths, so it preserves each hook length $h(x) = a(x) + l(x) + 1$. The hook multisets of $\lambda$ and $\lambda^T$ coincide, and the displayed formula gives $w_\lambda(q) = w_{\lambda^T}(q)$. $\square$

**(3)** Type-B-folded normal forms. **Proof sketch.** The folded operator pair produces two descendants whose normal forms are bar-conjugates, and their sum is bar-invariant. This does not show that each normal form $T_w$ is bar-invariant, which is what part (3) asserts. For the standard bar involution of $H_n(q)$, $\overline{T_w} = T_{w^{-1}}^{-1} \neq T_w$ for $w \neq 1$, so the claim can hold only for the particular normal forms the pair-production engine outputs, and an argument for it must use the conditional hypothesis of the statement, which the present argument does not.

**Worked example: $n = 3$**

The hook multisets are $\{3,2,1\}$ for $(3)$ and $(1^3)$, and $\{3,1,1\}$ for $(2,1)$, which is self-conjugate. Hence $w_{(3)} = w_{(1^3)} = [3]_q!/([3]_q[2]_q)^2 = 1/([2]_q[3]_q)$ and $w_{(2,1)} = [3]_q!/[3]_q^2 = [2]_q/[3]_q$, each visibly bar-invariant.
