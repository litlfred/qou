*Part 1* is proved by induction on $n$. For $n = 0$ both sides equal $2$. Suppose the bound holds for $k$. Multiplying it by $1 + s \ge 0$ preserves it, so
$$
  2\,(1 + s)^{k+1} \ge (1 + s)\bigl(2 + 2 k s + k (k - 1) s^2\bigr) = 2 + 2 (k + 1) s + (k + 1) k\, s^2 + k (k - 1)\, s^3 ,
$$
where the right-hand side is expanded and the $s^2$ terms $k(k-1) + 2k = (k+1)k$ are collected. The last term is non-negative: $s^3 \ge 0$, and $k (k - 1) \ge 0$ for every natural number $k$ (it is $0$ for $k = 0$ and a product of non-negatives for $k \ge 1$). Dropping it leaves the bound for $k + 1$.

*Part 2.* The idea is that the hypothesis $32 < (n-1)\gamma^4$ forces $(1+s)^n$ above $n + 1$, which leaves no room for $\kappa \ge 1$. First, $4 s = \gamma^2 \ge 0$ gives $s \ge 0$, and squaring gives $\gamma^4 = 16 s^2$, so the hypothesis reads $2 < (n - 1)\, s^2$. This forces $n - 1 > 0$, since otherwise $(n - 1) s^2 \le 0$; in particular $n > 0$. Part 1 now gives
$$
  2\,(1 + s)^n \ge 2 + 2 n s + n \cdot (n - 1) s^2 > 2 + 0 + 2 n ,
$$
using $n s \ge 0$ and $n \cdot (n-1)s^2 > 2 n$ (multiply $(n-1)s^2 > 2$ by $n > 0$). Hence $(1 + s)^n > n + 1$. If $\kappa \ge 1$, then, since $(1 + s)^n > 0$, one would get $\kappa (1 + s)^n \ge (1 + s)^n > n + 1$, contradicting the hypothesis. So $\kappa < 1$.

*Part 3.* Here the hypothesis $(n+1)\gamma^2 < 4$ keeps $s$ small, and Bernoulli's inequality bounds $p$ from below. As in part 2, $s \ge 0$, and substituting $\gamma^2 = 4 s$ gives $(n + 1) s < 1$; since $(n+1)s \ge s$, also $s < 1$. Bernoulli's inequality $(1 + h)^n \ge 1 + n h$, valid in an ordered ring for $h \ge -2$, applied with $h = -s$ gives $(1 - s)^n \ge 1 - n s$. Since $0 \le 1 - s \le p_1$ and raising to the $n$-th power is monotone on non-negative elements, $(1 - s)^n \le p_1^{\,n} \le p$. So $p \ge 1 - n s$, and
$$
  (n + 1)(1 - n s) = (n + 1) - n \cdot (n + 1) s > (n + 1) - n = 1 ,
$$
because $n \cdot (n+1)s < n$ follows from $(n+1)s < 1$ and $n \ge 1 > 0$. Multiplying $p \ge 1 - n s$ by $n + 1 > 0$ gives $(n + 1) p \ge (n+1)(1 - ns) > 1$.

*Parts 4 and 5* each come from one identity that splits the gap between two indices at $t\mu^\star$ into the gap at $0$ or at $\mu^\star$ plus a correction of known sign. Write $\ell_j(\nu) = c_j - \nu \cdot x_j$, so $\ell_j(t \mu^\star) = c_j - t\,(\mu^\star \cdot x_j)$. For part 4, expanding both sides shows that for $j \ne a$
$$
  \ell_j(t\mu^\star) - \ell_a(t\mu^\star) = (1 - t)\,(c_j - c_a) + t\,\bigl(\ell_j(\mu^\star) - \ell_a(\mu^\star)\bigr) ,
$$
the interpolation between the gap $c_j - c_a$ at $0$ and the gap at $\mu^\star$. The first term is positive, as a product of $1 - t > 0$ and $c_j - c_a > 0$; the second is non-negative, as a product of $t \ge 0$ and a non-negative gap. So $\ell_a(t\mu^\star) < \ell_j(t\mu^\star)$, which is membership in $\mathcal{C}_a$. For part 5, for $j \ne i$
$$
  \ell_j(t\mu^\star) - \ell_i(t\mu^\star) = \bigl(\ell_j(\mu^\star) - \ell_i(\mu^\star)\bigr) + (t - 1)\,\bigl(\mu^\star \cdot x_i - \mu^\star \cdot x_j\bigr) ,
$$
where the first term is non-negative by hypothesis and the second is positive as a product of $t - 1 > 0$ and a positive difference. So $\ell_i(t\mu^\star) < \ell_j(t\mu^\star)$, which is membership in $\mathcal{C}_i$.

*Part 6.* Let $t_1 \le t_2$ in $[0, 1]$; one shows $g(t_1 \mu^\star) \le g(t_2 \mu^\star)$. By Proposition \ref{prop:lagrangian-dual-function} (part 1) some index $j$ is active at $t_2 \mu^\star$, so $g(t_2\mu^\star) = c_j - t_2 r$ with $r = \mu^\star \cdot x_j$. Two upper bounds on $g(t_1 \mu^\star)$ are available: $g(t_1\mu^\star) \le c_j - t_1 r$, by part 1 of that proposition, and $g(t_1\mu^\star) \le g(\mu^\star) \le c_j - r$, by maximality of $\mu^\star$ and part 1 again. Which one suffices depends on the sign of $r$. If $r \le 0$, then $(t_2 - t_1)\, r \le 0$, so $c_j - t_1 r \le c_j - t_2 r$ and the first bound gives the claim. If $r \ge 0$, then $(1 - t_2)\, r \ge 0$, so $c_j - r \le c_j - t_2 r$ and the second bound gives it. In words: the line $t \mapsto c_j - t r$ that touches $g$ at $t_2$ is either non-decreasing in $t$, and then its value at $t_1$ already bounds $g(t_1\mu^\star)$, or non-increasing, and then its value at $t_2$ is at least its value at $t = 1$, which bounds $g(\mu^\star) \ge g(t_1\mu^\star)$.
