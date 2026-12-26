Write $[n]$ for the quantum integer as a polynomial in $t = q + q^{-1}$, defined by $[0] = 0$, $[1] = 1$ and $[n+2] = t[n+1] - [n]$, so that $[n] = n$ at $t = 2$. A rule $m_X^2/m_\pi^2 = F(h_\pi, h_X)$ should give $1$ for the pion, so $F(h, h) = 1$. The five rules below are Clebsch–Gordan quantities of $V_a \otimes V_b$ divided by the same quantity at $b = a$, so they satisfy this. At $(a, b) = (3, 4)$, after clearing the denominator, none of them equals $[3][4]$ for all integers $t$:

1. total, $[b]/[a]$: $[4] = [3]\cdot[3][4]$ fails (`rule_total_ne`);
2. lowest channel, $[b - a + 1]$: $[2] = [3][4]$ fails (`rule_lowest_ne`);
3. highest channel, $[a + b - 1]/[2a - 1]$: $[6] = [5]\cdot[3][4]$ fails (`rule_highest_ne`);
4. lowest times highest, $[b - a + 1][a + b - 1]/[2a - 1]$: $[2][6] = [5]\cdot[3][4]$ fails (`rule_lowest_highest_ne`);
5. channel count, $\min(a, b)/a$: $\min(3, 4) \neq 3 \cdot [3][4]$ at $t = 2$ (`rule_count_ne`).

Each failure is shown at $t = 2$, where the five rules give $4/3$, $2$, $6/5$, $12/5$ and $1$, while $[3][4] = 12$. So no pion-normalised rule in this list turns the fusion reading of [the fusion remark](#rem:meson-fusion-reading-not-selected) into $[3][4]$.

> **Scope.** The five rules, the normalisation $F(h, h) = 1$ and the half-sums $h_\pi = 3$, $h_K = 4$ are choices, preregistered before the check. The list is not every possible rule. Choosing a weight per channel to reach $[3][4]$ would be a fit and is not considered. The measured $m_K^2/m_\pi^2 \approx 12$ is only a comparator.
