Three strands $1, 2, 3$ carry types $k_1, k_2, k_3 \in \{0, 1\}$; strands $1$ and $2$ are the *controls* and strand $3$ is the *target*. Put $\hbar_\times = q - q^{-1}$ and let $z(q)$ be the Markov parameter. The crossing of strands $i < j$ is the element $c_{ij}\,\sigma + d_{ij}$ of the Hecke algebra, with crossing coefficients $c_{ij} = 1$ and
$$
  d_{ij} = \hbar_\times\Bigl(\frac{k_i + k_j}{2} - 1\Bigr) .
$$
The crossings $(1,2)$ and $(1,3)$ use the generator $\sigma_0$ and the crossing $(2,3)$ uses $\sigma_1$. The product of the three, in this order, is the *$q$-Toffoli braid* of the types. The name refers only to its two control strands and one target strand. The quadratic relation reduces the factors at $\sigma_i$ to one element $a_i\sigma_i + b_i$, with $a_i, b_i$ rational in $q$, and $\hat{V}_i = z(q)\,a_i + b_i$ is its traced volume.

The *target-flip amplitude* $P_{\mathrm{flip}}(q; k_1, k_2)$ compares the types before a change of $k_3$ (the parent) with those after it (the daughter), to first order in the change:

$$
  P_{\mathrm{flip}} = \sum_i \Bigl[\prod_{j \neq i} \hat{V}_j^{\,\mathrm{par}}\Bigr] \bigl(\hat{V}_i^{\,\mathrm{par}} - \hat{V}_i^{\,\mathrm{dau}}\bigr) .
$$

Without further mention the target goes from $0$ to $1$. An input is numbered by its types read as a binary number, so $6 = 110$ and $7 = 111$; $P_{7,6}$ is the flip from $6$ to $7$, $P_{6,7}$ the flip back, and $P_{k,k}$ is the trace $\hat V_0\hat V_1$ at input $k$. Then:

1. **(Type-dependence of the $(2,3)$ crossing.)** The traced volume at $\sigma_1$, the crossing of strands $2$ and $3$, is
$$
  \hat{V}_1 = z(q)\,c_{23} + d_{23},
$$
which is **type-dependent through $d$**, not through $c$:

| Types of $(2,3)$ | $c_{23}$ | $d_{23}$ |
|:------------:|:--------------:|:--------------:|
| $11$ | $1$ | $0$ |
| mixed | $1$ | $-\frac{q - q^{-1}}{2}$ |
| $00$ | $1$ | $-(q - q^{-1})$ |

2. **(No universal core.)** The three target-flip amplitudes are **distinct** for $q > 0$, $q \neq 1$. With $\hbar_\times = q - q^{-1}$,
$$
  P_{\mathrm{flip}}(11) = -\tfrac{\hbar_\times}{2}\bigl(z^2 + 1\bigr), \qquad P_{\mathrm{flip}}(\text{mixed}) = -\tfrac{\hbar_\times}{8}\bigl(3\hbar_\times^2 - 6\hbar_\times z + 4z^2 + 4\bigr), \qquad P_{\mathrm{flip}}(00) = -\tfrac{\hbar_\times}{2}\bigl(2\hbar_\times^2 - 3\hbar_\times z + z^2 + 1\bigr) .
$$
There is no factorisation $P_{\mathrm{flip}} = c\,\Phi$ with $c$ a crossing coefficient and $\Phi$ a control-independent core: since $c = 1$ for every crossing type, such a factorisation would force the three to coincide, and the type-dependence resides in $d$.

3. **(Both controls of type $1$.)** With Markov parameter $z = q^3/(q^2+1)$,
$$
  P_{7,6}(q) = -\,\frac{(q-1)(q+1)\bigl(q^{6} + q^{4} + 2q^{2} + 1\bigr)}{2q\,(q^{2}+1)^{2}}.
$$

4. **(No antisymmetry.)** With each entry taken from its own input column, $P_{6,7} \neq -P_{7,6}$:
$$
  P_{6,7}(q) = \frac{(q-1)(q+1)\bigl(2q^{6} + q^{4} + q^{2} + 1\bigr)}{2q\,(q^{2}+1)^{2}} .
$$

5. **(:refterm[Classical limit]{#meqou-foundations:classical-limit-functor}.)** Every target-flip amplitude vanishes as $q \to 1$: each carries the factor $(q-1)$.

6. **(Toffoli diagonals.)** The diagonal is $\hat V_0 \hat V_1$ with $\hat V_i = z\,a_i + b_i$ and $(a_i, b_i)$ rational in $q$. For the types $(1,1,1)$ every crossing has $(c,d) = (1,0)$, giving $P_{7,7}(q) = z + \hbar_\times z^2$ with $\hbar_\times = q - q^{-1}$. At $z = q^3/(q^2+1)$, the odd- and even-channel diagonal entries are
$$
  P_{7,7}(q) = \frac{q^3(q^4 + 1)}{(q^2 + 1)^2},
  \qquad
  P_{6,6}(q) = \frac{\bigl(q^{4}+1\bigr)\bigl(q^{4}+q^{2}+2\bigr)}{4q\,(q^{2}+1)^{2}},
$$
whose numerators have no positive real root. Thus **both diagonal entries are strictly positive for every $q > 0$**.
