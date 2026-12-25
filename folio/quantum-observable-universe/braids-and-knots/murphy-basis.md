*Let $R$ be a commutative ring and $q \in R$ a unit. Let $H_n = H_n(R, q)$ be the
Iwahori–Hecke algebra of the symmetric group $\mathfrak{S}_n$: generators
$T_1, \dots, T_{n-1}$ subject to the braid relations and
$(T_i - q)(T_i + 1) = 0$, with $R$-basis $\{T_w : w \in \mathfrak{S}_n\}$. Let
$h \mapsto h^{*}$ be the $R$-linear anti-involution of $H_n$ fixing each $T_i$, so that
$T_w^{*} = T_{w^{-1}}$.*

*For a partition $\lambda \vdash n$ put $x_\lambda = \sum_{w \in \mathfrak{S}_\lambda} T_w$,
the sum over the row stabiliser of the superstandard tableau $\mathfrak{t}^\lambda$. For a
standard tableau $\mathfrak{t}$ of shape $\lambda$ let $d(\mathfrak{t})$ be the permutation
with $\mathfrak{t} = \mathfrak{t}^\lambda d(\mathfrak{t})$, and for standard
$\mathfrak{s}, \mathfrak{t}$ of shape $\lambda$ put*

$$
  m_{\mathfrak{s} \mathfrak{t}} \;=\; T_{d(\mathfrak{s})}^{*}\, x_\lambda\, T_{d(\mathfrak{t})} .
$$

*Then the Murphy elements*

$$
  \{\, m_{\mathfrak{s} \mathfrak{t}} \;:\; \lambda \vdash n,\ \ \mathfrak{s}, \mathfrak{t} \in \operatorname{Std}(\lambda) \,\}
$$

*form an $R$-basis of $H_n$ \cite{murphy1995,mathas1999}.*

Murphy found this basis \cite{murphy1992,murphy1995}; it is the cellular basis behind the
Specht modules of $H_n$, and the statement here follows Mathas's account
\cite[Prop. 3.20]{mathas1999}. No hypothesis on $R$ beyond commutativity is needed, and $q$
need only be a unit: the basis exists at roots of unity and over $\mathbb Z[q, q^{-1}]$.
