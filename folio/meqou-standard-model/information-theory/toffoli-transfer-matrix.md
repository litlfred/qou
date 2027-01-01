Let $P_{\mathrm{flip}}(q; k_1, k_2)$ be the target-flip amplitude on a $3$-strand nuclear braid with control types $(k_1, k_2) \in \{0,1\}^2$ and target strand $3$, constructed from the Hecke :refterm[crossing coefficients]{#chebyshev-torus-coefficients}. Write $\hat{V}_i = z(q)\,a_i + b_i$ for the traced volume at generator $\sigma_i$, with $(a_i, b_i)$ rational in $q$, and

$$
  P_{\mathrm{flip}} = \sum_i \Bigl[\prod_{j \neq i} \hat{V}_j^{\,\mathrm{par}}\Bigr] \bigl(\hat{V}_i^{\,\mathrm{par}} - \hat{V}_i^{\,\mathrm{dau}}\bigr),
$$

the parent context being the input state. Then:

1. **(Type-dependence of the $(2,3)$ crossing.)** The traced volume at $\sigma_1$, the crossing of strands $2$ and $3$, is
$$
  \hat{V}_1 = z(q)\,c_{23} + d_{23},
$$
which is **type-dependent through $d$**, not through $c$:

| Crossing type of $(2,3)$ | $c_{23}$ | $d_{23}$ |
|:------------:|:--------------:|:--------------:|
| $\mathfrak{p}\mathfrak{p}$ | $1$ | $0$ |
| mixed | $1$ | $-\frac{q - q^{-1}}{2}$ |
| $\mathfrak{n}\mathfrak{n}$ | $1$ | $-(q - q^{-1})$ |

2. **(No universal core.)** The three target-flip amplitudes are **distinct** for $q > 0$, $q \neq 1$. With $\hbar_\times = q - q^{-1}$,
$$
  P_{\mathrm{flip}}(\mathfrak{p}\mathfrak{p}) = -\tfrac{\hbar_\times}{2}\bigl(z^2 + 1\bigr), \qquad P_{\mathrm{flip}}(\text{mixed}) = -\tfrac{\hbar_\times}{8}\bigl(3\hbar_\times^2 - 6\hbar_\times z + 4z^2 + 4\bigr), \qquad P_{\mathrm{flip}}(\mathfrak{n}\mathfrak{n}) = -\tfrac{\hbar_\times}{2}\bigl(2\hbar_\times^2 - 3\hbar_\times z + z^2 + 1\bigr) .
$$
There is no factorisation $P_{\mathrm{flip}} = c\,\Phi$ with $c$ a crossing coefficient and $\Phi$ a control-independent core: since $c = 1$ for every crossing type, such a factorisation would force the three to coincide, and the type-dependence resides in $d$.

3. **(Two proton controls.)** For the all-proton control pair, with Markov parameter $z = q^3/(q^2+1)$,
$$
  P_{7,6}(q) = -\,\frac{(q-1)(q+1)\bigl(q^{6} + q^{4} + 2q^{2} + 1\bigr)}{2q\,(q^{2}+1)^{2}}.
$$

4. **(No antisymmetry.)** With each entry taken from its own input column, $P_{6,7} \neq -P_{7,6}$:
$$
  P_{6,7}(q) = \frac{(q-1)(q+1)\bigl(2q^{6} + q^{4} + q^{2} + 1\bigr)}{2q\,(q^{2}+1)^{2}} .
$$

5. **(:refterm[Classical limit]{#meqou-foundations:classical-limit-functor}.)** Every target-flip amplitude vanishes as $q \to 1$: each carries the factor $(q-1)$.

6. **(Toffoli diagonals.)** The diagonal is $\hat V_0 \hat V_1$ with $\hat V_i = z\,a_i + b_i$ and $(a_i, b_i)$ rational in $q$. For the all-proton configuration every crossing has $(c,d) = (1,0)$, giving $P_{7,7}(q) = z + \hbar_\times z^2$ with $\hbar_\times = q - q^{-1}$. At $z = q^3/(q^2+1)$, the odd- and even-channel diagonal entries are
$$
  P_{7,7}(q) = \frac{q^3(q^4 + 1)}{(q^2 + 1)^2},
  \qquad
  P_{6,6}(q) = \frac{\bigl(q^{4}+1\bigr)\bigl(q^{4}+q^{2}+2\bigr)}{4q\,(q^{2}+1)^{2}},
$$
whose numerators have no positive real root. Thus **both diagonal entries are strictly positive for every $q > 0$** (whereas the golden-ratio threshold $q = 1/\varphi^2$ remains independently the root of $s^2 + s - 1$ in the Weierstrass coefficient of $\mathcal{E}_q$ in [golden ratio degeneration](#rem:golden-ratio-degeneration), which carries no $z$).
