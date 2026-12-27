Put $g(s) = L\binom{2M}{M-s} - L\binom{2M}{M}$, so $g(0) = 0$, and use induction on $s$. For $s < M$,
$$
  \binom{2M}{M-s-1} = \binom{2M}{M-s}\,r, \qquad r = \frac{M-s}{M+s+1} > 0,
$$
so $g(s+1) = g(s) + L(r)$. Since
$$
  r - 1 = -\frac{2s+1}{M+s+1}, \qquad 1 - r^{-1} = -\frac{2s+1}{M-s},
$$
the hypothesis on $L$ bounds $L(r)$ by these two numbers.

*Upper bound.* By induction $g(s) \le -s^2/(M+s) \le -s^2/(M+s+1)$. Hence
$$
  g(s+1) \le -\frac{s^2 + 2s + 1}{M+s+1} = -\frac{(s+1)^2}{M + (s+1)} .
$$

*Lower bound.* By induction $g(s) \ge -s^2/(M-s+1) \ge -s^2/(M-s)$. Hence
$$
  g(s+1) \ge -\frac{s^2 + 2s + 1}{M-s} = -\frac{(s+1)^2}{M - (s+1) + 1} . \qquad \square
$$
