*(a)* A letter $\sigma_i^{\pm1}$ exchanges two neighbouring strands and leaves the order of every other pair as it is. So each crossing between $x$ and $y$ reverses their order, and nothing else does. The number of these crossings is even if and only if the order at the end is that at the start. Each crossing counts $\pm1$ in $c(x, y)$, so $c(x, y)$ has the same parity as their number.

*(b)* By (a), $w(C)$ has the parity of the number of pairs $x < y$ in $C$ with $\pi_W(x) > \pi_W(y)$. The permutation $\pi_W$ maps $C$ to $C$. Number the elements of $C$ in increasing order. Then $\pi_W$ restricted to $C$ is a permutation of $1, \dots, \#C$, and this number of pairs is its number of inversions. This permutation is a single cycle of length $\#C$, so its sign is $(-1)^{\#C - 1}$. The sign is also $(-1)$ to the number of inversions. If $w(C) = 0$, then $\#C - 1$ is even.

*(c)* By (b) the lengths of the cycles are odd and have the sum $6$. There are four possibilities:

| lengths | $a_0, a_1, a_2, a_3$ |
|---|---|
| $5, 1$ | $1, 1, 0, 0$ |
| $3, 3$ | $1, 0, 0, 2$ |
| $3, 1, 1, 1$ | $1, 3, 3, 2$ |
| $1, 1, 1, 1, 1, 1$ | $1, 6, 15, 20$ |

Only the last row satisfies $a_0 \le a_1 \le a_2 \le a_3$. So $\pi_W = 1$. $\square$
