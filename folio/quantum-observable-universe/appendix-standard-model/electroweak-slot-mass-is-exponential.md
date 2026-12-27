*Let $R$ be a commutative ring and, for $m \ge 0$ and $h \in R$,*
$$
2P_m(h) \;=\; \sum_{j = 0}^{m} \binom{m + j}{2j} h^{2j}.
$$

1. *(Recurrence.) $2P_0 = 1$, $2P_1 = 1 + h^2$, and $2P_{m+2}(h) = (h^2 + 2)\,2P_{m+1}(h) - 2P_m(h)$.*
2. *(Laurent form.) If $q q^{-1} = 1$, then $(q + q^{-1})\,2P_m(q - q^{-1}) = q^{2m+1} + q^{-(2m+1)}$ for every $m$.*
3. *(Ratio bound.) Over a linearly and strictly ordered commutative ring, if $q q^{-1} = 1$, $1 \le q$ and $0 \le q^{-1} \le 1$, then with $M_m = (q + q^{-1})\,2P_m(q - q^{-1})$,*
$$
M_{m+s} \;\le\; 2\,q^{2s}\,M_m \qquad (m, s \ge 0).
$$

So the electroweak mass map on slots, read as $M_m$ (with $2P_m$ the slot polynomial of the [W/Z carrier](#conj:wz-carrier-fibre-surface-mass)), is $q^{2m+1} + q^{-(2m+1)}$: exponential in the slot index. A ratio $\mathcal R$ between two slot masses needs $2q^{2s} \ge \mathcal R$, so for $q > 1$ it needs at least $\log(\mathcal R/2)/(2\log q)$ slot steps: logarithmically many, not linearly many.
