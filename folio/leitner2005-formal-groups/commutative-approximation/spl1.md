We now take the time to introduce the third category under consideration, SPL1, the category of 1-geometric "skew-Poisson" laws. Essentially this is the category which consists of a commutative object, an ordered finite set of one dimensional formal group laws, and non-commutative data $\pi_<$ on this object. There will be certain conditions on $\pi_<$ whose definition we postpone until the following section.

**Definition 6.1.5.** Define by SPL1 the category whose objects consist of $(\{H_i\}_{1\le i\le n}, x = \{x_1,\dots,x_n\}, \star_1)$ where the $H_i$ are an ordered set of one-dimensional formal groups, $x_i$ is the choice of a coordinate for $H_i$, and $\star_1$ satisfies:

1. $\star_1$ is skew-Poisson on $\mathrm{Dist}(\prod_i H_i)$ relative to the ordered coordinate system $\{x_1 < \dots < x_n\}$ on $\prod H_i$ (Def. 1);
2. $\star_1$ is filtered (Def. 1);
3. $\star_1$ is strictly non-commutative (Def. 2);
4. $\star_1$ has internal symmetry with respect to $\mathrm{Dist}(H_i)$ (Def. 3);
5. $\star_1$ is strongly multiplicative in the sense of (6.2.7.1).

The morphisms of SPL1, $F\colon(\{H_i\}_{1\le i\le n}, x, \star_1)\to(\{H'_j\}_{1\le j\le n'}, x', \star'_1)$, consist of morphisms for each $i\in I$ of formal groups $F_i\colon H_i\to H'_{j_i}$ for some $j_i\in J$ such that:

1. if $i_1 < i_2$ then $j_{i_1} <' j_{i_2}$;
2. $F$ is skew-Poisson. This means that if $X = \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}$ and $X' = \{\delta_{x'^{p^r}_j} \mid 1\le j\le n',\ r\ge 0\}$, and $\tilde F$ denotes the extension of $F$ to $TX\to TX'$ and $\tilde\star_1$ (respectively $\tilde\star'_1$) denotes the extension of $\star_1$ to $TX$ (respectively $\star'_1$ to $TX'$), then $\tilde\star'_1\circ\tilde F\otimes\tilde F \overset{\mathrm{REQ}}{=} \tilde F\circ\tilde\star_1$.

> **Erratum E6.7.** The cross-references are truncated: in item 1 "(Def. 1)" is [Definition 6.2.4](#def:skew-poisson), 6.2.4.1; in item 2 "(Def. 1)" is [Definition 3.2.4](#def:first-order-conditions), 3.2.4.1; in item 3 "(Def. 2)" is 6.2.4.2 (the corrected notion, not 3.2.4.2); in item 4 "(Def. 3)" is 3.2.4.3. Item 5 refers forward to (6.2.7.1) in [Remark 6.2.7](#rem:strong-multiplicativity-descends), which is an identity on $X\times X$ only. The index sets are $\{1,\dots,n\}$ and $\{1,\dots,n'\}$, written $I$ and $J$ in the morphisms. The skew-Poisson condition is to hold modulo the ideals $I$, $I'$ of [Proposition 6.2.13](#prop:integration), which is how it is used in [Proposition 6.3.2](#prop:spl1-to-fg1). **Added 2026-12-22:** it is to hold for letters $\eta,\zeta\in X$, not for all of $TX\otimes TX$: on the free algebra $TX$ the extension of $\star_1$ depends on the order in which the two Leibniz rules are applied. The letters are all that Proposition 6.3.2 uses. Also, $\star_1$ is to be skewed ([Definition 3.2.4](#def:first-order-conditions), 3.2.4.5): $\star_1(\eta,\zeta) = 0$ for letters $\eta < \zeta$. The definition does not say this, but the bracket $\pi_<$ of a group has the property ([Proposition 6.2.5](#prop:skew-poisson-from-group)), and only the values on $\eta > \zeta$ enter the ideal $I$ and hence the integrated group.
