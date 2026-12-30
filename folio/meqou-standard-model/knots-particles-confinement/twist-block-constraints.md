*Let $R$ be a commutative ring and $A$ an $R$-algebra with central, idempotent, pairwise orthogonal block elements $e_\lambda$ ($\lambda$ in a finite set $\Lambda$) summing to $1$, and let $T \in A$ act on block $\lambda$ by a scalar, $T e_\lambda = c_\lambda e_\lambda$. For $\lambda \in \Lambda$ put*

$$
  P_\lambda(X) \;=\; \prod_{\mu \neq \lambda} (X - c_\mu),
  \qquad
  V_\lambda \;=\; \prod_{\mu \neq \lambda} (c_\lambda - c_\mu).
$$

*Then:*

1. *every polynomial $p$ in $T$ is the sum of its values on the blocks, $p(T) = \sum_\lambda p(c_\lambda)\, e_\lambda$; in particular $P_\lambda(T) = V_\lambda\, e_\lambda$;*
2. *for the weighted trace $t = \sum_\lambda y_\lambda \chi_\lambda$ of [the live-block proposition](#prop:live-blocks-audible), with $R$-linear block characters $\chi_\lambda(w) = \tau_\lambda(e_\lambda w)$,*

$$
  t\bigl(P_\lambda(T)\, w\bigr) \;=\; V_\lambda\, y_\lambda\, \chi_\lambda(w) \qquad (w \in A);
$$

3. *if $R$ is ordered and $V_\lambda y_\lambda > 0$, the [confinement](#def:confined-particle) constraint $\chi_\lambda(w) \ge 0$ holds exactly when $t(P_\lambda(T)\, w) \ge 0$; if $V_\lambda y_\lambda < 0$, exactly when $t(P_\lambda(T)\, w) \le 0$;*
4. *on $H_3(q)$, with $q$ a unit and $\sigma_i^2 = h\sigma_i + 1$, the full twist $\Delta^2 = (\sigma_0\sigma_1)^3$ acts on the $q$-antisymmetriser $e$ of [the Temperley–Lieb kernel](#prop:photons-cannot-hear-tl-kernel) by $q^{-6}$.*

**Proof.** The whole argument is that a central element with a scalar on each block can be read one block at a time. If $Tv = cv$ then $T^n v = c^n v$, so any polynomial $p$ has $p(T)v = p(c)v$. Writing $1 = \sum_\lambda e_\lambda$ and applying this to each $e_\lambda$ gives the first half of item 1. The polynomial $P_\lambda$ has a root at every $c_\mu$ with $\mu \neq \lambda$, so only the $\lambda$ term survives, with value $V_\lambda$; this is Lagrange interpolation with the denominator kept as a factor, so nothing is divided.

For item 2, substitute $P_\lambda(T) = V_\lambda e_\lambda$. The trace is $R$-linear, so $V_\lambda$ comes out, and [the live-block proposition](#prop:live-blocks-audible) (item 1 there) says the trace hears $e_\lambda w$ only through $y_\lambda \chi_\lambda(w)$. Item 3 is item 2 divided through by the sign of $V_\lambda y_\lambda$: multiplying by a positive element preserves and reflects $\ge 0$, and multiplying by a negative one reverses it. For item 4, each generator acts on $e$ by $-q^{-1}$ ([Temperley–Lieb kernel](#prop:photons-cannot-hear-tl-kernel), item 1), and $(\sigma_0\sigma_1)^3$ is a product of six generators, so it acts by $(-q^{-1})^6 = q^{-6}$. $\square$

So every confinement constraint is a sign condition on one Markov trace, taken of a polynomial in the full twist times the word; nothing else about the block is needed. The data are ribbon data: the twist scalars $c_\lambda$ come from the [ribbon twist](#meqou-foundations:prop:full-twist-twists), which gives $\Delta^2$ the scalar $\theta_D\theta_V^{-3}$ on the block of $D$, and the weights $y_\lambda$ come from the Markov trace.

On $H_3(q)$ the three blocks $(3)$, $(2,1)$, $(1,1,1)$ have twist scalars $q^6$, $1$ and $q^{-6}$ (the last is item 4). In general, for $q$ not a root of unity, the full twist acts on the block $\lambda$ of $H_n(q)$ by $q^{2c(\lambda)}$, with $c(\lambda)$ the sum of the contents of $\lambda$: as a braid it is the product of the Jucys–Murphy elements, and their eigenvalues are the $q^{2c(x)}$ for the cells $x$ of $\lambda$ ([central idempotents](#meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks)), as follows from Wenzl's seminormal representations \cite[Thm.~2.2]{wenzl1988}; that the full twist is the product of the Murphy elements is in \cite{morton-2001-skein-murphy}. The middle block has $P_{(2,1)}(X) = (X - q^6)(X - q^{-6})$ and $V_{(2,1)} = (1 - q^6)(1 - q^{-6}) = -(q^3 - q^{-3})^2$. Over an ordered field with $q > 0$ and $q \neq 1$ this is negative, and at the [two-row weights](#prop:gamma-gamma-endpoint-selection) $y_{(2,1)} > 0$. So the reading-3 constraint on the live block $(2,1)$ reads

$$
  \chi_{(2,1)}(w) \ge 0
  \quad\Longleftrightarrow\quad
  t\bigl((\Delta^2 - q^6)(\Delta^2 - q^{-6})\, w\bigr) \;\le\; 0 .
$$
