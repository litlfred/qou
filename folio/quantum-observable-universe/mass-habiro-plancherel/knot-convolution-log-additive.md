Let $R$ be a commutative ring. A *convolution operator* over $R$ is a family $c = (c_N)_{N \ge 0}$ of scalars $c_N \in R$, one for each colour $N$; colour $N$ stands for the $N$-dimensional irreducible representation, so colour $1$ is the trivial one (Proposition \ref{prop:coloured-jones-q-holonomic} colours instead by the $(n+1)$-dimensional representation, so its $n$ is $N - 1$). It acts on block data $f = (f_N)_{N \ge 0}$, $f_N \in \mathrm{Mat}_N(R)$, by $(c \cdot f)_N = c_N f_N$, and two operators compose by $(c \circ c')_N = c_N c'_N$. Then $(c \circ c') \cdot f = c \cdot (c' \cdot f)$, and the action commutes with the blockwise product on both sides, $c \cdot (fg) = (c \cdot f)\, g = f\, (c \cdot g)$. If three families $J, J', J''$ satisfy $J''_N = J_N J'_N$ for every $N$, the operator with scalars $J''$ is the composite of those with scalars $J$ and $J'$.

Now let $K$ be a commutative $\mathbb{Q}$-algebra, and take the scalars in the power series ring $K[[\hbar]]$. Call an operator $c$ *unipotent* if every $c_N$ has constant term $1$, and *tangent* if every $c_N$ has constant term $0$. With $\log$ the [formal logarithm](#prop:gm-formal-logarithm) and $\exp$ the [formal exponential](#prop:gm-formal-exponential), put $(\log c)_N = \log c_N$ and $(\exp a)_N = \exp a_N$; the sum of two tangent operators is taken scalar by scalar. Then $\log c$ is tangent whenever it is defined, in particular for every unipotent $c$; $\exp a$ is unipotent for every tangent $a$; and the composite of two unipotent operators is unipotent.

1. *(Log is additive.)* If $c$ and $c'$ are unipotent, $\log(c \circ c') = \log c + \log c'$. In particular, if $J''_N = J_N J'_N$ for every $N$ and the operators with scalars $J$ and $J'$ are unipotent, then
$$
  \log J''_N \;=\; \log J_N + \log J'_N \qquad \text{for every } N .
$$
2. *(Exp and log are inverse.)* Every unipotent $c$ satisfies $\exp(\log c) = c$. Every tangent $a$ satisfies $\log(\exp a) = a$, and tangent $a$, $b$ satisfy $\exp(a + b) = \exp a \circ \exp b$. So $\exp$ and $\log$ are inverse isomorphisms between the tangent operators under addition and the unipotent operators under composition.
3. *(The figure-eight operator.)* For $q, \bar q$ in a commutative ring and $N \ge 0$ put
$$
  H_N(q, \bar q) \;=\; \sum_{m=0}^{N-1} \prod_{j=1}^{m} \bigl( q^N + \bar q^{\,N} - q^{j} - \bar q^{\,j} \bigr),
$$
Habiro's cyclotomic sum for the figure-eight knot $4_1$ \cite{habiro2000, masbaum2003}, with $\bar q$ in place of $q^{-1}$. Here $q$ is Habiro's variable, which is the square $Q = q^2$ of the variable $q$ used elsewhere in the paper. Let $c(4_1)$ be the operator with $c_0 = 1$ and $c_N = H_N(e^{\hbar}, e^{-\hbar})$ for $N \ge 1$, where $e^{\pm\hbar} = \exp(\pm\hbar) \in K[[\hbar]]$ are mutually inverse. Then $c(4_1)$ is unipotent, and hence
$$
  c(4_1) \;=\; \exp\bigl(\log c(4_1)\bigr)
$$
with no hypothesis.

Parts 1 and 2 are colour-by-colour consequences of Propositions \ref{prop:gm-formal-logarithm} and \ref{prop:gm-formal-exponential}, since operators, their composites, sums, logarithms and exponentials are all taken one colour at a time; part 3 is the new content. Part 1 is stated for any two unipotent families: the hypothesis $J''_N = J_N J'_N$ is the multiplicativity of normalised coloured Jones polynomials under connected sum, and unipotence is the property that they equal $1$ at $q = 1$. Neither property is proved here for knots in general; part 3 proves unipotence for the one family the paper defines at every colour. The colour-$0$ block $\mathrm{Mat}_0(R)$ is zero, so the convention $c_0 = 1$ changes no action. Proved alongside, at a unit $q$ of a commutative ring with $\bar q = q^{-1}$: $H_1 = 1$, $H_2 = q^2 + q^{-2} - q - q^{-1} + 1$, and when $q$ is a unit with $q^N = 1$ each factor becomes $(1 - q^{j})(1 - q^{-j})$, so $H_N(q, q^{-1}) = \sum_{m=0}^{N-1} \prod_{j=1}^{m} (1 - q^{j})(1 - q^{-j})$.
