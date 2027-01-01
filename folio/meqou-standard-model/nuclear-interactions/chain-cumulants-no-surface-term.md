*Let $K$ be a field and $\delta, \varepsilon \in K$. Let $\mathrm{TL}_n$ be the Temperley–Lieb algebra with generators $e_1, \dots, e_n$, $e_i^2 = \delta e_i$, and let $\tau$ be a Markov trace on the algebras $\mathrm{TL}_0 \subset \mathrm{TL}_1 \subset \cdots$: $\tau(1) = 1$, $\tau(xy) = \tau(yx)$, and $\tau(xe_n) = \varepsilon\,\tau(x)$ for $x \in \mathrm{TL}_{n-1}$. Put $S_n = \sum_{i=1}^n (e_i - \varepsilon)$, and let $\kappa_r(S_n)$ be the cumulants of the moments $\tau(S_n^k)$.*

*For every $R \ge 0$ and all $w_0, \dots, w_R \in K$ there are $f, g \in K$ with*
$$
  \sum_{r=0}^{R} w_r\,\kappa_r(S_n) = nf + g \qquad\text{for all } n \ge \lfloor R/2 \rfloor - 1 .
$$

The cumulants are defined by $m_{r+1} = \sum_{j=0}^{r}\binom rj \kappa_{j+1}m_{r-j}$ for the moments $m_k = \tau(S_n^k)$, and $\kappa_0 = 0$. If the field has characteristic $0$, the sum with $w_r = \beta^r/r!$ is the expansion of $\log\tau(e^{\beta S_n})$ to order $R$. This is (up to a factor) the free energy of a chain of $n$ crossings whose energy is the sum of the centred generators. For $n \ge \lfloor r/2\rfloor - 1$ the proof gives an explicit form,
$$
  \kappa_r(S_n) = \sum_{s=1}^{\lfloor r/2 \rfloor} (n - s + 1)\,W_r(s) ,
$$
where $W_r(s)$ is the contribution of the words that use exactly $s$ neighbouring generators.

*Reading.* Let $\psi_n$ be a function whose second difference $\psi_{n+2} - 2\psi_{n+1} + \psi_n$ is not zero for some $n \ge \lfloor R/2 \rfloor - 1$. If the sum above has the form $nf' - b\,\psi_n + g'$ at $n$, $n + 1$ and $n + 2$, then the second difference gives $b = 0$, and $f' = f$. The surface energy of [the semi-empirical formula](#prop:binding-per-nucleon-single-maximum) is such a function: $n^{2/3}$ is strictly concave. A chain has only two ends, and they give the constant $g$. So, at every finite order, a model that puts the nucleons on one chain of crossings gives an energy per nucleon that approaches its limit like $1/n$, and not like $n^{-1/3}$. The surface term has to come from the arrangement of the bonds in space.

> **Scope.** The result is for each finite order $R$, and the first $n$ grows with $R$. It says nothing about the sum of the full series. The bound is reached at $r = 4$: if $\delta\varepsilon = 1$, $\delta^2 \ne 1$ and the characteristic is $0$, then $\kappa_4(S_n)$ is not of the form $nf + g$ at $n = 0, 1, 2$.
