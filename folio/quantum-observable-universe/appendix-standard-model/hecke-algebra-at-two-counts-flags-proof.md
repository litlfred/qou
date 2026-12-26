The first identity counts the permutations of three letters by length, and the second moves the factors $t - 1$ from one side to the other.

*Item 1.* The group $S_3$ has one element of length $0$, two of length $1$, two of length $2$ and one of length $3$. Multiplying out $(1 + t)(1 + t + t^2)$ gives the same polynomial. On the right-hand side of the second formula, $t^3 - t = t(t - 1)(t + 1)$, $t^3 - t^2 = t^2(t - 1)$ and $t^3 - 1 = (t - 1)(1 + t + t^2)$. The product is $t^3(t - 1)^3(1 + t)(1 + t + t^2)$.

*Item 2.* $T_1 - t$ has rows $(0, 0)$ and $(t, -1 - t)$, and $T_1 + 1$ has rows $(t + 1, 0)$ and $(t, 0)$. The second row of the product is $(t(t + 1) - (1 + t)t,\ 0) = (0, 0)$. The computation for $T_2$ is similar. Both sides of the braid relation equal $\begin{pmatrix} 0 & -t \\ -t^2 & 0 \end{pmatrix}$.

*Item 3.* Substitute $t = 2$: $7 = 1 + 2 + 4$, $21 = 3 \cdot 7$, $8 = 2^3$ and $168 = 7 \cdot 6 \cdot 4$ (`iwahori_gl3_f2_psl27_hurwitz_and_local_patch_gap`).
