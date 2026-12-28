Let $A$ be a commutative algebra over a commutative ring $R$, of any rank, and let $B$ be a level above it in the [recursive brane tower](#def:recursive-brane-tower): a commutative $A$-algebra with an $A$-algebra map $r \colon B \to A$. Write $I = \ker r$ for the new part. A cycle $\varrho \in B$ is the sum of its *descended part* $r(\varrho)$, lifted to $B$, and its *transient part* $\varrho - r(\varrho) \in I$.

Suppose that $B$ is free over $A$ on a basis $(e_s)$ with degrees, and that multiplication by an element of $I$ raises the degree. Two cases occur in the tower:

- the full level $B = \mathrm{Sym}_A(\Omega)$ with $\Omega$ free over $A$, on the monomials in a basis of $\Omega$;
- the level cut at first order, $B = A \oplus \Omega$ with $\Omega^2 = 0$, on $1$ and a basis of $\Omega$.

For $x \in B$ let $x_{ss} \in A$ be the coefficient of $e_s$ in $x\,e_s$, the diagonal entry of left multiplication by $x$. Let $J \colon B \to R$ be a linear form and $u \in B$, so that $\varrho \mapsto J(u\varrho)$ is the [mass](#def:mass-identity) with density $u$ when $J$ is a Frobenius form on $B$.

1. **The mass splits as a value.** *If the transient part of $\varrho$ is a finite sum $\sum_i \varrho_i$, for instance with one term for each blow-up centre, then*
$$
  \mathfrak{m}(\varrho) \;=\; J(u\,r(\varrho)) + \sum_i J(u\,\varrho_i) \quad \text{in } R .
$$

2. **The traces do not see the transient mass.** *Suppose $J$ is nondegenerate, $u$ is a unit, and $I \neq 0$. Then there is a transient cycle $\varrho \in I$ with $\mathfrak{m}(\varrho) \neq 0$ for which every diagonal entry $(u\varrho)_{ss}$ is zero.*

3. **The traces split exactly.** *Let $T \colon A \to R$ be linear, let $F_i$ be finitely many finite sets of basis elements, and put $T_i(x) = T\bigl(\sum_{s \in F_i} x_{ss}\bigr)$. Then $T_i(x) = |F_i|\; T(r(x))$, and for every ring homomorphism $\varphi$ from $R$ to an ordered ring*
$$
  \Bigl| \varphi\Bigl( \sum_i T_i(x) \Bigr) \Bigr| \;=\; \sum_i \bigl| \varphi(T_i(x)) \bigr| .
$$

So a formula that gives the mass of every cycle as a sum of absolute values of a descended trace and transient traces is false on every level where item 2 applies: for the cycle of item 2 all the traces vanish and the mass does not. The smallest case is the dual numbers $R[\varepsilon]$, $\varepsilon^2 = 0$, with $J(a + b\varepsilon) = b$ and $u = 1$. The cycle $\varepsilon$ has mass $1$ and trace $0$. The lifted cycle $1$ has mass $0$ and trace $2$.

For the trace value itself the splitting into absolute values is exact, by item 3. If $A$ is free of finite rank over $R$ and $T(a)$ is the trace of multiplication by $a$ on $A$, the numbers $T_i(\varrho)$ are the traces of the [jet-level splitting](#prop:topological-mass-jet-level). When $A$ has infinite rank that trace does not exist, but $T$ can be the mass form of the level below, and then each $T_i(\varrho)$ is a whole multiple of the mass of the descended cycle.

The conditions on $B$ matter. For the two-strand Hecke algebra over its base ring, with the Markov expectation as descent, [the absolute values do not add](#prop:topological-mass-proportional).
