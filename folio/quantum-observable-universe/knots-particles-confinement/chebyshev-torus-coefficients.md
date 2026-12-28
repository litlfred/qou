The torus knot $T_{2,n}$ is the closure of $\sigma^n$ in $H_2(q)$.
Its **:defterm[crossing coefficients]{#chebyshev-torus-coefficients}** $(c_n, d_n)$ in the $2 \times 2$ transfer matrix of a crossing,
$$
  T(c, d) = \begin{pmatrix} c(q - q^{-1}) + d & c \\ c & d \end{pmatrix},
$$
satisfy the **Chebyshev recurrence**:

$$
  \boxed{
    c_n = i^{-(n-1)}\, U_{n-1}\!\left(\tfrac{i(q - q^{-1})}{2}\right),
    \qquad
    d_n = c_{n-1}
  }
$$

for $n \ge 1$, where $c_0 = 0$, $i^2 = -1$ and $U_k$ is the Chebyshev polynomial of the
second kind. The powers of $i$ cancel. With $h = q - q^{-1}$, the values of $c_n$ for
$n = 1, 2, 3, 4$ are $1$, $h$, $h^2 + 1$ and $h^3 + 2h$.

Equivalently, from the matrix power
$T(1,0)^n = \bigl(\begin{smallmatrix} a_n & c_n \\ c_n & d_n \end{smallmatrix}\bigr)$:

$$
  c_1 = 1, \quad d_1 = 0
  \qquad\text{(bare crossing)}
$$

$$
  c_{n+1} = c_n(q - q^{-1}) + d_n, \qquad
  d_{n+1} = c_n
$$
