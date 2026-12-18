The three items have one source: the Markov trace is computed by rules whose only constants are $h$, $1$ and $z$, so it cannot produce any denominator other than powers of $q^2+1$, while $q^2+1$ itself is not invertible in the Habiro ring because it vanishes at $q = i$. The argument works for any Markov trace over any commutative ring, and a Markov trace is determined by its loop value $z$, so it applies to $\mathrm{tr}_M$.

*Part 1: the trace is a polynomial in $z$.* Write $H_n(q)$ with generators $\sigma_1, \dots, \sigma_{n-1}$ and let $\iota \colon H_{n-1}(q) \to H_n(q)$ be the inclusion. The coset decomposition writes every element of $H_n(q)$ as a combination of the elements $\iota(T)\,r_j$, where $T$ runs over the standard basis of $H_{n-1}(q)$ and $r_0 = 1$, $r_j = \sigma_{n-1}\sigma_{n-2}\cdots\sigma_{n-j}$. The point to check is that the coefficients stay in $\mathbb{Z}[h]$. Multiplying $\iota(T)\,r_j$ on the right by a generator either commutes the generator past $r_j$ into $\iota(T)$, lengthens $r_j$ to $r_{j+1}$, moves it through $r_j$ by a braid relation, or meets the last factor of $r_j$, where the quadratic relation $\sigma_i^2 = h\,\sigma_i + 1$ gives $h\,r_j + r_{j-1}$. Only $h$ and $1$ appear, so the $\mathbb{Z}[h]$-span of the coset family is closed under right multiplication by generators. It contains $1$, hence every positive word and every combination of words with coefficients in $\mathbb{Z}[h]$; this includes $\sigma_i^{-1} = \sigma_i - h$ and so the image of every braid.

Now induct on $n$. On $H_1(q)$ the only basis element is $1$, with trace $1 = z^0$. On $H_n(q)$, a family element with $j = 0$ is $\iota(T)$, and $\mathrm{tr}_M(\iota(T)) = \mathrm{tr}_M(T)$ has degree at most $n-2$ by induction. For $j \ge 1$ the representative factors as $r_j = \sigma_{n-1}\,\iota(t)$ with $t$ a positive word of $H_{n-1}(q)$, and cyclicity together with the Markov property gives
$$
  \mathrm{tr}_M\bigl(\iota(T)\,\sigma_{n-1}\,\iota(t)\bigr) \;=\; z\,\mathrm{tr}_M(t\,T).
$$
Since $t\,T$ is again a $\mathbb{Z}[h]$-combination of basis elements of $H_{n-1}(q)$, its trace is a polynomial in $z$ of degree at most $n-2$, and the factor $z$ raises the degree by one. Linearity extends the bound to all of $\mathbb{Z}[h]$-combinations. For the cleared numerator, $(q^2+1)^{n-1} z^k = q^{3k}(q^2+1)^{n-1-k}$ for $k \le n-1$, and $h = q - q^{-1}$, so $N(x) \in \mathbb{Z}[q^{\pm 1}]$: concretely $q^{e} N(x) = P(q)$ for some $e \ge 0$ and an integer polynomial $P$.

*Part 2: the Habiro ring.* Take $\widehat{\mathbb{Z}[q]}$ to be the ring of compatible families $(f_m)_{m \ge 0}$ with $f_m \in \mathbb{Z}[q]/((q;q)_m)$, compatible under the projections $\mathbb{Z}[q]/((q;q)_{m+1}) \to \mathbb{Z}[q]/((q;q)_m)$; these exist because $(q;q)_{m+1} = (q;q)_m(1 - q^{m+1})$. A polynomial maps to the family of its residues. The map is injective: a nonzero polynomial of degree $d$ cannot be a multiple of $(q;q)_{d+1}$, whose degree is $(d+1)(d+2)/2 > d$. The element $q$ is a unit: $(q;q)_m$ has constant term $1$, so $1 - (q;q)_m = q\,g_m$ for a polynomial $g_m$, and $g_m$ is an inverse of $q$ modulo $(q;q)_m$. The inverses are compatible because an inverse is unique. So the Laurent polynomial $N(x) = q^{-e}P(q)$ has a well-defined image $\nu$ in $\widehat{\mathbb{Z}[q]}$, namely the unique element with $q^{e}\,\nu = P$.

Every element $(f_m)$ of the Habiro ring expands cyclotomically \cite{habiro2004cyclotomic}. Choose polynomials $g_m$ representing $f_m$, with $g_0 = 0$ (the quotient by $(q;q)_0 = 1$ is zero). Compatibility says $g_{m+1} - g_m$ is divisible by $(q;q)_m$; call the quotient $a_m$. The sum $\sum_{m<M} a_m (q;q)_m$ telescopes to $g_M$, which represents $f_M$. Applied to $\nu$ this is item 2. For a polynomial the expansion can be taken finite with $\deg a_m \le m$, by dividing repeatedly by $1 - q^{m+1}$ ([the atomic Habiro expansion](#cor:habiro-expansion-atomic)).

*Part 3: evaluation at $q = i$.* The factor $1 - q^4$ of $(q;q)_4$ vanishes at $q = i$, so evaluation at $i$ is defined on $\mathbb{Z}[q]/((q;q)_4)$, and composing with the projection to level $4$ gives a ring map $\widehat{\mathbb{Z}[q]} \to \mathbb{Z}[i]$ sending $q$ to $i$. If $(1+q^2)\,y = q^3$ held in the Habiro ring, applying this map would give $0 = (1 + i^2)\,y(i) = i^3 = -i$, which is false. $\square$

**Remark: no global $\mathbb{C}$-meromorphic continuation**

Two specific obstructions exclude a single meromorphic continuation across $S^1$ of a general element of the Habiro ring:

1. **Density on $S^1$.** The set
 $\{\zeta_n^{(j)} : \gcd(j,n)=1, n \geq 2\}$ is dense in $S^1$.
 A meromorphic function on a connected open set has only
 isolated poles; with poles dense in $S^1$ the only consistent
 picture is that $S^1$ is a natural boundary, and there is no
 single connected meromorphic continuation across it. The Habiro
 ring sidesteps this by working in the cyclotomic completion of
 $\mathbb{Z}[q]$, where evaluation at each root of unity is
 defined polynomially without any complex-analytic continuation.
2. **Convergence.** The Cauchy-kernel partial sum
 $\sum_{n \leq N} \sum_j r_n^{(j)}/(q - \zeta_n^{(j)})$ does not
 converge uniformly on any neighbourhood that crosses $S^1$.
 The Habiro expansion converges in the $q$-adic
 $((q;q)_\bullet)$-topology by construction, and reduces
 modulo $(q;q)_m$ at every truncation order.

The trace itself is a rational function with poles only at $q = \pm i$, and its decomposition into principal parts is the [residue spectral sum](#prop:gb-residue-spectral-sum).
