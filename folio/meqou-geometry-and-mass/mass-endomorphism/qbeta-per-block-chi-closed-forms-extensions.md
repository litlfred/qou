[The per-block closed forms](#conj:qbeta-per-block-chi-closed-forms) extend in five directions.

**Extension 1: Surrogate closed form.** One defines the non-canonical rational surrogate weights $y_\lambda^{\text{surr}}(q)$ matching the per-block dimension structure $\{q^2, q, 1\}/((1+q)(1+q+q^2))$. The resulting trace difference closed form is:

$$
  \Delta\mathrm{tr}_M^{\text{surr}}(q) =
  \frac{N(q)}{4q^8(q^2+q+1)},
$$

$$
\begin{aligned}
  N(q) ={}& 2q^{17}-2q^{16}-5q^{15}+4q^{14}+8q^{13}-9q^{12}-8q^{11}+9q^{10}+11q^9 \\
  &-11q^8-9q^7+8q^6+9q^5-8q^4-4q^3+5q^2+2q-2.
\end{aligned}
$$

This identity is an equality of rational functions. It is for the canonical word $(\sigma_0\sigma_1^{-1})^3$. For the grouped word the same weights give $(-q^{11}+q^{10}-2q^9+q^8+q^6-q^5-q^3+2q^2-q+1)/(4q^5(q^2+q+1))$. This surrogate is not the canonical Markov trace: its weights are chosen for the identity, not derived from the Markov parameter (see Extension 4).

**Extension 2: Taylor coefficients at $q = 1$.** The order-0 coefficient vanishes ($\Delta\mathrm{tr}_M^{\text{surr}}(1) = 0$). The order-1 coefficient is the derivative $D \Delta\mathrm{tr}_M^{\text{surr}}(1) = -5/6$, obtained by the quotient rule ($N'(1) = -10, D(1) = 12, N(1) = 0 \Rightarrow -10/12$). The next coefficients are $5/6$ and $-23/9$, obtained by comparing coefficients in $4q^8(q^2+q+1)\,\Delta\mathrm{tr}_M^{\text{surr}} = N(q)$ at $q = 1 + w$.

**Extension 3.** The invariant that $\Delta\mathrm{tr}_M$ lacks $\sqrt q$ terms holds automatically here: once $\Delta\mathrm{tr}_M^{\text{surr}} : \mathbb{R} \to \mathbb{R}$ is built from polynomial inputs, it is rational by construction.

**Extension 4: Canonical trace (conditional class and its canonical instance).** The Wenzl–Markov weights are taken as a hypothesis, subject to the single dimension-normalisation condition $y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1$. The canonical trace difference is defined conditionally on these weights, and its vanishing at $q = 1$ reduces to the vanishing of the block characters at $q = 1$. The hypothesis is satisfied by the canonical Wenzl–Markov weights at $z = q^3/(q^2+1)$:

$$
y_{(3)}(q) = \frac{q^4+1}{(q^2+1)^2}, \qquad y_{(2,1)}(q) = \frac{q^2}{(q^2+1)^2}, \qquad y_{(1^3)}(q) = 0.
$$

These weights are rational in $q$, so no $\sqrt q$ appears. The normalisation is the identity $(q^4+1) + 2q^2 = (q^2+1)^2$. These weights are the unique solved Markov weights at $z = q^3/(q^2+1)$, over every commutative ring in which $q$, $q^2+1$ and $q^4+q^2+1$ are invertible.

**Extension 5: a three-term recursion.** Consider the recursion $4(n+1)a_{n+1} + 6na_n + (2n-1)a_{n-1} = 0$ for $n \geq 1$, with seeds $a_0 = 1/2$ and $a_1 = 0$. Over a field of characteristic $0$ it has exactly one solution, because the coefficient of $a_{n+1}$ is not zero. The generating function $A(w) = \sum_n a_n w^n$ satisfies $(2+w)^2 A(w)^2 = 1 + w$. So with $w = q - 1$ the $a_n$ are the Taylor coefficients at $q = 1$ of the function $A$ with $(1+q)^2 A^2 = q$ and $A = 1/2$ at $q = 1$.

*Why.* The recursion says $(4 + 6w + 2w^2)A' + wA = 0$. Put $H = (2+w)^2A^2$. Then $(1+w)H' = H$ and $H(0) = 1$, and the only such power series is $1 + w$.

This $A$ is not the canonical Markov parameter $z = q^3/(q^2+1)$. That one also has the value $1/2$ at $q = 1$, but its linear coefficient is $1$.
