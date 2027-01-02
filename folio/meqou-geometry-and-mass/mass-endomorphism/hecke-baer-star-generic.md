*Let $R$ be a field of characteristic $0$ with an involutive field automorphism $c \mapsto \bar c$, and let $q \in R$ satisfy $\bar q = q^{-1}$. Equip $H_n(q)$ with the antilinear anti-involution $* \colon \sigma_i \mapsto \sigma_i^{-1}$ (so $(xy)^* = y^* x^*$ and $(cx)^* = \bar c\, x^*$), the anti-involution form of the :refterm[bar involution]{#meqou-foundations:bar-involution}. Assume:*

- *(P) the involution is proper: $x^* x = 0$ implies $x = 0$;*
- *(S) $H_n(q)$ is semisimple, which holds when $q$ is generic, that is $[k]_q \neq 0$ for $k = 2, \ldots, n$.*

*Then $H_n(q)$ is a Baer-*-ring: the right annihilator of any subset is $pH_n(q)$ for a projection $p$ (a self-adjoint idempotent), and likewise the left annihilator is $H_n(q)p'$ for a projection $p'$.*

**Validity of hypothesis (S)**

In characteristic $0$, $H_n(q)$ is semisimple exactly when $[k]_q \neq 0$ for all $k \in \{2, 3, \ldots, n\}$, by the [semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion), where $[k]_q := (q^k - q^{-k}) / (q - q^{-1})$ is the symmetric quantum integer. The values of $q$ where (S) fails are therefore

$$
  \bigl\{\, q \in \overline{\mathbb{Q}}^\times \,:\,
      q \text{ a root of unity},\ q^2 \neq 1,\ \mathrm{ord}(q^2) \leq n \,\bigr\}.
$$

Indeed $[k]_q = 0$ if and only if $q^{2k} = 1$ and $q^2 \neq 1$; for such $q$ the order $m = \mathrm{ord}(q^2)$ divides $k$ and satisfies $2 \leq m \leq k$, and conversely $[m]_q = 0$ for $m = \mathrm{ord}(q^2)$ whenever $2 \leq m$. At $q = \pm 1$ one has $[k]_q = (\pm 1)^{k-1} k \neq 0$, so $H_n(\pm 1)$ is semisimple. The locus contains odd-order roots of unity, for example $q = \zeta_3$ for $n \geq 3$, since $\zeta_3^2$ has order $3$.
