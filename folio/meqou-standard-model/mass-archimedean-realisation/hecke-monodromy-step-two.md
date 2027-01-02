*Let $P(X,z) = X^3 + (z+1)X^2 + (z^2+z+1)X + (z^3+z^2+z+1)$ be the colour cubic, and let
$\Delta \subset \mathbb{C}$ be the zero set of its discriminant in $z$. Let $q > 0$. There is a
flat vector bundle on $\mathbb{C} \setminus \Delta$ with fibre $(\mathbb{C}^2)^{\otimes 3}$ with the
following properties.*

1. *Its monodromy factors through the map $\pi_1(\mathbb{C} \setminus \Delta) \to B_3$ given by the
   motion of the three roots of $P$, and through the Hecke algebra $H_3(q)$, whose generators
   $g_1, g_2$ satisfy $g_i^2 = (q - q^{-1})g_i + 1$ and $g_1g_2g_1 = g_2g_1g_2$.*
2. *A simple counterclockwise loop around a point of $\Delta$ acts by a conjugate of $g_1$. So its monodromy $T$
   satisfies $(T - q)(T + q^{-1}) = 0$.*
3. *For $q = 1$ this $T$ is an involution: it exchanges the two tensor factors that belong to the two
   roots of $P$ that meet at the point.*

**The connection.** The discriminant of $P$ is
$-(16z^6 + 24z^5 + 35z^4 + 50z^3 + 35z^2 + 24z + 16)$ up to a positive constant. It has six different
zeros, so at each of them exactly two roots of $P$ meet, and they meet as the two values of a square root.
Going once around the point turns these two roots around each other by a half turn, and the third root
stays away. In the braid group $B_3$ of the three roots this is a conjugate of $\sigma_1$.

On configurations of three points take the Knizhnik–Zamolodchikov connection of $\mathfrak{sl}_2$ in
its two-dimensional representation,

$$
  d \;-\; \lambda \sum_{i<j} \Omega_{ij}\, d\log(X_i - X_j), \qquad q = e^{\pi i \lambda}.
$$

It is [flat](#prop:kz-flat-every-n), and it descends to unordered configurations, where the
symmetric group permutes the tensor factors. The Casimir $\Omega$ has the eigenvalues $\tfrac12$ on the
symmetric and $-\tfrac32$ on the antisymmetric part. So a half turn of two neighbouring points acts with the
eigenvalues $e^{\pi i\lambda/2}$ and $-e^{-3\pi i\lambda/2}$. Multiplying each half turn by
$e^{\pi i \lambda/2}$, which is tensoring with a flat line bundle, makes them $q$ and $-q^{-1}$. This is the monodromy representation that Kohno and
Drinfeld identified with the representation of $H_3(q)$ on the tensor power
\cite{kohno1987,drinfeld1990}; the passage to the Hecke algebra is that of Jones \cite{jones1987}. The bundle
of the statement is the pull-back of this one along $z \mapsto \{X_1(z), X_2(z), X_3(z)\}$. For $q = 1$ we have
$\lambda = 0$, and only the permutation of the factors is left.

**The level.** For real $q \ne 1$ the coupling $\lambda = \ln q/(\pi i)$ is imaginary. In the usual
notation $\lambda = 1/(k+2)$ the level is not unitary: at a real level the eigenvalues have absolute value $1$.
The polynomial $T^2 - (q - q^{-1})T - 1$ is a relation between eigenvalues of a monodromy and not a
curvature, since a connection with curvature has no monodromy representation.
