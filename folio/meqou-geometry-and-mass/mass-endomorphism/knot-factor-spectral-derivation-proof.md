The $e_\lambda$ are orthogonal central idempotents, so
$e_\lambda x = x e_\lambda$ and $\chi_\mu(e_\lambda x) = \delta_{\lambda\mu}\,\chi_\lambda(x)$
for every $x \in A$. Hence

$$
  \tau(e_\lambda x) \;=\; \sum_\mu y_\mu\, \chi_\mu(e_\lambda x) \;=\; y_\lambda\, \chi_\lambda(x).
$$

With $x = \mathbf{1}$ this gives $w_\lambda = \tau(e_\lambda) = y_\lambda d_\lambda$, and
$\sum_\lambda w_\lambda = \tau\bigl(\sum_\lambda e_\lambda\bigr) = \tau(\mathbf{1}) = 1$.
With $x = \beta_\mathcal{K}^*$ and linearity of $\tau$,

$$
  \tau\bigl(\pi(\beta_\mathcal{K})\,\beta_\mathcal{K}^*\bigr)
  \;=\; \sum_\lambda \frac{\chi_\lambda(\beta_\mathcal{K})}{d_\lambda}\, y_\lambda\, \chi_\lambda(\beta_\mathcal{K}^*)
  \;=\; \sum_\lambda w_\lambda\, \frac{\chi_\lambda(\beta_\mathcal{K})\,\chi_\lambda(\beta_\mathcal{K}^*)}{d_\lambda^{\,2}}.
$$

Since $\chi_\lambda(\pi(x)) = \chi_\lambda(x)$, the same computation with $\pi(\beta_\mathcal{K}^*)$
in place of $\beta_\mathcal{K}^*$ gives the same sum. For $\beta_\mathcal{K} = \mathbf{1}$ every ratio is
$1$ and the sum is $\sum_\lambda w_\lambda = 1$.

**Vanishing on three-row blocks.** Let every $1 - q^{2k}$, $k \geq 1$, be a unit and let $z = q^3/(q^2+1)$, so that $\tau$ satisfies $\tau(u\,\sigma_{m-1}\,v) = z\,\tau(uv)$ for $u, v \in H_{m-1}(R,q)$ (the Markov property combined with cyclicity), and assume $n \geq 3$, the statement being vacuous otherwise. In $H_3(R, q) \subseteq A$ put

$$
  x \;=\; \sum_{w \in S_3} (-q^{-1})^{\ell(w)}\, \sigma_w
  \;=\; 1 - q^{-1}(\sigma_1 + \sigma_2) + q^{-2}(\sigma_1\sigma_2 + \sigma_2\sigma_1) - q^{-3}\sigma_1\sigma_2\sigma_1 .
$$

Using $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ one checks $\sigma_i x = x \sigma_i = -q^{-1} x$ for $i = 1, 2$, so $x y = y x = \varepsilon(y)\,x$ for $y \in H_3$, where $\varepsilon$ is the sign character $\sigma_i \mapsto -q^{-1}$. In particular $x^2 = \varepsilon(x)\,x$ with $\varepsilon(x) = 1 + 2q^{-2} + 2q^{-4} + q^{-6} = (1 + q^{-2})(1 + q^{-2} + q^{-4})$. This is a unit, because $(1 - q^{-2})\,\varepsilon(x) (1 - q^{-2}) = (1 - q^{-4})(1 - q^{-6})$, so $x/\varepsilon(x)$ is the central idempotent of the sign block $(1^3)$ of $H_3$.

*Step 1: $\tau(x) = 0$.* The Markov property gives $\tau(\sigma_i) = z$, $\tau(\sigma_1\sigma_2) = \tau(\sigma_2\sigma_1) = z^2$, and $\tau(\sigma_1\sigma_2\sigma_1) = \tau(\sigma_1^2\sigma_2) = (q - q^{-1})z^2 + z$. With $t := z/q = q^2/(q^2+1)$,

$$
  \tau(x) = 1 - 2t + 2t^2 - (1 - q^{-2})t^2 - q^{-2}t = (1 - t)\bigl(1 - (1 + q^{-2})\,t\bigr),
$$

and $(1 + q^{-2})\,t = 1$, so $\tau(x) = 0$.

*Step 2: $\tau(x y) = 0$ for every $y \in A$.* Induct on the least $m \geq 3$ with $y \in H_m$. For $m = 3$, $\tau(xy) = \varepsilon(y)\,\tau(x) = 0$. For $m > 3$, write $y = a + \sum_i b_i\,\sigma_{m-1}\,c_i$ with $a, b_i, c_i \in H_{m-1}$; every word can be rewritten so that its top generator occurs at most once, by the first step of the proof of [the recursive reducer](#prop:markov-trace-recursive-reducer). Since $x b_i \in H_{m-1}$, the Markov property gives $\tau(xy) = \tau\bigl(x\,(a + z\sum_i b_i c_i)\bigr)$, and $a + z\sum_i b_i c_i \in H_{m-1}$, so the inductive hypothesis applies.

*Step 3: $w_\lambda = 0$ for $\lambda$ with at least three rows.* By Step 2 and cyclicity, $\tau$ vanishes on the two-sided ideal $A x A$. Since $A$ is semisimple, $A x A$ is the sum of the blocks $A e_\mu$ on whose module $V_\mu$ the element $x$ acts non-trivially, that is, those $\mu$ for which the restriction of $V_\mu$ to $H_3$ contains the sign module. In the seminormal basis of [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion), indexed by the standard tableaux of shape $\mu$, the generators of $H_3$ do not move the boxes with the entries $4, \dots, n$. So the restriction of $V_\mu$ to $H_3$ is a sum of copies of the $V_\nu$ with $\nu \vdash 3$, $\nu \subseteq \mu$, and each of these $\nu$ occurs. It contains the sign module $\nu = (1^3)$ exactly when $\mu$ has at least three rows. On a sign vector $x$ acts by the unit $\varepsilon(x)$, so $x$ generates the whole matrix block of such a $\mu$. Hence $e_\lambda \in A x A$ for such $\lambda$, and $w_\lambda = \tau(e_\lambda) = 0$; since $d_\lambda$ is a unit, also $y_\lambda = 0$.

**Scope.** The projection $\pi$ is essential. The uncentred entry $\tau(\beta_\mathcal{K}\,\beta_\mathcal{K}^*)$
equals $\sum_\lambda y_\lambda\,\chi_\lambda(\beta_\mathcal{K}\beta_\mathcal{K}^*)$, the character of a product,
which is not the product of characters unless one factor is central. Weighting that uncentred entry by $\dim_q^2 V_\lambda / [n]_q!$ would at $\beta_\mathcal{K} = \mathbf{1}$
require $1 = \sum_\lambda \dim_q^2 V_\lambda/[n]_q!$, which is not an identity in $q$ for $n \geq 2$: at $n = 2$ it reads $[2]_q = 2$. $\square$
