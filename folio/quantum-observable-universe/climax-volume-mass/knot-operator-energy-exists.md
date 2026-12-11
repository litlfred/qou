*For any partition $\lambda \vdash k$ with $k \leq k_{\max}$ and any $q$ in the generic locus $\{q \in R : [k]_q! \neq 0 \;\forall k \leq k_{\max}\}$, the [knot operator energy](#def:knot-operator-energy) $E(\lambda, q) = |u_\lambda(q)|$ exists as an element of the absolute-value image $|R|$ of the base ring.*

**Proof.** *Here $q$ is a unit of $R$, as it is for the Hecke algebra $H_k(R,q)$, and $|\cdot| \colon R \to |R|$ is an absolute value on $R$. By the quantum hook-length formula, $d_\lambda(q) = q^{c_\lambda}\,[k]_q! \big/ \prod_{b \in \lambda} [h(b)]_q$ for an integer $c_\lambda$. Every hook length satisfies $h(b) \leq k$, and $[h(b)]_q$ divides $[k]_q!$, so, the three base rings below being fields, $[k]_q! \neq 0$ forces $[h(b)]_q \neq 0$; thus $d_\lambda(q) \in R$ is well defined and nonzero. The argument needs only divisibility: over any commutative ring $R$, if $[k]_q!$ is a unit then so is each of its divisors $[h(b)]_q$, hence so are the Schur element $\prod_{b} [h(b)]_q$ (up to the unit $q^{c_\lambda}$) and $d_\lambda(q)$; in a field, "unit" is "nonzero". Since $w_\lambda = d_\lambda^2/[k]_q!$,*
$$
  u_\lambda(q) = \frac{w_\lambda(q)}{d_\lambda(q)} - \frac{1}{[k]_q!}
  = \frac{d_\lambda(q) - 1}{[k]_q!},
$$
*which is a well-defined element of $R$ because $[k]_q!$ is invertible: the inverses in $w_\lambda/d_\lambda$ and $1/[k]_q!$ are inverses of units, and $w_\lambda/d_\lambda = d_\lambda/[k]_q!$ is the one cancellation. Hence $E(\lambda, q) = |u_\lambda(q)|$ is a well-defined element of $|R|$, uniquely determined by $\lambda$ and $q$. For the base rings of the definition:*

- *$R = \mathbb{R}$: archimedean $|\cdot|_\infty$, image $\mathbb{R}_{\geq 0}$;*
- *$R = \mathbb{Q}_p$: $p$-adic $|\cdot|_p$, image $\{p^{-n}\} \cup \{0\}$;*
- *$R = \mathbb{F}_p$: the only absolute value is the trivial one, $|x| = 1$ for $x \neq 0$, image $\{0, 1\}$. Then $E(\lambda, q)$ exists and records only whether $u_\lambda(q)$ vanishes, so it induces no energy ordering beyond that dichotomy.* $\square$
