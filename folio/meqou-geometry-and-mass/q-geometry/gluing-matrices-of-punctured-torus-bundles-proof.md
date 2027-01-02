The first three parts become short after one change: add $B$ to $A$. Put $A' = A + B$. Its rows are
$$
  A'_0 = -4e_a, \qquad A'_1 = -2e_{a-1} - 2e_a, \qquad A'_2 = -2e_0, \qquad A'_{m+2} = -2e_m \quad (1 \le m \le a - 2),
$$
and row $m + 2$ of $B$ is the second difference $e_{m-1} - 2e_m + e_{m+1}$.

*(a), symmetry.* $A'B^{\mathsf T} = AB^{\mathsf T} + BB^{\mathsf T}$, so it is enough that $A'B^{\mathsf T}$ is symmetric. Write $(k|l)$ for the product of row $k$ of $A'$ with row $l$ of $B$, and $m, n$ for numbers from $1$ to $a - 2$.

* $(m{+}2|n{+}2)$ is $-2$ times the entry $m$ of the second difference at $n$: it is $4$ for $m = n$, $-2$ for $|m - n| = 1$ and $0$ otherwise. This is symmetric.
* $(2|m{+}2) = (m{+}2|2) = -2$ for $m = 1$, and both are $0$ for $m > 1$.
* $(1|m{+}2) = (m{+}2|1) = -2$ for $m = a - 2$, and both are $0$ for $m < a - 2$.
* $(0|m{+}2) = (m{+}2|0) = 0$.
* $(1|2) = (2|1) = -2$, $\;(0|2) = (2|0) = -4$, $\;(0|1) = (1|0) = 8$.

*(a), determinant.* Let $B$ act on columns $x = (x_0, \dots, x_a)$. Take $x_0$, $x_1$, the second differences $x_{m-1} - 2x_m + x_{m+1}$ for $1 \le m \le a - 2$, and $x_a$ as new coordinates. The change is unitriangular. In the new coordinates $a - 2$ rows of $B$ are coordinates, so $|\det B|$ is the determinant of the other three rows on the columns with all second differences zero, up to sign. These are $x_j = r + js$ for $j \le a - 1$ and $x_a = t$, and the rows $2, 1, 0$ give
$$
  -r + s + t, \qquad -as - 2t, \qquad -2(a - 1)s - 2t .
