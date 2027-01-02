The idea is that the rank function of a permutation that increases along a row is known inside the row from its values at the two ends.

Let $\Lambda_i = \lambda_1 + \dots + \lambda_i$. For a permutation $w$ let $r_w(k, m)$ be the number of $x \le k$ with $w(x) \le m$. By [the rank criterion](#prop:bruhat-order-by-ranks), $w_{\mathfrak s} \le w_{\mathfrak t}$ means $r_{w_{\mathfrak t}}(k, m) \le r_{w_{\mathfrak s}}(k, m)$ for all $k$ and $m$. The first $i$ rows are the positions $1, \dots, \Lambda_i$, so
$$
  N_{\mathfrak t}(i, m) = r_{w_{\mathfrak t}}(\Lambda_i, m) .
$$
So dominance is the same inequality, but only for $k = \Lambda_0, \Lambda_1, \dots, \Lambda_r$. So $w_{\mathfrak s} \le w_{\mathfrak t}$ implies dominance, for all tableaux.

For the other let $\mathfrak s$ dominate $\mathfrak t$, and let $\Lambda_{i-1} \le k \le \Lambda_i$. For every permutation $w$,
$$
  r_w(k, m) \le \min\bigl(r_w(\Lambda_{i-1}, m) + k - \Lambda_{i-1},\; r_w(\Lambda_i, m)\bigr) ,
$$
because $r_w$ grows by $0$ or $1$ at each step in $k$. If $w$ increases on the positions $\Lambda_{i-1} + 1, \dots, \Lambda_i$, this is an equality: the steps are first all $1$, while $w(x) \le m$, and then all $0$. So
$$
  r_{w_{\mathfrak t}}(k, m) \le \min\bigl(r_{w_{\mathfrak t}}(\Lambda_{i-1}, m) + k - \Lambda_{i-1},\; r_{w_{\mathfrak t}}(\Lambda_i, m)\bigr)
  \le \min\bigl(r_{w_{\mathfrak s}}(\Lambda_{i-1}, m) + k - \Lambda_{i-1},\; r_{w_{\mathfrak s}}(\Lambda_i, m)\bigr) = r_{w_{\mathfrak s}}(k, m) .
$$
The last equality uses that $\mathfrak s$ is row-standard. Nothing is used about $\mathfrak t$.
