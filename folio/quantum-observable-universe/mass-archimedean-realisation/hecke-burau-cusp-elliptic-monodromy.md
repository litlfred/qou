Let $K$ be a commutative ring and $q \in K$. Write $q^{-1}$ for the ring inverse of $q$, read as $0$ when $q$ is not a unit. Put

$$
b_0 = \begin{pmatrix} -q^{-1} & q \\ 0 & q \end{pmatrix}, \qquad
b_1 = \begin{pmatrix} q & 0 \\ q^{-1} & -q^{-1} \end{pmatrix},
$$

which for a unit $q$ is $q$ times the reduced Burau representation of $B_3$ at $t = q^{-2}$. Then:

1. $b_0 b_1 b_0 = b_1 b_0 b_1$ for every $q$;
2. $(b_i - q)(b_i + q^{-1}) = 0$ for $i = 0, 1$ and every $q$, which is the Hecke quadratic relation;
3. if $q^2 = -1$, then $b_0 = q \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ and $b_1 = q \begin{pmatrix} 1 & 0 \\ -1 & 1 \end{pmatrix}$.

The two matrices in item 3 are the Picard--Lefschetz monodromies of $H^1$ of the elliptic curves $y^2 = (x-a)(x-b)(x-c)$ when two neighbouring roots change places by a half turn. In the Legendre family $y^2 = x(x-1)(x-\lambda)$ a loop of $\lambda$ around $0$ or $1$ turns two roots around each other once, so its monodromy is the square $\begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$ or $\begin{pmatrix} 1 & 0 \\ -2 & 1 \end{pmatrix}$ of one of them. So at $q^2 = -1$ the Hecke fundamental representation is, up to the scalar $q$, the Gauss--Manin local system of the elliptic curves over the space of three distinct roots.
