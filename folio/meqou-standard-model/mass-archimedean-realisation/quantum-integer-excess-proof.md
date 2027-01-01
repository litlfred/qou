Item 1 says how fast the steps between consecutive quantum integers grow. Item 2 adds up those steps and compares them with the constant step $1$ of the ordinary integers.

*Item 1.* The recurrence $[n+2]_q = (q + q^{-1})[n+1]_q - [n]_q$ rearranges to the identity.

*Item 2.* Put $p = q + q^{-1} - 2$. For $q > 1$ one has $q\,p = (q - 1)^2 > 0$, so $p > 0$. Let $d_n = [n+1]_q - [n]_q$. Then $d_0 = 1$, and item 1 gives $d_{n+1} = d_n + p\,[n+1]_q$. By induction $[n+1]_q > 0$ and $d_n \geq 1$, with $d_n > 1$ for $n \geq 1$. Summing the steps, $[A]_q = d_0 + \dots + d_{A-1} > A$ for $A \geq 2$.

For the comparison, let $p_1, p_2$ be the values of $p$ at $q_1, q_2$. Then $q_1q_2\,(p_2 - p_1) = (q_2 - q_1)(q_1q_2 - 1) \geq 0$, so $p_1 \leq p_2$. Running the same induction on both sequences, larger $p$ gives steps at least as large, so $[n]_{q_1} \leq [n]_{q_2}$ for every $n$. $\square$
