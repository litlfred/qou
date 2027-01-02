Write $D = T_1 + T_2 - T_1 T_2$ for the factor that multiplies $T_{12}$.

*Item 1.* Write $D = T_2 + T_1(1 - T_2)$. With $0 < T_2$ and $T_2 \le 1$ the second summand is non-negative and the first is positive, so $D > 0$. The defining equation then says $T_{12} D = T_1 T_2 > 0$, and a product of a positive $D$ with $T_{12}$ can only be positive if $T_{12}$ is. For the bound, suppose $T_{12} > T_1$. Multiplying by $D > 0$ gives $T_1 T_2 = T_{12} D > T_1 D$, that is $T_1\bigl(T_2 - D\bigr) > 0$. But $T_2 - D = -T_1(1 - T_2) \le 0$, so the left side is at most $0$, a contradiction. The bound $T_{12} \le T_2$ follows by exchanging the roles of $T_1$ and $T_2$, since the defining equation is symmetric in them.

*Item 2.* This is the identity behind "reflections add". Multiply the target $(\rho_1 + \rho_2)T_{12} = 1 - T_{12}$ by $T_1 T_2$ and substitute $\rho_1 T_1 = 1 - T_1$, $\rho_2 T_2 = 1 - T_2$: the left side becomes $T_{12}\bigl((1 - T_1)T_2 + (1 - T_2)T_1\bigr) = T_{12}(D - T_1 T_2)$, and the right side is $T_1 T_2 - T_{12} T_1 T_2$. These agree exactly when $T_{12} D = T_1 T_2$, which is the hypothesis. So the target holds after multiplication by $T_1 T_2$, and since $T_1 T_2 > 0$ under the hypotheses of item 1, that factor cancels.

*Item 3.* If $T_{12}(T_1 + T_2) = T_1 T_2$ also held, subtracting it from the defining equation would give $T_{12} T_1 T_2 = 0$. Item 1 makes all three factors positive, so this is impossible. In words: the contact term $-T_1 T_2$ in $D$ is what keeps the resistance of a single contact from being counted twice, so the naive sum of whole resistances $1/T_1 + 1/T_2$ is never the composite.

*Item 4.* Since $\rho \ge 0$, $1 + M\rho \ge 1 > 0$, and $(1 + M\rho)t_M = 1$ forces $t_M > 0$; then $t_M = 1 - M\rho\, t_M \le 1$. The reflection ratio of $t_M$ is $M\rho$, because $M\rho\, t_M = 1 - t_M$. Item 2 then predicts that composing $t_M$ with $t_1$ (ratio $\rho$) gives ratio $(M + 1)\rho$, which is the defining property of $t_{M+1}$; this is a polynomial identity after multiplying through by the positive factors $1 + M\rho$ and $1 + \rho$. Finally $t_M - t_{M+1} = \rho\, t_M t_{M+1} \ge 0$, so the chain transmission decreases with length, which is the Ohmic tail $t_M = 1/(1 + M\rho)$.

*Item 5.* Sum the bounds $0 \le T_i \le 1$ over $S$.

*Item 6.* Since $c_1 + c_2 > 0$ and $c_{12}(c_1 + c_2) = c_1 c_2 > 0$, $c_{12} > 0$. If $c_{12} > c_1$, then $c_1 c_2 = c_{12}(c_1 + c_2) > c_1(c_1 + c_2)$, so $0 > c_1^2$, which is false. $\blacksquare$
