**Remark (what is proved toward the [$c_k$ recursion](#conj:q-beta-c-k-recursion-from-habiro-q-difference)).** Steps 1–4 prove that the Hahn–Exton $q$-Bessel coefficients satisfy the first-order $q$-recurrence $(\star)$, are determined by it, and are $q$-holonomic but not C-finite. The Taylor coefficients of the precision ladder are not such a sequence ([constraints on the ladder](#meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions), item 4), so the sequence is a model and not the ladder. Step 4 shows that it does not satisfy a recursion of the conjectured kind either.

Throughout, $q$ and the order $\nu$ are formal parameters in a field; no archimedean structure is used in Steps 1–3. Write $(x;q)_k = \prod_{j=0}^{k-1}\bigl(1 - x q^{j}\bigr)$ for the $q$-Pochhammer symbol, with $(x;q)_0 = 1$.

**Step 1 — the closed-form coefficients and their ratio.** The Hahn–Exton $q$-Bessel function of order $\nu$ has power-series coefficients

$$
c_k \;=\; \frac{(-1)^k\, q^{k(k-1)/2}}{(q;q)_k\,\bigl(q^{\nu+1};q\bigr)_k}, \qquad k \ge 0 .
$$

Compare consecutive coefficients. The sign contributes a factor $-1$; the Gaussian exponent contributes $q^{k(k+1)/2 - k(k-1)/2} = q^{k}$; and each $q$-Pochhammer symbol gains exactly one factor,

$$
\frac{(q;q)_{k+1}}{(q;q)_k} = 1 - q^{k+1},
\qquad
\frac{\bigl(q^{\nu+1};q\bigr)_{k+1}}{\bigl(q^{\nu+1};q\bigr)_k} = 1 - q^{\nu+k+1}.
$$

Multiplying out, the coefficients satisfy the first-order $q$-recurrence

$$
c_{k+1}\,\bigl(1 - q^{k+1}\bigr)\bigl(1 - q^{\nu+k+1}\bigr) \;=\; -\,q^{k}\, c_k
\qquad (\star)
$$

for all $k \ge 0$.

**Step 2 — first-order recurrences integrate to a product.** Conversely, $(\star)$ determines the sequence from its seed. Let $(r_k)_{k \ge 0}$ be any sequence of scalars and suppose a sequence $(c_k)$ satisfies $c_{k+1} = r_k\, c_k$ for all $k$. Then, by induction on $k$,

$$
c_k \;=\; c_0 \prod_{j=0}^{k-1} r_j ,
$$

the empty product being $1$ at $k = 0$ and the induction step reading $c_{k+1} = r_k\, c_k = c_0 \prod_{j=0}^{k} r_j$. For generic parameters the denominators $\bigl(1 - q^{k+1}\bigr)\bigl(1 - q^{\nu+k+1}\bigr)$ never vanish (vanishing requires $q$ a root of unity or $q^{\nu+1} \in q^{-\mathbb{N}}$), so $(\star)$ is of this form with ratio

$$
r_k \;=\; \frac{-\,q^{k}}{\bigl(1 - q^{k+1}\bigr)\bigl(1 - q^{\nu+k+1}\bigr)} ,
$$

and every solution of $(\star)$ is the $q$-hypergeometric product $c_k = c_0 \prod_{j=0}^{k-1} r_j$. In particular the closed form of Step 1 is the unique solution with $c_0 = 1$.

**Step 3 — $q$-holonomic, with C-finite as the degeneration.** The ratio $r_k$ depends on $k$ through $q^{k}$: the recurrence $(\star)$ is first-order linear with $q^{k}$-dependent coefficients, so the sequence $(c_k)$ is $q$-holonomic. A constant-coefficient (C-finite) recurrence arises exactly in the degenerate case of a $k$-independent ratio: if $c_{k+1} = \rho\, c_k$ for a single scalar $\rho$, the product of Step 2 collapses to the geometric sequence

$$
c_k = c_0\, \rho^{k},
$$

which is C-finite of order $1$ with characteristic root $\rho$. This degeneration occurs in the rational limit of the underlying $q$-difference kernel (in particular after the $q \to 1$ contraction, where the rescaled ratio $(1-q)^2\, c_{k+1}/c_k$ tends to $-1/\bigl((k+1)(\nu+k+1)\bigr)$, the coefficient ratio of the classical Bessel series), never for the genuine $q$-Bessel ratio $r_k$, as Step 4 shows.

**Step 4 — the closed-form sequence is not C-finite of any order.** Let $K$ be a complete valued field with $q \in K$, $0 < |q| \neq 1$, and suppose no denominator in the closed form vanishes. In Step 1 the powers of $q$ give

$$
|c_{k+1}/c_k| \;=\; |r_k| \;\longrightarrow\; 0 \qquad (k \to \infty),
$$

because $|r_k|$ is of size $|q|^k$ when $|q| < 1$ and of size $|q|^{-k}$ when $|q| > 1$. So the series $\sum_k c_k x^k$ converges for every $x$. If $(c_k)$ satisfied a linear recurrence of any order with coefficients independent of $k$, this series would be a rational function of $x$. A rational function whose power series converges everywhere is a polynomial, and then $c_k = 0$ for all large $k$. But every $c_k$ is non-zero.

**Consequence for the ladder.** The [$c_k$ recursion](#conj:q-beta-c-k-recursion-from-habiro-q-difference) asserts a recurrence with coefficients independent of $k$ for the numbers $N_k = (q;q)_k\,c_k$. For a Hahn–Exton sequence with $a = q^{\nu+1}$ these are $N_k = (-1)^k q^{k(k-1)/2}/(a;q)_k$, so $N_{k-1} = (a - q^{1-k})\,N_k$. A recurrence $N_k = \sum_{j=1}^d a_j N_{k-j}$ for all large $k$ would say that the polynomial $1 - \sum_j a_j \prod_{i=1}^{j}(a - q^{i} y)$ vanishes at $y = q^{-k}$ for all large $k$. These are infinitely many points, because $q$ is not a root of unity, so the polynomial would be zero. At $y = a q^{-1}$ every product vanishes and the value is $1$. So the $N_k$ have no such recurrence. So even apart from its first coefficients, a $q$-Bessel sequence is not an example of the conjecture. $\blacksquare$
