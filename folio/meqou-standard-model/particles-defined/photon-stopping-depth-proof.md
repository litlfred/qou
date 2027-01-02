The [proposition](#prop:photon-stopping-depth) rests on one observation: multiplying a permutation on the right by $s_i$ or by $s_is_{i+1}$ moves a single value to the right. Position by position, $ws_i$ exchanges the values at places $i$ and $i+1$, so the value $x$ at place $i$ moves one place to the right. In $ws_is_{i+1}$ the same value $x$ then moves one place further. Places and generators are numbered from $1$ here.

**A photon raises $\beta$ by at most one.** Passing from $w$ to $ws_i$ changes the order of two values only. The value $x$ that moves right may gain one larger value before it, and no other $r_v$ increases. So $r_v(ws_i) \le r_v(w)$ for $v \ne x$ and $r_x(ws_i) \le r_x(w) + 1$. Applying this twice, with the same moving value $x$, gives $r_v(ws_is_{i+1}) \le r_v(w)$ for $v \ne x$ and $r_x(ws_is_{i+1}) \le r_x(w) + 2$. Adding at most $2$ to $r_x$ adds at most $1$ to $\lceil r_x/2\rceil$. Hence

$$
  \beta(ws_i) \le \beta(w) + 1, \qquad \beta(ws_is_{i+1}) \le \beta(w) + 1 .
$$

The order of the two factors matters: in $ws_{i+1}s_i$ two different values move to the right, and $\beta$ can rise by $2$.

**$F_1^k$ lies in the span of the $T_w$ with $\beta(w) \le k$.** Let $D_k$ be that span. By the multiplication rule in the proof of [the length bound](#prop:photon-filtration-depth-bounds), $T_w\sigma_i$ is a combination of $T_w$ and $T_{ws_i}$. Applying the rule again, $T_w\sigma_i\sigma_{i+1}$ is a combination of the $T_u$ with $u \in \{w,\ ws_i,\ ws_{i+1},\ ws_is_{i+1}\}$. All of these have $\beta(u) \le \beta(w) + 1$. Since $\sigma_i\sigma_{i+1}^{-1} = \sigma_i\sigma_{i+1} - (q-q^{-1})\sigma_i$, this gives $D_kF_1 \subseteq D_{k+1}$. The identity has $\beta = 0$, so $1 \in D_0$, and induction gives $F_1^k \subseteq D_k$.

**$F_1^k$ contains every $T_w$ with $\beta(w) \le k$.** The induction is on $k$. If $w = 1$, then $T_w = 1 \in F_1^k$. If $w \ne 1$, some value has a larger value before it; let $x$ be the least such value, at place $p$. The value just before $x$ is larger than $x$. For suppose it were $u < x$. A larger value $y > x$ stands before $x$, hence before $u$, so $r_u(w) > 0$, which contradicts the choice of $x$. If $r_x(w) \ge 2$, the same argument with a second larger value shows that the value two places before $x$ is also larger than $x$.

If $r_x(w) = 1$, put $w' = ws_{p-1}$. This moves $x$ one place to the left past a larger value, so $r_x$ drops to $0$, no other $r_v$ increases, and $\beta(w') \le \beta(w) - 1$. The length drops by one, so $T_w = T_{w'}\sigma_{p-1}$. If $r_x(w) \ge 2$, put $w' = ws_{p-1}s_{p-2}$. Now $x$ moves two places to the left past two larger values, $r_x$ drops by $2$ and again $\beta(w') \le \beta(w) - 1$. The length drops by one at each step, so $T_w = T_{w'}\sigma_{p-2}\sigma_{p-1}$. In both cases $T_{w'} \in F_1^{k-1}$ by induction, and the remaining factor is in $F_1$, because $\sigma_i\sigma_{i+1} = \sigma_i\sigma_{i+1}^{-1} + (q-q^{-1})\sigma_i$. So $T_w \in F_1^k$.

The two inclusions give $F_1^k = D_k$, and the $T_w$ are linearly independent over $R$ \cite{iwahori1964}. This proves item 1. The same two steps on permutations alone show that $\beta(w)$ is the least number of factors $s_i$ or $s_is_{i+1}$ with product $w$.

**The largest value of $\beta$.** At most $n - v$ values are larger than $v$, so $r_v(w) \le n - v$. In the reversal every larger value stands before $v$, so there $r_v = n - v$ for all $v$ at once. Therefore

$$
  \beta(w) \;\le\; \sum_{r=0}^{n-1} \left\lceil \frac r2 \right\rceil \;=\; \left\lfloor \frac{n^2}{4} \right\rfloor ,
$$

with equality at the reversal; the sum is the staircase count in the proof of [the upper bound](#prop:photon-stopping-depth-upper-bound). By item 1, $F_1^k = H_n(q)$ exactly when every $\beta(w)$ is at most $k$, since the $T_w$ are a basis and $R \ne 0$. The least such $k$ is $\lfloor n^2/4\rfloor$. $\square$
