*Let $\mathrm{tr}_M$ be the :refterm[Markov trace]{#meqou-annexes:markov-trace} on the Hecke algebras $H_n(q)$, with $\sigma_i^2 = h\,\sigma_i + 1$, $h = q - q^{-1}$, and loop value $z = q^{3}/(q^{2}+1)$. Let $x \in H_n(q)$ have coefficients in $\mathbb{Z}[h]$; for instance $x = T_w$ a :refterm[standard basis]{#meqou-foundations:su2-basis} element, or the image of a braid in $B_n$. Then:*

1. *$\mathrm{tr}_M(x)$ is a polynomial in $z$ of degree at most $n-1$ with coefficients in $\mathbb{Z}[h]$ \cite{jones1987}. Hence the cleared numerator*

$$
  N(x) \;:=\; (q^{2}+1)^{\,n-1}\,\mathrm{tr}_M(x) \;\in\; \mathbb{Z}[q^{\pm 1}].
$$

2. *$N(x)$ defines an element of the :refterm[Habiro ring]{#meqou-geometry-and-mass:habiro-ring} $\widehat{\mathbb{Z}[q]} := \varprojlim_m \mathbb{Z}[q]/((q;q)_m)$ of Kazuo Habiro \cite{habiro2004cyclotomic} (applied to unified Witten–Reshetikhin–Turaev invariants in \cite{habiro2008}), into which $\mathbb{Z}[q]$ embeds and in which $q$ is a unit. It expands cyclotomically: there are $a_m(x) \in \mathbb{Z}[q]$ with*

$$
  N(x)
  \;=\;
  \sum_{m \geq 0} a_m(x)\,(q; q)_m ,
$$

   *meaning that for every $M$ the partial sum $\sum_{m<M} a_m(x)\,(q;q)_m$ agrees with $N(x)$ modulo $(q;q)_M$.*

3. *The Markov parameter itself is **not** an element of $\widehat{\mathbb{Z}[q]}$: no element $y$ of the Habiro ring satisfies $(1+q^{2})\,y = q^{3}$. In particular $\mathrm{tr}_M(\sigma_1) = z$ is not in the Habiro ring, so the trace in general is not.*

The Habiro ring provides the algebraic layer for the cleared numerator, not for the trace: the factor $(q^{2}+1)^{-(n-1)}$ has poles at $q = \pm i$, and only after removing it does evaluation at every root of unity make sense.
