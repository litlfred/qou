The point is that pairing the cost vector with $v$ turns it back into a single trace, $\mathrm{tr}(uV)$, and the hypothesis makes that trace vanish whatever $u$ is. The dual constraint then pairs to $y_0 \sum_j v_j = 0$.

*Part 1.* Because $\mathrm{tr}$ is additive and $R$-homogeneous, and multiplication in the $R$-algebra $A$ is $R$-bilinear,
$$
  \sum_j t^u_j\, v_j \;=\; \sum_j v_j\, \mathrm{tr}(u\, b_j) \;=\; \sum_j \mathrm{tr}\bigl(u\,(v_j b_j)\bigr) \;=\; \mathrm{tr}\Bigl(u \sum_j v_j b_j\Bigr) \;=\; \mathrm{tr}(uV) .
$$
(Additivity gives $\mathrm{tr}(0) = 0$, so the empty sum causes no trouble.) The hypothesis with $a = u$ gives $\mathrm{tr}(uV) = 0$, so the pairing is $0$. The element $u$ enters only through $uV$, and the hypothesis covers every left multiple of $V$, which is why no choice of $u$ escapes.

*Part 2.* Multiply the dual constraint by $v_j$ and sum over $j$:
$$
  \sum_j t^u_j\, v_j \;=\; y_0 \sum_j v_j \;+\; \sum_j \sum_i s_i\, G_{ij}\, v_j .
$$
The left side is $0$ by part 1. In the double sum, exchange the order of summation: it becomes $\sum_i s_i \bigl(\sum_j G_{ij} v_j\bigr)$, and each inner sum is $0$ because $v$ is in the kernel of $G$. What remains is $y_0 \sum_j v_j = 0$. Since $\sum_j v_j \neq 0$ and $R$ has no zero divisors, $y_0 = 0$.

*Right insertion.* The same computation with $\mathrm{tr}(b_j\, u)$ gives $\sum_j t^u_j v_j = \mathrm{tr}(Vu)$, which vanishes by the right-hand hypothesis; part 2 is then word for word the same. $\square$

No order on $R$ and no division is used: the only cancellation is the last step, which needs only that $R$ has no zero divisors.
