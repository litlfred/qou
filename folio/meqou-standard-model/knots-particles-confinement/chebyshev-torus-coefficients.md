The torus knot $T_{2,n}$ is the closure of $\sigma^n$ in $H_2(q)$ (see the ring-first [Hecke--Chebyshev crossing coefficients](#meqou-foundations:def:hecke-chebyshev-crossing-coefficients) in Volume 0 for the universal power sequence $T_+^n = T(h; a_n, a_{n-1})$ over any commutative ring).
Every element of $H_2(q)$ has the form $c\,\sigma + d$ with $\sigma^2 = (q - q^{-1})\,\sigma + 1$; the pair $(c, d)$ is its pair of **:defterm[crossing coefficients]{#chebyshev-torus-coefficients}**, and its matrix of left multiplication in the basis $(\sigma, 1)$ is the $2 \times 2$ transfer matrix of a crossing,
$$
  T(c, d) = \begin{pmatrix} c(q - q^{-1}) + d & c \\ c & d \end{pmatrix} = c\,T(1,0) + d\,\mathbb{I},
$$
so products in $H_2(q)$ become products of these matrices. The crossing coefficients $(c_n, d_n)$ of $T_{2,n}$ are those of $\sigma^n$:
$$
  \sigma^n = c_n\,\sigma + d_n, \qquad T(1,0)^n = T(c_n, d_n).
$$
Multiplying by $\sigma$ once more and reducing $\sigma^2$ gives the **Chebyshev recurrence**
$$
  c_0 = 0,\quad d_0 = 1, \qquad
  c_{n+1} = (q - q^{-1})\,c_n + d_n, \qquad d_{n+1} = c_n ,
$$
so $c_1 = 1$, $d_1 = 0$ (bare crossing), $d_n = c_{n-1}$ and $c_{n+1} = (q - q^{-1})\,c_n + c_{n-1}$. The roots of $x^2 - (q - q^{-1})x - 1$ are $q$ and $-q^{-1}$, which gives the closed form
$$
  \boxed{
    c_n = \sum_{k=0}^{n-1} (-1)^k\, q^{\,n-1-2k}
        = i^{-(n-1)}\, U_{n-1}\!\bigl(\tfrac{i(q - q^{-1})}{2}\bigr),
    \qquad
    d_n = c_{n-1}
  }
$$
where $U_k$ is the Chebyshev polynomial of the second kind. The factor $i$ is there because $\det T(1,0) = -1$. For example $c_2 = q - q^{-1}$ and $c_3 = q^2 - 1 + q^{-2}$.
