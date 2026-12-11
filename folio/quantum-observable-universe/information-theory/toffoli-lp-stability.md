Let $T_q \in H_3(q)$ be the $q$-Toffoli element on a three-strand nuclear braid, with crossing parameter $\hbar_\times = q - q^{-1}$ and canonical Markov parameter $z = q^3/(q^2+1)$. Let $G = (\mathrm{tr}_M(b_i \cdot b_j))_{i,j}$ be the six-channel Gram matrix in the normal-form basis $\{b_i\}_{i=1}^6 = \{1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$, and write $T_q = \sum_{i=1}^{6} t_i(q)\,b_i$. Then:

1. **(Amplitude signs and zeros.)** With $z = q^3/(q^2+1)$, the four Toffoli transition and diagonal amplitudes ([Toffoli transfer matrix](#prop:toffoli-transfer-matrix)) are

$$
  P_{6,6}(q) = \frac{(q^4+1)(q^4+q^2+2)}{4q(q^2+1)^2},
  \qquad
  P_{7,7}(q) = \frac{q^3(q^4+1)}{(q^2+1)^2},
$$

$$
  P_{7,6}(q) = -\frac{(q-1)(q+1)(q^6+q^4+2q^2+1)}{2q(q^2+1)^2},
  \qquad
  P_{6,7}(q) = \frac{(q-1)(q+1)(2q^6+q^4+q^2+1)}{2q(q^2+1)^2}.
$$

Both diagonal amplitudes are strictly positive for all $q > 0$. Because both sextic factors are strictly positive on $\mathbb{R}$, each off-diagonal amplitude vanishes on $(0,\infty)$ solely at $q = 1$, with $P_{7,6}(q) < 0 < P_{6,7}(q)$ throughout $q > 1$ — including the :refterm[aether]{#aether} value — and antisymmetry defect $P_{7,6}(q) + P_{6,7}(q) = q(q-1)^2(q+1)^2/(2(q^2+1)) > 0$ everywhere away from the :refterm[classical limit]{#classical-limit-functor} $q = 1$.

2. **(Operator threshold.)** On $(0,\infty)$ the amplitude family has a single zero at $q = 1$, summarized in [Table 1](#tbl:toffoli-lp-stability-table1-data), where $(q - 1)$ annihilates both off-diagonal channels and $P_{7,7}(1) = 1/2$.

3. **(Radical-quotient conditioning.)** Because the three-row Ocneanu weight vanishes ($y_{(1^3)} = 0$) at $z = q^3/(q^2+1)$, the six-dimensional bilinear Gram matrix $G(q)$ has a one-dimensional radical $\ker G(q) = \mathrm{span}\{(1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})\}$, negative eigenvalue $\lambda_{\min}(G(q_0)) \approx -0.752702$, and infinite full-space condition number. Passing to the five-dimensional Temperley--Lieb quotient $H_3(q)/\ker G(q)$ — the same radical quotient entering Term 4 of the six-term :refterm[mass identity]{#mass-identity} — yields the finite quotient condition number

$$
  \kappa_{\mathrm{quot}}(\mathrm{G}(q))
  \;=\;
  \frac{\lambda_{\max}(G(q))}{\min_{\lambda \neq 0} |\lambda(G(q))|}
  \;=\;
  \frac{(q^2+1)(q^8+q^6+2q^4+q^2+1)}{q^4+q^2+1}
  \;\approx\; 5.620204 \quad (q = q_0),
$$

while the Gram pairing $G\vec{t}(q)$ is invariant under translations along $\ker G(q)$ ([LP-dual stability](#prop:lp-dual-stability)).

4. **(Direct LP-cone positivity and degree-2 amplitude relation.)** Constructing $T_q$ directly from the :refterm[crossing coefficients]{#chebyshev-torus-coefficients} $C_{ij} = c_j\sigma_i + d_j$ reduced by $\sigma_i^2 = \hbar_\times\sigma_i + 1$ gives, for the all-proton ordering $(1,1,1)$,

$$
  T_q \;=\; \sigma_1 \;+\; \hbar_\times\,\sigma_0\sigma_1,
  \qquad \vec{t}(q) = (0, 0, 1, \hbar_\times, 0, 0).
$$

For every $q > 1$, all six components of $G\vec{t}(q)$ are strictly positive across **all eight** strand-type orderings $k \in \{0,\dots,7\}$. At $q_0 \approx 1.1100$ this gives $\min_i (G\vec{t}_{(1,1,1)}(q_0))_i \approx +0.519882$ and $\min_{k,i} (G\vec{t}_k(q_0))_i \approx +0.162915$, with the Hecke $*$-Gram vector $S\vec{t}(q_0)$ likewise positive ([Table 2](#tbl:toffoli-lp-stability-table2-data)).

On the all-proton ordering, rows $0$, $2$ and $3$ of $G\vec{t}(q)$ are strictly positive for all $q > 0$; rows $1$ and $4$ carry the factor $q^6 + q^2 - 1$ and are strictly positive for $q \geq 9/10$; and feasibility of $G\vec{t}(q) \geq 0$ holds exactly for $q \geq q_c$, set by row $5$, the longest-word channel $b_6 = \sigma_0\sigma_1\sigma_0$:

$$
  (G\vec{t})_5(q) \;=\; \frac{q^{10}+q^{6}-q^{4}+q^{2}-1}{(q^2+1)^2}.
$$

Substituting $u = q^2$ gives the strictly increasing quintic $u^5 + u^3 - u^2 + u - 1$ on $[0,\infty)$, which is negative at $q = 1/2$, positive at $q = 9/10$, and has a unique positive root at $q_c \approx 0.8944802929 < 1$. In particular, $(G\vec{t})_5(q) > 0$ for every $q \geq 9/10$, including $q = 1$ and $q_0$.

Comparing zero sets and sign factors separates $(G\vec{t})_5(q)$ from any monomial product of $P_{7,7}(q) W_{\mathrm{std}}(q)$ with $P_{7,6}(q)$:
- Since $\hbar_\times = (q-1)(q+1)/q$, the forward flip amplitude factors as

$$
  P_{7,6}(q) \;=\; -\,\hbar_\times \cdot \frac{q^6+q^4+2q^2+1}{2(q^2+1)^2},
$$

  so $P_{7,6}(q)\,\hbar_\times \leq 0$ for all $q > 0$: on $q > 1$ the normal-form coordinate $\hbar_\times > 0$ is positive while $P_{7,6}(q) < 0$ is negative, and on $0 < q < 1$ their signs reverse.
- Across $[1/2, 9/10]$, $(G\vec{t})_5(q)$ changes sign at $q_c$, whereas $P_{7,7}(q)W_{\mathrm{std}}(q) = (q^7+q^3)/(q^4+4q^2+1)$ and $P_{7,6}(q)$ remain strictly positive throughout $[1/2, 9/10]$ (with $P_{7,6}$ vanishing only at $q = 1 \neq q_c$). Thus $(G\vec{t})_5$ is not a monomial times a sign in the amplitudes.

Instead, $(G\vec{t})_5$ lies in the **degree-2 polynomial subring** generated by the diagonal amplitudes $M_{00}(q) = (q^4+1)/(q^3(q^2+1)^2)$, $M_{33}(q) = q(q^2+1)/4$, $M_{44}(q) = (q^2+1)/(4q^3)$, and $P_{7,7}(q)$ (a codimension-6 subspace of the 21-dimensional numerator space over $q^6(q^2+1)^4$):

```tex
\[
\begin{aligned}
  (G\vec t)_5 \;={}& -\tfrac{4}{9}
  \;+\; \tfrac{5}{36}M_{00}^2 \;-\; \tfrac{20}{3}M_{00}M_{33} \;-\; \tfrac{10}{9}M_{00}M_{44} \;+\; \tfrac{5}{18}M_{00}P_{7,7} \\
  &\;-\; \tfrac{28}{9}M_{33}^2 \;+\; \tfrac{20}{3}M_{33}M_{44} \;+\; \tfrac{38}{9}M_{33}P_{7,7} \;+\; \tfrac{20}{9}M_{44}^2 \;+\; \tfrac{5}{36}P_{7,7}^2 .
\end{aligned}
\]
```

In the intrinsic Markov and Hecke coordinates $(z, \hbar_\times)$, where $\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = \hbar_\times z^2 + z$, the same channel is an integral polynomial of minimal total degree $6$,

$$
  (G\vec{t})_5 \;=\; z^2 \;+\; 2\hbar_\times z \;+\; 3\hbar_\times^2 z^2 \;+\; \hbar_\times^3 z \;+\; \hbar_\times^4 z^2 ,
$$

unique modulo the irreducible degree-4 curve relation

$$
  \hbar_\times^3 z - \hbar_\times^2 z^2 + 4\hbar_\times z - 4z^2 + 1 \;=\; 0
  \qquad\Longleftrightarrow\qquad
  (q + q^{-1})^2 \, z(z - \hbar_\times) \;=\; 1 .
$$
