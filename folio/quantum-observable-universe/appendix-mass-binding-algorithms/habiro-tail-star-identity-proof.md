Both sides are finite sums over $k$, and the identity holds term by term once every quantity is rewritten in the inverted variable $\tilde q = \bar q^{-1}$. Two inversion rules do the rewriting: one for the Gaussian binomial and one for the squared Pochhammer symbol. Each produces a power of $\bar q$, and the proof is the observation that these powers combine with the given exponents of $a$ into exactly $\tilde q^{\,k(n+1)}$, with the quadratic dependence on $k$ cancelling.

**The coefficient.** Masbaum's cyclotomic coefficient of $5_2$ \cite{masbaum2003} enters in the explicit form

$$
C_n(a) = (-1)^{n}\sum_{k=0}^{n} a^{\,E(n,k)}\,[n,k]_{\bar q},
\qquad E(n,k) = 3n^{2} + 5n + k^{2} - 2k - 3nk - k(n-k),
$$

with $\bar q = a^{2}$. Since $a \neq 0$ in a field, every power of $a$, $\bar q$ and $\tilde q = a^{-2}$ is defined, and $\tilde q = \bar q^{-1}$.

**Step 1: inversion of the Gaussian binomial.** For $q \neq 0$,

$$
[n,k]_q = q^{\,k(n-k)}\,[n,k]_{q^{-1}} .
$$

Read as polynomials, this says that $[n,k]_q$ has degree $k(n-k)$ and palindromic coefficients. The proof is induction on $n$ with two Pascal rules, $[n+1,k+1]_q = [n,k]_q + q^{k+1}[n,k+1]_q$ and $[n+1,k+1]_q = q^{\,n-k}[n,k]_q + [n,k+1]_q$. Apply the first rule at $q^{-1}$, multiply by $q^{(k+1)(n-k)}$, and use the induction hypothesis on each term. The two exponents become $(k+1)(n-k) - k(n-k) = n - k$ and $(k+1)(n-k) - (k+1) - (k+1)(n-k-1) = 0$, so the result is the second Pascal rule at $q$, which equals $[n+1,k+1]_q$. Inversion converts one Pascal rule into the other, and this is why the identity holds.

**Step 2: inversion of the squared Pochhammer symbol.** Each factor satisfies $1 - q^{j} = -q^{j}(1 - q^{-j})$. Multiplying over $j = 1, \dots, n$ gives $(q;q)_n = (-1)^{n} q^{\,n(n+1)/2}(q^{-1};q^{-1})_n$, and squaring removes both the sign and the half-integer exponent:

$$
(q;q)_n^{2} = q^{\,n(n+1)}\,(q^{-1};q^{-1})_n^{2} .
$$

**Step 3: collect the exponents.** Substitute Step 1 with $q = \bar q$ into each summand of $C_n(a)$, and Step 2 with $q = \bar q$ into the factor $(\bar q;\bar q)_n^{2}$. The left-hand side of the identity becomes

$$
(-1)^{n}\,(\tilde q;\tilde q)_n^{2}\sum_{k=0}^{n} a^{\,F(n,k)}\,[n,k]_{\tilde q},
\qquad
F(n,k) = E(n,k) + 2k(n-k) + 2n(n+1) - (5n^{2} + 7n),
$$

where $2k(n-k)$ comes from $\bar q^{\,k(n-k)}$ and $2n(n+1)$ from $\bar q^{\,n(n+1)}$. First, $E(n,k) + 2k(n-k) = 3n^{2} + 5n + k^{2} - 2k - 3nk + k(n-k) = 3n^{2} + 5n - 2k - 2nk$; the $k^{2}$ terms cancel here. Then

$$
F(n,k) = 3n^{2} + 5n - 2k - 2nk + 2n^{2} + 2n - 5n^{2} - 7n = -2k(n+1) .
$$

So $a^{F(n,k)} = (a^{-2})^{k(n+1)} = \tilde q^{\,k(n+1)}$, which is the right-hand side. $\blacksquare$

The overall factor $a^{-(5n^{2}+7n)}$ in the statement is what removes the $n$-dependence left after the two inversions. The $k^{2}$ cancellation comes from the inversion of the binomial, and the $n(n+1)$ shift comes from the inversion of the Pochhammer symbol.

**The consequences.** Write $\hat T_n(q) = (q;q)_n^{2}\sum_{k=0}^{n} q^{\,k(n+1)}[n,k]_q$. The $k = 0$ term is $q^{0}[n,0]_q = 1$, and shifting $k \mapsto k + 1$ in the remaining terms extracts $q^{\,n+1}$ from $q^{(k+1)(n+1)}$:

$$
\hat T_n(q) = (q;q)_n^{2}\Bigl(1 + q^{\,n+1}\sum_{k=0}^{n-1} q^{\,k(n+1)}[n,k+1]_q\Bigr).
$$

The Pochhammer recursion $(q;q)_{n+1} = (q;q)_n(1 - q^{\,n+1})$ is the definition of $(q;q)_n$ as a product. Both statements are identities for each finite $n$. The limits $n \to \infty$ mentioned with the statement require an archimedean evaluation and are not part of this proof.
