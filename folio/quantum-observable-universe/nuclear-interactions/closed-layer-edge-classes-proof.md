**Coordinates.** Write $x_1 = m_1 + m_2 + 1$, $x_2 = m_1 + m_3 + 1$, $x_3 = m_1 + m_4 + 1$ with $m \in \mathbb{Z}^4$, $\sum m_i = -1$. This is a bijection with $\Lambda$, since $x_1 + x_2 + x_3 = 2m_1 + 2$. The inequality for $L_n$ says that the eight sums $\pm(2x_1 - 1) \pm (2x_2 - 1) \pm (2x_3 - 1)$ are at most $2n + 1$. These sums are $\pm(4m_i + 1)$, $i = 1, \dots, 4$. So $x \in L_n$ if and only if
$$
  -(n+1) \le 2m_i \le n \qquad (i = 1, \dots, 4).
$$
The integers in this range are $n + 1$ consecutive numbers. If $n$ is even, let $s_i$ be $m_i$ minus the smallest of them. If $n$ is odd, let $s_i$ be the largest of them minus $m_i$. In both cases $L_n$ becomes the set of $s \in \{0, \dots, n\}^4$ with $\sum s_i = 2n - 1$.

**Cells.** Let $\varepsilon_1, \dots, \varepsilon_4$ be the unit vectors of $\mathbb{Z}^4$. Nearest neighbours are the pairs that differ by $\varepsilon_i - \varepsilon_j$, $i \ne j$. The tetrahedra are the sets $\{c + \varepsilon_i\}_i$ and $\{c - \varepsilon_i\}_i$, and the octahedra are the sets $\{c + \varepsilon_i + \varepsilon_j\}_{i<j}$. This holds in the coordinates $m$, where the $\varepsilon_i$ move $x$ by $(1,1,1), (1,0,0), (0,1,0), (0,0,1)$. The change from $m$ to $s$ keeps the family of octahedra. It keeps the two families of tetrahedra if $n$ is even and exchanges them if $n$ is odd.

**The cells at a bond.** Let the bond be $\{u + \varepsilon_i, u + \varepsilon_j\}$ and let $k, l$ be the two other indices. Put $N = n - 1$, $a = u_k$, $b = u_l$. The bond lies in $L_n$ if and only if $\sum u = 2N$, $0 \le u_i, u_j \le N$ and $0 \le a, b \le N + 1$. Its cells are the following. (If $c + \varepsilon_p = u + \varepsilon_i$ and $c + \varepsilon_r = u + \varepsilon_j$, then $c = u$. The other two families are treated in the same way.)

- The tetrahedron $\{u + \varepsilon_r\}_r$. It lies in $L_n$ if and only if $a \le N$ and $b \le N$.
- The tetrahedron $\{u + \varepsilon_i + \varepsilon_j - \varepsilon_r\}_r$. It lies in $L_n$ if and only if $a \ge 1$ and $b \ge 1$.
- The octahedron with $c = u - \varepsilon_k$. It lies in $L_n$ if and only if $a \ge 1$ and $b \le N$. The octahedron with $c = u - \varepsilon_l$ does if and only if $b \ge 1$ and $a \le N$.

**Counting.** For given $a, b$ the pairs $(u_i, u_j)$ in $\{0, \dots, N\}^2$ have the sum $2N - a - b$. There are $N + 1 - |N - a - b|$ of them if $a + b \le 2N$ and none otherwise. Sum over the possible $a, b$:

- $a = b = 0$: type $(1, 0)$, one bond.
- $\{a, b\} = \{0, N+1\}$: type $(0, 1)$, twice $N$ bonds.
- One of $a, b$ is $0$ or $N + 1$ and the other is in $1, \dots, N$: type $(1, 1)$. With $a = 0$ there are $\sum_{b=1}^N (b + 1) = \tfrac12N(N+3)$ bonds, with $a = N + 1$ there are $\sum_{b=1}^N (N - b) = \tfrac12N(N-1)$. Together with $a$ and $b$ exchanged this is $2N(N+1)$.
- $a = b = N + 1$: none, since $a + b > 2N$.
- $1 \le a, b \le N$: type $(2, 2)$. Among these pairs $a + b = N - r$ occurs $N - r - 1$ times for $0 \le r \le N - 1$ and $a + b = N + r$ occurs $N + 1 - r$ times for $1 \le r \le N$. So
$$
  \sum_{a,b=1}^N \bigl(N + 1 - |N - a - b|\bigr) = N^2(N+1) - \frac{(N-2)(N-1)N}{6} - \frac{N(N+1)(N+2)}{6} = \frac{N(2N-1)(N+2)}{3} .
$$

There are six choices of $\{i, j\}$. Multiply by $6$ and put $N = n - 1$. $\square$
