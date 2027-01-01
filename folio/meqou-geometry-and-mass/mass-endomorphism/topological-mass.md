Let $A$ be a commutative algebra over a commutative ring $R$, of any rank, and let $B$ be a level above it in the [recursive brane tower](#meqou-foundations:def:recursive-brane-tower): a commutative $A$-algebra with an $A$-algebra map $r \colon B \to A$. Write $I = \ker r$ for the new part. A cycle $\varrho \in B$ is the sum of its *descended part* $r(\varrho)$, lifted to $B$, and its *transient part* $\varrho - r(\varrho) \in I$.

Suppose that $B$ is free over $A$ on a basis $(e_s)$ with degrees, and that multiplication by an element of $I$ raises the degree. Two cases occur in the tower:

- the full level $B = \mathrm{Sym}_A(\Omega)$ with $\Omega$ free over $A$, on the monomials in a basis of $\Omega$;
- the level cut at first order, $B = A \oplus \Omega$ with $\Omega^2 = 0$, on $1$ and a basis of $\Omega$.

For $x \in B$ let $x_{ss} \in A$ be the coefficient of $e_s$ in $x\,e_s$, the diagonal entry of left multiplication by $x$. Let $J \colon B \to R$ be a linear form and $u \in B$, and write $\mathfrak{m}(\varrho) = J(u\varrho)$. This is the [mass](#def:mass-identity) with density $u$ when $J$ is a Frobenius form on $B$. The full level carries [no Frobenius form with a finite dual basis](#prop:descended-integrand-density); there $\mathfrak{m}$ is only the value of the linear form $J(u\,\cdot)$.

1. **The mass splits as a value.** *If the transient part of $\varrho$ is a finite sum $\sum_i \varrho_i$, for instance with one term for each blow-up centre, then*
$$
  \mathfrak{m}(\varrho) \;=\; J(u\,r(\varrho)) + \sum_i J(u\,\varrho_i) \quad \text{in } R .
$$

2. **The traces do not see the transient mass.** *Let $\omega \in I$ be a transient cycle with $\mathfrak{m}(\omega) \neq 0$. Then for every cycle $\varrho$*
$$
  \mathfrak{m}(\varrho + \omega) \neq \mathfrak{m}(\varrho), \qquad (u(\varrho + \omega))_{ss} = (u\varrho)_{ss} \quad \text{for all } s .
$$
   *Such an $\omega$ exists if $J$ is nondegenerate, $u$ is a unit and $I \neq 0$.*

3. **The traces split exactly.** *Let $T \colon A \to R$ be linear, let $F_i$ be finitely many finite sets of basis elements, and put $T_i(x) = T\bigl(\sum_{s \in F_i} x_{ss}\bigr)$. Then $T_i(x) = |F_i|\; T(r(x))$, and for every ring homomorphism $\varphi$ from $R$ to an ordered ring*
$$
  \Bigl| \varphi\Bigl( \sum_i T_i(x) \Bigr) \Bigr| \;=\; \sum_i \bigl| \varphi(T_i(x)) \bigr| .
$$

So on a level where some transient cycle has nonzero mass, the mass is not a function of the traces. In particular it is not, for every cycle, the sum of the absolute values of a descended trace and of transient traces: at $\varrho = \omega$ all of these vanish. The smallest algebra of this kind is the dual numbers $R[\varepsilon]$, $\varepsilon^2 = 0$, with $J(a + b\varepsilon) = b$ and $u = 1$. The cycle $\varepsilon$ has mass $1$ and trace $0$. The lifted cycle $1$ has mass $0$ and trace $2$. In the tower itself take $A = R[t^{\pm 1}]$ and the first-order level $A \oplus A\,dt$. Let $J(a + b\,dt)$ be the constant coefficient of $b$, and $u = 1$. This form is nondegenerate, the cycle $dt$ has mass $1$, and all its diagonal entries are zero.

For the trace value the splitting into absolute values is exact, by item 3. Suppose that $A$ is free of finite rank over $R$ and that $T(a)$ is the trace of multiplication by $a$ on $A$. On the level cut at first order let $F_0 = \{1\}$, and let $F_i$ be the basis of the differentials at the centre $p_i$. Then $T_0(\varrho)$ and $T_i(\varrho)$ are the descended and the transient traces of the [jet-level splitting](#prop:topological-mass-jet-level). When $A$ has infinite rank that trace does not exist, but $T$ can be the mass form of the level below, and then each $T_i(\varrho)$ is a whole multiple of the mass of the descended cycle.

The conditions on $B$ matter. For the two-strand Hecke algebra over its base ring, with the Markov expectation as descent, [the absolute values do not add](#prop:topological-mass-proportional).
