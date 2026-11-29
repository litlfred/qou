## Proofs

Throughout, $c_5$ denotes the decomposition quantity $c_5^{\mathrm{dec}}$ of the statement.

### Hoefsmit–Quantum-2 identity

**Theorem.** For all $q \neq 0$ in $\mathbb{R}$,

$$b^2(q) \;=\; \frac{q^4 + q^2 + 1}{(q^2 + 1)^2} \;=\; 1 - \frac{1}{[2]_q^2}.$$

*Proof.* Multiply both sides by $[2]_q^2 = (q + q^{-1})^2$:
$(q^2 + 1)^2 = q^2 \cdot (q + q^{-1})^2$ since $(q+q^{-1})^2 = (q^2+1)^2/q^2$. So $b^2 = (q^4+q^2+1)/(q^2[2]_q^2)$. Multiply numerator and denominator of $b^2$ by $1/q^2$: $b^2 = (q^2 + 1 + q^{-2})/[2]_q^2 = ([2]_q^2 - 1)/[2]_q^2 = 1 - 1/[2]_q^2$ since $q^2 + 1 + q^{-2} = (q+q^{-1})^2 - 1 = [2]_q^2 - 1$. $\square$

**Corollary.** $c_5(q) = -3/2 + 1/[2]_q^2$.
*Proof.* Substitute $b^2 = 1 - 1/[2]_q^2$ into $c_5 = -b^2 - 1/2$:
$c_5 = -(1 - 1/[2]_q^2) - 1/2 = -3/2 + 1/[2]_q^2$. $\square$

### Classical-QOU limit + Wedderburn identification

**Theorem.** $c_5(q = 1) = -5/4$.
*Proof.* At $q = 1$: $[2]_q = 2$, so $[2]_q^2 = 4$, $1/[2]_q^2 = 1/4$, $c_5(1) = -3/2 + 1/4 = -5/4$. $\square$

**Theorem.** $c_5(1) = -(\dim V_{(3)} + \dim V_{(2,1)})/2 + 1/4 = -5/4$.
*Proof.* The Wedderburn decomposition of $\mathbb{C}[S_3]$ has three irreps with dimensions $1$ ($V_{(3)}$), $2$ ($V_{(2,1)}$), $1$ ($V_{(1,1,1)}$). The non-sign sum is $1 + 2 = 3$; half is $3/2$. So $-3/2 = -(\dim V_{(3)} + \dim V_{(2,1)})/2$. Combine with $1/4 = 1/[2]_q^2$ at $q=1$ to get $-5/4$. $\square$

### Silver-ratio identity

**Lemma.** $[2]_q^2 = 8$ at $q = 1 + \sqrt 2$.
*Proof.* $[2]_{1+\sqrt 2} = (1+\sqrt 2) + 1/(1+\sqrt 2) = (1+\sqrt 2) + (\sqrt 2 - 1) = 2\sqrt 2$. So $[2]_q^2 = 8$. $\square$

**Theorem.** $b^2(1 + \sqrt 2) = 7/8$.
*Proof.* From Hoefsmit–Quantum-2 + the lemma above: $b^2 = 1 - 1/[2]_q^2 = 1 - 1/8 = 7/8$. $\square$

**Corollary.** $c_5(\mathrm{silver}) = -11/8$.
*Proof.* From the c_5 closed form + the silver-ratio identity: $c_5 = -3/2 + 1/8 = -12/8 + 1/8 = -11/8$. Numerator $11$ is **inert** in $\mathbb{Z}[1+\sqrt 2]$ (not in Pell-Lucas closure) — the c_5 outlier fingerprint. $\square$

### c_5 in terms of Hecke skein h

**Lemma.** For all $q \neq 0$:
$[2]_q^2 = h^2 + 4$ where $h = q - q^{-1}$.
*Proof.* $(q + q^{-1})^2 = q^2 + 2 + q^{-2}$ and $(q - q^{-1})^2 + 4 = (q^2 - 2 + q^{-2}) + 4 = q^2 + 2 + q^{-2}$. Equal. $\square$

**Theorem.** $c_5(q) = -3/2 + 1/(h^2 + 4)$ where $h = q - q^{-1}$.
*Proof.* Substitute the previous lemma into the closed form $c_5 = -3/2 + 1/[2]_q^2$. $\square$

### c_5 as a rational map over $\mathbb{R}$

**Proposition.** The rational map $h \mapsto -3/2 + 1/(h^2 + 4)$, evaluated at $h = q - q^{-1}$, equals $c_5(q)$.
*Proof.* Direct rewrite via the preceding theorem. $\square$

**Proposition.** $h^2 + 4 > 0$ over $\mathbb{R}$.
*Proof.* $h^2 \geq 0$; add $4$ to get $\geq 4 > 0$. $\square$

**Proposition.** Three concrete evaluations: $c_5(h{=}0) = -5/4$, $c_5(h{=}2) = -11/8$, $c_5(h{=}1) = -13/10$.
*Proof.* Direct numerical computation. $\square$

**Theorem.** $c_5(-h) = c_5(h)$ (even function).
*Proof.* $(-h)^2 = h^2$; substitute. The categorical content of bar-symmetry: $c_5$ is invariant under bar acting as $h \to -h$. $\square$

**Theorem.** $c_5(h) \leq -5/4$ for all real $h$, with equality at $h = 0$.
*Proof.* $h^2 + 4 \geq 4$, so $1/(h^2 + 4) \leq 1/4$, hence $c_5 = -3/2 + 1/(h^2+4) \leq -3/2 + 1/4 = -5/4$. $\square$

**Theorem.** $c_5(h) > -3/2$ for all real $h$.
*Proof.* $1/(h^2 + 4) > 0$, so $c_5 > -3/2$. The bound is approached asymptotically as $|h| \to \infty$ but never reached. $\square$

**Theorem.** $c_5(h) < 0$ for all real $h$.
*Proof.* From the upper bound: $c_5 \leq -5/4 < 0$. $\square$

**Theorem.** $h = 0$ achieves the maximum of $c_5$.
*Proof.* Combine $c_5(h) \leq -5/4$ with $c_5(0) = -5/4$. $\square$

**Theorem.** $c_5$ is monotonically decreasing in $h^2$ on the nonneg domain.
*Proof.* For $0 \leq x \leq y$: both $x+4$ and $y+4$ are positive, $y + 4 \geq x + 4$, so $1/(y+4) \leq 1/(x+4)$, hence $c_5(y) \leq c_5(x)$. $\square$

### Factorization through $h^2$

**Theorem.** $c_5(h) = \gamma(h^2)$, where $\gamma(x) := -3/2 + 1/(x + 4)$.
*Proof.* Both sides equal $-3/2 + 1/(h^2 + 4)$.

Categorical reading: $c_5$ factors as
$$h \xrightarrow{\text{squaring}} h^2 \xrightarrow{\text{rational fn}} c_5$$
where the first arrow is the canonical anti-sym $\to$ sym projection and the second is a bar-symmetric-preserving function. This makes the bar-symmetric structure of $c_5$ explicit at the level of function composition. $\square$
