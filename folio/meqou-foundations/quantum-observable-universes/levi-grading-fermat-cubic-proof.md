*Item 1.* Solving the two linear conditions gives $y_L = -3 y_Q$ and $y_d = -2 y_Q - y_u$. Substituting both into $6 y_Q^3 + 3 y_u^3 + 3 y_d^3 + 2 y_L^3 + y_e^3$ and expanding yields $y_e^3 + (y_u - 2 y_Q)^3 - (y_u + 4 y_Q)^3$ as an exact polynomial identity over any commutative ring $K$.

*Item 2.* Over $\mathbb{Q}$, set $a = y_e$, $b = y_u - 2 y_Q$, and $c = y_u + 4 y_Q$, so that $a^3 + b^3 = c^3$. Clearing denominators and applying Fermat's Last Theorem for exponent $3$ forces $abc = 0$:
- If $a = 0$, then $b^3 = c^3$, hence $b = c$ by injectivity of cubing on $\mathbb{Q}$, giving $6 y_Q = 0$, i.e. $y_Q = 0$, and therefore $y_L = 0$ and $y_d = -y_u$ (the vector-like family).
- If $b = 0$, then $a = c$, giving $y_u = 2 y_Q$, $y_e = 6 y_Q$, and $y_d = -4 y_Q$.
- If $c = 0$, then $a = -b$, giving $y_u = -4 y_Q$, $y_e = 6 y_Q$, and $y_d = 2 y_Q$.

Conversely, direct substitution verifies all three balance equations for every solution in either family.

*Item 3.* Direct substitution in both families of item 2 gives $6 y_Q + 3 y_u + 3 y_d + 2 y_L + y_e = 0$. $\square$