$$
The determinant is $-\bigl(2a - 4(a - 1)\bigr) = 2(a - 2)$. The statement on the class is [the previous result](#prop:gluing-equations-give-a-bloch-class).

*(b)* $A + BN = 0$ is the same as $B\,(1 - N) = A'$. So $N$ exists if and only if for each column $c$ of $A'$ the system $Bx = c$ has an integer solution.

Let $a \ge 5$, and take the column $a - 1$ of $A'$. It is $-2$ in row $1$ and $0$ elsewhere. The second differences of $x$ are zero, so $x$ is given by $r, s, t$ as above with $-as - 2t = -2$ and $-2(a - 1)s - 2t = 0$. Hence $(a - 2)s = -2$. This has no integer solution for $a \ge 5$.

Let $a = 3$ or $a = 4$. All entries of $A'$ are even. Solve first for the second differences, starting with $x_0 = x_1 = 0$ and $x_a = 0$. This gives even numbers, and what is left is a system
$$
  -r + s + t = c_2, \qquad -as - 2t = c_1, \qquad -2(a - 1)s - 2t = c_0
$$
with even $c_0, c_1, c_2$. Then $(a - 2)s = c_1 - c_0$ is even, so $s$ is an integer, and it is even for $a = 3$. So $as$ is even in both cases, $t = -(c_1 + as)/2$ is an integer, and $r = s + t - c_2$ too.

*(c)* We give the angles in the unit $\pi/M$ with $M = 128(a^2 + 1)$. Put
$$
  \alpha_j = 8, \quad \beta_j = 32(a^2 + 1) - 2(2j - a + 2)^2 \qquad (0 \le j \le a - 2),
$$
$$
  \alpha_{a-1} = \alpha_a = 15a^2 - 4a + 24, \qquad \beta_{a-1} = \beta_a = 15a^2 + 4a + 16 .
$$
For $0 \le j \le a - 2$ we have $|2j - a + 2| \le a - 2$, so $\beta_j > 0$, and the other numbers are positive too. Let $\gamma_j = \alpha_j + \beta_j$. Then
$$
  \gamma_j = 32a^2 + 40 - 2(2j - a + 2)^2 \quad (0 \le j \le a - 1), \qquad \gamma_a = \gamma_{a-1} = 30a^2 + 40 ,
$$
and $\gamma_j < M$. Since $A = A' - B$, the equations in (c) are $A'\alpha = B\gamma$. In the rows $m + 2$ both sides are $-16$, because the second difference of $-2(2j - a + 2)^2$ is $-16$. In row $2$ they are
$$
  -2\gamma_0 + \gamma_1 + \gamma_a = 4(a - 2)^2 - 2(a - 4)^2 - 2a^2 = -16 = -2\alpha_0 .
$$
In rows $1$ and $0$ the right sides are $\gamma_0 + \gamma_{a-2} - 4\gamma_a$ and $2\gamma_0 - 4\gamma_a$. These are equal, because $\gamma_{a-2} = \gamma_0$. Their value is $64a^2 + 80 - 4(a - 2)^2 - 120a^2 - 160 = -4(15a^2 - 4a + 24)$, which is $-4\alpha_a$, the left side in both rows.

*(d)* Let $a \ge 2$. Write $F^\times$ additively, with $e_j$ for $z_j$ and $g_j$ for $(1 - z_j)/z_j$. Then $z_j\wedge(1 - z_j) = e_j\wedge g_j$, because $e_j\wedge e_j = 0$. Since $A = A' - B$, the equations are $\sum_jB_{kj}\,g_j = -\sum_jA'_{kj}\,e_j$. The rows of $A'$ are simple, and this gives
$$
\begin{aligned}
  4e_a &= 2g_0 - 2g_{a-1} - 2g_a, & 2e_{a-1} + 2e_a &= g_0 + g_{a-2} - 2g_{a-1} - 2g_a, \\
  2e_0 &= g_1 + g_a - 2g_0, & 2e_m &= g_{m-1} + g_{m+1} - 2g_m \quad (1 \le m \le a - 2).
\end{aligned}
$$
The first equation determines $2e_a$ up to an element of order two. Put $t = 2e_a - g_0 + g_{a-1} + g_a$. Then $2t = 0$, and
$$
  2e_a = g_0 - g_{a-1} - g_a + t, \qquad 2e_{a-1} = g_{a-2} - g_{a-1} - g_a - t .
$$
So every $2e_j$ is a combination of the $g_i$, up to $\pm t$. The matrix of these combinations is symmetric: $g_i$ occurs in $2e_j$ as often as $g_j$ in $2e_i$, namely once for $|i - j| = 1$ with $i, j \le a - 1$ and for $\{i,j\} = \{0, a\}$, and $-1$ times for $\{i,j\} = \{a - 1, a\}$. Hence the terms $g_i\wedge g_j$ cancel in pairs, and
$$
  2\sum_je_j\wedge g_j = t\wedge g_a - t\wedge g_{a-1} = t\wedge(g_a - g_{a-1}) .
$$
It remains to see that $g_a - g_{a-1}$ is twice some element $h$. Then the right side is $2t\wedge h = 0$. The left sides of the four kinds of equations are divisible by two. So, modulo doubles,
$$
  g_0 \equiv g_{a-2}, \qquad g_1 \equiv g_a, \qquad g_{m-1} \equiv g_{m+1} \quad (1 \le m \le a - 2).
$$
By the last of these, $g_0, \dots, g_{a-1}$ depend only on the parity of the index. If $a$ is even, $g_{a-1} \equiv g_1 \equiv g_a$. If $a$ is odd, $g_{a-1} \equiv g_0 \equiv g_{a-2} \equiv g_1 \equiv g_a$. So $2\sum_j[z_j]$ is in the kernel of $\delta$. $\square$
