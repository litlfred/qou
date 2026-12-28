The complement is glued from two regular ideal tetrahedra, both with the shape $z = e^{i\pi/3}$. We apply [the formula with its exact constant](#prop:chern-simons-exact-constant) to them. It needs a solution of Neumann's equation, an order of the vertices and a system of signs, and each of these is a finite check.

**The gluing.** Let $T_0$ and $T_1$ be the tetrahedra with vertices $0,1,2,3$. The faces of $T_0$ are glued to faces of $T_1$ as follows, with the vertices in the given order:

| face of $T_0$ | face of $T_1$ |
|---|---|
| $1, 2, 3$ | $3, 1, 0$ |
| $0, 2, 3$ | $1, 2, 3$ |
| $0, 1, 3$ | $1, 2, 0$ |
| $0, 1, 2$ | $0, 3, 2$ |

There are two edges, with six tetrahedra around each, and one cusp, a torus of eight triangles.

**The solution.** The three pairs of opposite edges of $T_0$ get the numbers $1, 0, 0$, and those of $T_1$ get $0, 1, 0$. In the notation of the theorem this is $p = (1, 0)$ and $q = (0, -1)$. The numbers add up to $1$ in each tetrahedron and to $2$ around both edges. For the cusp take a curve through two triangles and a curve through eight triangles that meet once. They form a basis of the homology of the torus, and the numbers add up to $0$ along both.

**The order.** Give the vertices $0,1,2,3$ of $T_0$ the ranks $0,3,1,2$, and those of $T_1$ the ranks $1,0,2,3$. The four lines of the table show that the order agrees across the faces: for example, the vertices $1,2,3$ of $T_0$ have the ranks $3,1,2$, and the vertices $3,1,0$ of $T_1$ have the ranks $3,0,1$. The number $d(0,1,2) - d(0,1,3) + d(0,2,3) - d(1,2,3)$ is $1 - 1 + 0 - 2 = -2$ for $T_0$ and $0$ for $T_1$. So $c = 1$ modulo $3$.

**The signs.** Let $s_0(0,1) = s_0(0,3) = s_0(2,3) = 1$, and let $s_i(a,b) = 0$ for all other $a < b$. At the faces of $T_0$ let $\chi$ be $1$ at the vertices $2, 3$ of the face opposite $0$, at $0, 2$ of the face opposite $1$, at $1$ of the face opposite $2$, and at $1$ of the face opposite $3$. Let $\chi$ be $0$ at the other vertices of these faces. The values on the faces of $T_1$ are the same as on the faces they are glued to. These numbers form a system of signs. The parity is
$$
  p_0 = 0 + 0 + 0 + 1 = 1, \quad q_0 = 0 + 1 + 1 + 1 + 1 = 0, \quad p_1 = 0, \quad q_1 = 1 \pmod 2,
$$
as it must be for the solution. The number of the system is $e = 1 + 6 = 1$ modulo $2$, where $1$ comes from $s_0(0,3)$ and $6$ is the number of vertices with $\chi = 1$.

**The dilogarithm.** For $z = e^{i\pi/3}$ we have $1 - z = \bar z$. Let $\ell = \log z = \tfrac{i\pi}{3}$, so $\log(1-z) = \bar\ell$. The reflection relation $\mathrm{Li}_2(z) + \mathrm{Li}_2(1-z) = \tfrac{\pi^2}{6} - \log z \log(1-z)$ becomes $2 \operatorname{Re} \mathrm{Li}_2(z) = \tfrac{\pi^2}{6} - |\ell|^2$. Therefore
$$
  \operatorname{Re}\Bigl( \mathrm{Li}_2(z) + \tfrac12 \log z \log(1-z) \Bigr) = \frac{\pi^2}{12} .
$$
The symbols are $[z; -1, 0]$ and $[z; 0, -1]$. Their terms with $\tfrac{\pi i}{2}$ are $-\tfrac{\pi i}{2}\bar\ell = -\tfrac{\pi^2}{6}$ and $-\tfrac{\pi i}{2}\ell = \tfrac{\pi^2}{6}$, and they cancel. So the real part of $R$ at the sum of the two symbols is $2\bigl(\tfrac{\pi^2}{12} - \tfrac{\pi^2}{6}\bigr) = -\tfrac{\pi^2}{6}$.

**The value.** No cusp is filled, so all $\lambda_j$ are $0$. The real part of the formula is
$$
  -\mathrm{CS}(4_1) = -\frac{\pi^2}{6} - \Bigl(\frac13 + \frac12\Bigr)\pi^2 = -\pi^2 ,
$$
which is $0$ modulo $\pi^2$. $\qquad \blacksquare$
