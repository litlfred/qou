*Let $R$ be a commutative ring and $\zeta \in R$ with $1 + \zeta + \zeta^2 + \dots + \zeta^6 = 0$. Put $\delta = 1 + 2(\zeta + \zeta^2 + \zeta^4)$ and suppose $\varepsilon \in R$ satisfies $\delta\varepsilon = 1$. On $R^3$ let*

$$
  T = \mathrm{diag}(\zeta^2, \zeta, \zeta^4),
  \qquad
  \tilde S = \bigl(\zeta^{3ab} - \zeta^{-3ab}\bigr)_{a, b \in \{1, 2, 3\}},
  \qquad
  S = \varepsilon \tilde S.
$$

1. *$\delta^2 = -7$, and $S^2 = 1$, $T^7 = 1$, $(ST)^3 = 1$, $(ST^4)^4 = 1$.*
2. *$\sigma_1 \mapsto T$, $\sigma_2 \mapsto STS$ satisfies the braid relation of $B_3$, and $\sigma_1^7 \mapsto 1$.*
3. *$\bigl((\zeta^2 + \zeta + \zeta^4) - (\zeta^6 + \zeta^5 + \zeta^3)\bigr)^2 = -7$. Hence, if $7 \neq 0$ in $R$, the traces of $T$ and $T^{-1}$ differ.*
4. *If $R$ is a domain with $7 \neq 0$, every additive, $R$-homogeneous map $R^3 \to R^3$ that commutes with $T$ and $\tilde S$ is a scalar.*

Part 1 is `delta_sq` and `psl27_relations`, part 2 is `braid_rep_level_seven`, part 3 is `trace_T_sub_trace_T_inv_sq` and `trace_T_ne_trace_T_inv`, and part 4 is `commutant_scalar`.

By the Coxeter–Moser presentation (cited), the four relations of part 1 define $\mathrm{PSL}(2,7)$, so $S$ and $T$ give a three-dimensional representation of a quotient of that group. This supplies explicit data at the conductor of [the conductor proposition](#prop:primitive-braid-rep-conductor-seven): $T^7 = 1$ and $T$ is the image of $\sigma_1$. The twists $\zeta^2, \zeta, \zeta^4$ are $\zeta^{2a^2}$ for $a = 1, 2, 3$. Conductor $7$ is the conductor of the level-five case of [the rank-three proposition](#prop:integer-spin-rank-three-levels), the flavour level.

> **Scope.** The existence of $\zeta$ and $\varepsilon$ is a hypothesis. The module does not construct a ring that has them. That the four relations present $\mathrm{PSL}(2,7)$ (Coxeter and Moser), and that the image is all of $\mathrm{PSL}(2,7)$ rather than a proper quotient, are cited, not formalised. So is the congruence property of modular categories (Ng and Schauenburg), which is the reason to look for $\mathrm{SL}(2,\mathbb{Z})$ data at all. The identification of this $S, T$ pair with the rank-three modular category at level five [@rowell-stong-wang2009] is cited. Part 3 is a statement about traces; part 4 is a statement about the commutant. Nothing here constructs a three-dimensional flavour object, and $W$ stays postulated.
