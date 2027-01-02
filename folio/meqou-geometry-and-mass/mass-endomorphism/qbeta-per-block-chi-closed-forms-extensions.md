[The per-block closed forms](#prop:qbeta-per-block-chi-closed-forms) extend in five directions.

**Extension 1: Surrogate closed form.** One defines the non-canonical rational surrogate weights $y_\lambda^{\text{surr}}(q)$ matching the per-block dimension structure $\{q^2, q, 1\}/((1+q)(1+q+q^2))$. The resulting trace difference closed form is:

$$
  \Delta\mathrm{tr}_M^{\text{surr}}(q) =
  \frac{-q^{11}+q^{10}-2q^9+q^8+q^6-q^5-q^3+2q^2-q+1}{4q^5(q^2+q+1)}.
$$

This identity is an equality of rational functions. This surrogate is not the canonical Markov trace: its weights are chosen for the identity, not derived from the Markov parameter (see Extension 4).

**Extension 2: Taylor coefficients at $q = 1$.** The order-0 coefficient vanishes ($\Delta\mathrm{tr}_M^{\text{surr}}(1) = 0$). The order-1 coefficient is the derivative $D \Delta\mathrm{tr}_M^{\text{surr}}(1) = -5/6$, obtained by the quotient rule ($N'(1) = -10, D(1) = 12, N(1) = 0 \Rightarrow -10/12$). The next coefficients are $5/6, -41/9, \dots$, obtained by direct differentiation; no closed derivative identity for them is given here.

**Extension 3.** The invariant that $\Delta\mathrm{tr}_M$ lacks $\sqrt q$ terms holds automatically here: once $\Delta\mathrm{tr}_M^{\text{surr}} : \mathbb{R} \to \mathbb{R}$ is built from polynomial inputs, it is rational by construction.

**Extension 4: Canonical trace (conditional class and its canonical instance).** The Wenzl–Markov weights are taken as a hypothesis, subject to the single dimension-normalisation condition $y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1$. The canonical trace difference is defined conditionally on these weights, and its vanishing at $q = 1$ reduces to the vanishing of the block characters at $q = 1$. The hypothesis is satisfied by the canonical Wenzl–Markov weights at $z = q^3/(q^2+1)$:

$$
y_{(3)}(q) = \frac{q^4+1}{(q^2+1)^2}, \qquad y_{(2,1)}(q) = \frac{q^2}{(q^2+1)^2}, \qquad y_{(1^3)}(q) = 0.
$$

These weights are rational in $q$, so no $\sqrt q$ appears. The normalisation is the identity $(q^4+1) + 2q^2 = (q^2+1)^2$. These weights are the unique solved Markov weights at $z = q^3/(q^2+1)$.

**Extension 5: $z$-recursion class.** Consider the three-term recursion $4(n+1)a_{n+1} + 6na_n + (2n-1)a_{n-1} = 0$ on the Taylor coefficients of $z(q)$ at $q = 1$, with seeds $a_0 = 1/2$ and $a_1 = 0$. Strong induction with a linear-solve step proves that its solution is unique. The same recursion appears in the $c_k$ recursion ([$c_k$ precision-ladder recursion induced by the fibre-level Habiro $q$-difference equation](../../meqou-standard-model/mass-habiro-plancherel/q-beta-c-k-recursion-from-habiro-q-difference.md)).
