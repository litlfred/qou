**Idea.** The normaliser $Z_n = \sum_{\mu \vdash n} f^\mu s_\mu$ is the principal specialisation of a classical symmetric-function identity, $\sum_{\mu \vdash n} f^\mu s_\mu = p_1^{\,n}$, which expresses the regular representation of $S_n$ as the sum of its irreducibles, each counted $f^\mu$ times. Specialising $p_1 = x_1 + x_2 + \cdots$ at the points $1, Q, \dots, Q^{r-1}$ turns it into a geometric sum, and the $n$-th power of that sum is the right-hand side. Two classical facts are used and cited rather than proved here: the expansion $p_1^{\,n} = \sum_\mu f^\mu s_\mu$ \cite{stanley1999} and the hook-content formula for the principal specialisation of a Schur function \cite[I.3, Ex. 1]{macdonald1995}.

**Step 1: the level variable is $X = Q^r$.** In the [Wenzl-bridge closed form](#prop:y-lambda-closed-form-wenzl-bridge) the level $r$ is fixed by $q z = Q^r(1 - Q)/(1 - Q^r)$. Substituting this into the definition of $X$,

$$
1 - Q + q z = (1 - Q)\Bigl(1 + \frac{Q^r}{1 - Q^r}\Bigr) = \frac{1 - Q}{1 - Q^r},
\qquad
X = \frac{q z}{1 - Q + q z} = \frac{Q^r (1 - Q)}{1 - Q^r}\cdot\frac{1 - Q^r}{1 - Q} = Q^r .
$$

So $X$ is the variable that carries the level, and the bridge's Schur element is the hook-content product written in $X$.

**Step 2: each summand is a hook-content product.** For a partition $\mu$ with cells $x$ of content $c(x)$ and hook length $h(x)$, the hook-content formula gives

$$
s_\mu(1, Q, \dots, Q^{r-1}) = Q^{n(\mu)} \prod_{x \in \mu} \frac{1 - Q^{\,r + c(x)}}{1 - Q^{h(x)}}
= Q^{n(\mu)} \prod_{x \in \mu} \frac{1 - X Q^{c(x)}}{1 - Q^{h(x)}} =: s_{\mu, X}(Q).
$$

The formula is valid for every $r \ge 1$, including $r$ smaller than the number of rows of $\mu$: then the cell in row $r+1$ of the first column has content $-r$, its factor $1 - Q^{0}$ vanishes, and both sides are $0$.

**Step 3: the telescope at integer level.** Specialising $p_1^{\,n} = \sum_\mu f^\mu s_\mu$ at $(1, Q, \dots, Q^{r-1})$ gives

$$
Z_n\big|_{X = Q^r} = \sum_{\mu \vdash n} f^\mu s_{\mu, Q^r}(Q) = \bigl(1 + Q + \cdots + Q^{r-1}\bigr)^n = \Bigl(\frac{1 - Q^r}{1 - Q}\Bigr)^n .
$$

**Step 4: from integer levels to all $X$.** Treat $Q$ as an indeterminate and work over the field $\mathbb{Q}(Q)$. Both $Z_n = \sum_\mu f^\mu s_{\mu, X}(Q)$ and $\bigl((1 - X)/(1 - Q)\bigr)^n$ are polynomials in $X$ of degree at most $n$ with coefficients in $\mathbb{Q}(Q)$, since each $s_{\mu, X}(Q)$ has exactly $n$ factors linear in $X$. By Step 3 they agree at $X = Q^r$ for every $r \ge 1$, and these values are pairwise distinct because $Q$ is transcendental. A polynomial of degree at most $n$ with infinitely many roots is zero, so

$$
Z_n = \Bigl(\frac{1 - X}{1 - Q}\Bigr)^n
$$

identically in $X$. Specialising $Q$ afterwards is allowed at any value where the hook denominators $1 - Q^{h}$, $h \le n$, do not vanish.

**Step 5: the closed form for $y_\lambda$.** The bridge gives $y_\lambda = s_{\lambda, X}(Q)/Z_n$. When $1 - X \ne 0$, Step 4 makes $Z_n$ invertible with inverse $(1 - Q)^n/(1 - X)^n$, so dividing by it is multiplying by that geometric factor:

$$
y_\lambda = Q^{n(\lambda)} \cdot \frac{(1 - Q)^n}{(1 - X)^n} \cdot \prod_{x \in \lambda} \frac{1 - X Q^{c(x)}}{1 - Q^{h(x)}} .
$$

The normaliser, a sum over all $p(n)$ partitions, has become a single power, which is why the closed form costs one pass over the cells of $\lambda$. ∎
