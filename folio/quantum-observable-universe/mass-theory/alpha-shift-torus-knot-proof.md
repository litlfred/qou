The torus braid is a power of the Coxeter element $\gamma = \sigma_1\sigma_2\cdots\sigma_{p-1}$, and $\gamma^p$ is the full twist $\Delta^2$, which is central in the Hecke algebra. On each irreducible $V_\lambda$ the full twist is therefore a scalar, a single power of $q$ fixed by the contents of $\lambda$, and that power controls the $q$-adic size of every eigenvalue of $\gamma$. The pole order of $\chi_\lambda(\beta_{p,k}) = \chi_\lambda(\gamma^k)$ is then bounded by a linear function of the content sum of $\lambda$, and the alternating shape $(1^p)$, which has the smallest content sum, wins.

**The alternating channel.** The quadratic relation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ leaves each generator two possible eigenvalues, $q$ and $-q^{-1}$. On the one-dimensional module $V_{(1^p)}$ every $\sigma_i$ acts by the scalar $-q^{-1}$; in the seminormal construction this is the axial distance $-1$ between consecutive entries of the single column tableau. The braid $\beta_{p,k}$ is a word of length $k(p-1)$, so

$$
  \chi_{(1^p)}(\beta_{p,k})
  \;=\;
  (-q^{-1})^{k(p-1)}
  \;=\;
  (-1)^{k(p-1)} \, q^{-k(p-1)} ,
$$

a single Laurent monomial with pole order exactly $k(p-1)$ at $q = 0$. This proves item 1.

**The full twist on $V_\lambda$.** Let $L_j = \sigma_{j-1}\cdots\sigma_1\sigma_1\cdots\sigma_{j-1}$ be the Jucys–Murphy elements of $H_p(q)$. On the seminormal basis vector of a standard tableau $T$ of shape $\lambda$, $L_j$ acts by $q^{2c_T(j)}$, where $c_T(j)$ is the content of the box holding $j$. The full twist is the product $\Delta^2 = L_2 L_3 \cdots L_p$, so it acts on $V_\lambda$ by the scalar

$$
  \Delta^2\big|_{V_\lambda} = q^{2c(\lambda)},
  \qquad
  c(\lambda) = \sum_{b \in \lambda} c(b),
$$

the same for every tableau, as centrality requires. For $\lambda = (1^p)$ this is $q^{-p(p-1)}$, in agreement with the monomial above at $k = p$.

**Bounding every channel.** Work in the field of Puiseux series in $q$, where the $q$-adic valuation $v$ extends uniquely to the algebraic closure of $\mathbb{Q}(q)$. Since $\gamma^p = \Delta^2$, every eigenvalue $\mu$ of $\gamma$ on $V_\lambda$ satisfies $\mu^p = q^{2c(\lambda)}$, so $v(\mu) = 2c(\lambda)/p$. The character $\chi_\lambda(\gamma^k)$ is the sum of the $k$-th powers of these eigenvalues, and the valuation of a sum is at least the smallest valuation of its terms:

$$
  v\bigl(\chi_\lambda(\beta_{p,k})\bigr) \;\geq\; \frac{2k\,c(\lambda)}{p},
  \qquad\text{so}\qquad
  \mathrm{ord}^{(-)}_{q=0}\,\chi_\lambda(\beta_{p,k}) \;\leq\; -\frac{2k\,c(\lambda)}{p}.
$$

Among all $\lambda \vdash p$ the content sum is smallest for the single column, $c\bigl((1^p)\bigr) = -p(p-1)/2$, and every other shape has a strictly larger content sum, since moving a box up and to the right raises its content. For $\lambda \neq (1^p)$ the bound is therefore strictly less than $k(p-1)$, while $(1^p)$ attains $k(p-1)$ exactly. Hence $V_{(1^p)}$ is the unique maximiser and $\alpha_{\mathrm{shift}}(\beta_{p,k}) = k(p-1)$.

For the trivial channel the bound is attained with the opposite sign: $c\bigl((p)\bigr) = p(p-1)/2$ and $\chi_{(p)}(\beta_{p,k}) = q^{k(p-1)}$, with no pole. The argument uses neither $\gcd(p,k) = 1$ nor the particular values of $(p,k)$, so it holds for every $p, k \geq 1$; for the six test pairs of item 2 the exact characters in [the table of test pairs](#tbl:alpha-shift-torus-knot-table-data) agree with it. The whole argument, including the scalar action of the full twist and the valuation bound, is formalised without hypotheses on the representation (Lean `alpha_shift_torus_knot_seminormal`). $\square$
