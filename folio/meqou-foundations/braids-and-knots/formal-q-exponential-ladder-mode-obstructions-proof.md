The first three values are $N_0 = 1$, $N_1 = 0$ and $N_2 = -(1-q)(1-q^2)$. A small number of modes cannot adjust to them freely.

**Item 1.** From $d r = N_1 = 0$ follows $N_2 = d r^2 = 0$. But $N_2$ is a unit.

**Item 2.** Put $e_1 = r_1 + r_2$ and $e_2 = r_1 r_2$. Both rates are roots of $X^2 - e_1 X + e_2$, so $N_{k+2} = e_1 N_{k+1} - e_2 N_k$ for all $k \ge 0$. For $k = 0$ the middle term vanishes, because $N_1 = 0$, and $N_2 = -e_2$. This is the first formula. For $k = 1$ the last term vanishes, and
$$
(1-q)(1-q^2)(1-q^3)\,c_3 = N_3 = e_1 N_2 = -e_1\,(1-q)(1-q^2).
$$
Cancelling the unit gives the second formula. For $k = 2$ one has $N_4 = e_1 N_3 - e_2 N_2$. Inserting $e_1$ and $e_2$ and cancelling the same unit gives the third.

**Item 3.** If both rates change sign, their product does not change: $\bar e_2 = e_2$. But $e_2 = (1-q)(1-q^2)$, and
$$
(1-q^{-1})(1-q^{-2}) = q^{-3}\,(1-q)(1-q^2).
$$
The two are equal only if $q^3 = 1$.

**Item 4.** The recursion passes from one coefficient to the next. For $k = 1$ it reads $c_2\,(1-q^2)(1-aq) = -q x\,c_1 = 0$, so $c_2 = 0$, and not $-1$. $\square$
