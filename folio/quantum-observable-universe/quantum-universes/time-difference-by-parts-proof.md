A difference is a step minus the identity. So moving a difference across the pairing means moving the step, and then accounting for the term $\int ab$. If the step moves across by itself, that term is subtracted on both sides. If the step acts on both factors at once, the term changes sides, and this gives the minus sign.

*Item 1.* The integral ends at $\emptystrand$, and the unit has no time. So a turn of $a$ slides through $I$ and disappears, $I \circ T_A = I$.

*Item 2.* Subtract $\int ab$ from both sides of $\int (Ta)\, b = \int a\, (Tb)$. The same term is subtracted on the left, where it completes $d_T a$, and on the right, where it completes $d_T b$, so no sign appears.

*Item 3.* Now the step acts on both factors at once, and the two sides are completed by different terms:

$$
  \int (\varphi(a) - a)\, \varphi(b) = \int \varphi(a)\,\varphi(b) - \int a\, \varphi(b) = \int ab - \int a\, \varphi(b) = - \int a\, (\varphi(b) - b) .
$$

  The product $\int ab$ comes from the invariance of the pairing, and it enters with the opposite sign to the one it has in item 2.

*Item 4.* If $T_A = \mathrm{id}$, the second hypothesis is braided symmetry itself. Conversely, let the pairing be braided symmetric. Then the braiding can be dropped from the second hypothesis, and what remains is $\int (Ta)\, b = \int ab$. Nondegeneracy gives $T_A = \mathrm{id}_A$, which is $d_T = 0$. $\square$
