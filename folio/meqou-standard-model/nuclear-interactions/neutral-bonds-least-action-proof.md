*The cost.* One crossing exchanges two strands, so it joins two loops into one or splits one into two. Starting from no crossings, when every strand is its own loop, each crossing lowers the number of loops by at most one. An exchange with $c$ loops on its $m$ moved strands therefore needs at least $m - c$ crossings. One loop of $k$ strands is reached with $k - 1$ crossings by placing its strands side by side, so the bound is attained.

*Item 1.* A loop of moved strands has at least two strands, so $2c \le m$ and $m - c \ge m/2$. Equality means that the lengths of the loops add up to exactly $2c$. Each length is at least two, so each is two.

*Item 2.* Suppose every loop is a swap. If $s$ leaves nucleon $x$ for nucleon $y$, then its partner leaves $y$ for $x$. Pairing each strand with its partner matches the strands from $x$ to $y$ with those from $y$ to $x$, so the two numbers agree and their difference is $0$. Hence a bond that is not neutral excludes equality in item 1. For the limit, every neighbour $y$ of $x$ receives a strand from $x$, and different neighbours receive different strands, so there are no more neighbours than strands of $x$.

*Item 3.* On the circle each bond is used in one direction only. A swap between two nucleons would use its bond both ways, so every loop has at least three strands. Then $3c \le 21$, and the cost is at least $21 - 7 = 14$. A swap of two strands has one crossing, so ten of them cost $10$.

*Item 4.* For $k \ge 3$ write $z^{k-1} = z \cdot z^{k-2}$. The second factor is below $1$ when $z < 1$ and above $1$ when $z > 1$. Since $q^2 + 1 > 0$, the inequality $z < 1$ for $(q^2+1)z = q^3$ is $q^3 < q^2 + 1$. $\square$
