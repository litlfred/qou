Everything rests on writing $\delta$ in shifted variables, where it becomes a polynomial with non-negative coefficients, or on two closed forms for $p = 2$:

$$
  \delta(2,q,r) = (q-2)(r-2) - 4, \qquad \delta(2,3,r) = r - 6 .
$$

*The case $p \ge 3$.* Put $p = 3 + a$, $q = 3 + b$, $r = 3 + c$ with $a, b, c \ge 0$. Expanding gives $\delta = a(bc + 2b + 2c + 3) + (3 + b)c + (3 + c)b$. Every term is non-negative, so $\delta \ge 0$. If $\delta = 0$, the terms $(3+b)c$ and $(3+c)b$ force $c = 0$ and $b = 0$, and then $3a = 0$ forces $a = 0$; so $\delta = 0$ only at $(3,3,3)$, where indeed $27 - 27 = 0$.

*Parts (i) and (ii).* When $p \ge 3$ the previous paragraph shows that $\delta$ is never negative and vanishes only at $(3,3,3)$. When $p = 2$, $\delta = (q-2)(r-2) - 4$. If $q = 2$ this is $-4 < 0$ for every $r$. If $q = 3$ it is $r - 6$, which is negative exactly for $r = 3, 4, 5$ and zero exactly for $r = 6$. If $q \ge 4$ then $r \ge 4$ and $(q-2)(r-2) \ge 4$, so $\delta \ge 0$, with equality only when $q - 2 = r - 2 = 2$, that is at $(2,4,4)$.

*Part (v).* Suppose $\delta > 0$ and $(p,q) \ne (2,3)$. One shows $20\,\delta - pqr \ge 0$ and find when it vanishes.

- If $p = 2$, then $q \ne 2$, because $\delta(2,2,r) = -4$, and $q \ne 3$ by hypothesis, so $q \ge 4$. If $q = 4$, then $\delta = 2r - 8 > 0$ gives $r \ge 5$, and with $r = 5 + c$ one finds $20\,\delta - 8r = 32c$. This is non-negative and zero exactly at $(2,4,5)$. If $q \ge 5$, put $q = 5 + b$, $r = 5 + c$; then $20\,\delta - 2qr = 18bc + 50b + 50c + 50 > 0$.
- If $p \ge 3$, then $(p,q,r) \ne (3,3,3)$ because $\delta(3,3,3) = 0$, so $r \ge 4$. With $p = 3 + a$, $q = 3 + b$, $r = 4 + c$, the difference $20\,\delta - pqr$ expands to $19abc + 56ab + 37ac + 88a + 37bc + 88b + 51c + 24$, which is at least $24 > 0$.

So $pqr \le 20\,\delta$ in every case, with equality only at $(2,4,5)$, where $20 \cdot 2 = 40 = 2 \cdot 4 \cdot 5$.

*Part (iii).* If $(p,q) = (2,3)$, then $\delta = r - 6 > 0$ gives $r \ge 7$, and $42\,\delta - 6r = 36(r - 7) \ge 0$, with equality exactly at $r = 7$. Otherwise part (v) gives $pqr \le 20\,\delta < 42\,\delta$, since $\delta > 0$; the inequality is strict, so equality cannot occur.

*Part (iv).* If $(p,q) = (2,3)$, then $r \ge 7$ as before and $r \ne 7$ by hypothesis, so $r \ge 8$, and $24\,\delta - 6r = 18(r - 8) \ge 0$, with equality exactly at $r = 8$. Otherwise $pqr \le 20\,\delta < 24\,\delta$ by part (v), again strictly.

Every step is an identity or an inequality between integers, and the Lean proof follows the same case split.
