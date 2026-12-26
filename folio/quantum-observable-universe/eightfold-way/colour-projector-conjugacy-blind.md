*Let $A$ be a ring and $\tau: A \to M$ any function with $\tau(xy) = \tau(yx)$ for all $x, y$. If $u^{-1} u = 1$, then $\tau(u x u^{-1}) = \tau(x)$ for every $x$ (`trace_invariant_under_unit_conjugation`).*

*On the two-dimensional $(2,1)$ block of $H_3(q)$, over a commutative ring with $q q^{-1} = 1$, let $\sigma_0, \sigma_1$ be the standard matrices (`h3_nonmonotone_conjugate_same_trace_and_two_plane`):*

1. *Over $\mathbb Z$ at $q = 1$, $\sigma_0 \sigma_1 \sigma_0^{-1} \neq \sigma_1$ as matrices.*
2. *$\operatorname{tr}(\sigma_0 \sigma_1 \sigma_0^{-1}) = \operatorname{tr}(\sigma_1)$, so the combination $(q^2 + q^{-2})\,q + \operatorname{tr}(X)$ takes the same value at both.*
3. *$\sigma_1^2 = (q - q^{-1})\sigma_1 + 1$ and $\sigma_1^3 = ((q - q^{-1})^2 + 1)\sigma_1 + (q - q^{-1}) \cdot 1$, so powers of $\sigma_1$ stay in the span of $1$ and $\sigma_1$.*

So a colour weight read off by a trace gives the same value to the conjugate $\sigma_0\sigma_1\sigma_0^{-1}$, which joins strands $1$ and $3$, as to $\sigma_1$. A projector that is meant to tell them apart cannot be a trace.

The module also treats weights obtained by inverting a Gram matrix. Let $G$ be a symmetric $3 \times 3$ matrix over a commutative ring with $G v = 0$ for some $v$. If $\langle v, b\rangle \neq 0$, then $G w = b$ has no solution. If $G w_0 = b$, then every $w_0 + t v$ is also a solution, and $\langle w_0 + tv, w_0 + tv\rangle = \langle w_0, w_0\rangle + 2t\langle w_0, v\rangle + t^2\langle v, v\rangle$ (`singular_gram_dual_affine_kernel_nonunique`). Over a strict ordered ring with $0 < \langle v, v\rangle$, the two solutions $w_0 \pm v$ do not both have norm $\langle w_0, w_0\rangle$ (`singular_gram_dual_strict_norm_drift`).

> **Scope.** The operator inequality in item 1 is checked over $\mathbb Z$ at $q = 1$, not at generic $q$. The statement excludes trace-type colour projectors; it does not construct a colour projector. The named premise structures `ColourWeightFrobeniusShadowPremise` and `ColourSu3FibreRealisationPremise` have no instance in Lean.
