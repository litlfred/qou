Because we have a cancellation of the terms of $f_i$ involving $\alpha$ we have
that $\sum_i c_i = 0$. Then:

```tex
\begin{align*}
f &= c_1 f_1 + \cdots + c_n f_n \\
  &= c_1 a_1 \left( \frac{1}{a_1} f_1 \right) + \cdots + c_n a_n \left( \frac{1}{a_n} f_n \right) \\
  &= c_1 a_1 \left( \frac{1}{a_1} f_1 - \frac{1}{a_2} f_2 \right)
   + (c_1 a_1 + c_2 a_2) \left( \frac{1}{a_2} f_2 - \frac{1}{a_3} f_3 \right) + \cdots \\
  &\qquad + (c_1 a_1 + \cdots + c_{n-1} a_{n-1}) \left( \frac{1}{a_{n-1}} f_{n-1} - \frac{1}{a_n} f_n \right)
   + (c_1 a_1 + \cdots + c_n a_n) \frac{1}{a_n} f_n \\
  &= c_1 a_1 S_{1,2} + (c_1 a_1 + c_2 a_2) S_{2,3} + \cdots \\
  &\qquad + (c_1 a_1 + \cdots + c_{n-1} a_{n-1}) S_{n-1,n} + 0 \, \frac{1}{a_n} f_n
\end{align*}
```

which gives the desired result.

*Editorial notes.* (a) The source writes "$c_1 a_1 + \cdots c_{n-1} a_{n-1}$"
and "$c_1 a_1 + \cdots c_n a_n$"; the missing $+$ is written. (b) The first
sentence is kept as printed: it states $\sum_i c_i = 0$, while the last line of
the computation uses $c_1 a_1 + \cdots + c_n a_n = 0$, the coefficient of
$\alpha$ in $f$. **Settled 2026-11-29 (delegated by the author):** The hypothesis is read as $c_1 a_1 + \cdots + c_n a_n = 0$, as the proof uses.
