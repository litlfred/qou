Let $R$ be an integral domain, $Q \in R$, and $P = R[x_0, \dots, x_4]$. For $i = 0, 1, 2, 3$ let $s_i$ be the automorphism of $P$ that swaps $x_i$ and $x_{i+1}$, and define the *Demazure–Lusztig operator* \cite{lusztig1989-affine-hecke-graded}

$$
T_i f = (Q - 1)\,\frac{x_i f - x_{i+1}\, s_i f}{x_i - x_{i+1}} + s_i f .
$$

1. *Well defined.* For every $f \in P$ the quotient is a polynomial, so $T_i$ maps $P$ to $P$. It is additive, and $T_i(e_k f) = e_k\,T_i f$ for each elementary symmetric polynomial $e_k$.
2. *Hecke relations.* The operators satisfy the relations of the Iwahori–Hecke algebra $H_5(Q)$:
   $$
   T_i^2 = (Q - 1)\,T_i + Q, \qquad
   T_i T_{i+1} T_i = T_{i+1} T_i T_{i+1}, \qquad
   T_i T_j = T_j T_i \ \ (|i - j| \ge 2).
   $$
3. *The Bring cone.* Each $T_i$ maps the ideal $(e_1, e_2, e_3)$ into itself. So $H_5(Q)$ acts on $P/(e_1, e_2, e_3)$, the coordinate ring of the cone over Bring's curve.
4. *Classical limit.* At $Q = 1$, $T_i = s_i$, and the action is the permutation action of $S_5$.
