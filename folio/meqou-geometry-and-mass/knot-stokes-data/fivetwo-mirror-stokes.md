*Let $S^{\pm}(q)$ be the [Stokes matrices of $5_2$](#prop:fivetwo-stokes-unimodular), with entries in $\mathbb{Z}[[q]]$. For an integer $c$ put*

$$
P = \begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & 0 \\ 0 & 0 & 1 \end{pmatrix}, \qquad
E(c) = \begin{pmatrix} 1 & c & 0 \\ 0 & 1 & 0 \\ 0 & 0 & 1 \end{pmatrix}, \qquad
U = S^{+} E(-4), \qquad L = P\, U^{\mathsf T} P .
$$

1. *(Factors.) To all orders in $q$,*
$$
  S^{+} = U\, E(4), \quad S^{-} = L\, E(-4)^{\mathsf T}, \qquad
  P S^{-} P = U^{\mathsf T} E(-4), \quad P S^{+} P = (P U P)\, E(4)^{\mathsf T}, \qquad (P U)^2 = I .
$$

2. *(Constants at $q = 0$.) The matrices $U(0) - I$, $L(0) - I$, $E(4) - I$ and $E(-4)^{\mathsf T} - I$ have disjoint supports, and their sum is*
$$
  C = \begin{pmatrix} 0 & 4 & 3 \\ -4 & 0 & -3 \\ -3 & 3 & 0 \end{pmatrix} .
$$
*For the factors of $P S^{-} P$ and $P S^{+} P$ in (1) the same sum is $-C$.*

3. *(The two are different.) The product of the entries $(1,2)$ and $(2,1)$ is $-48\,q + O(q^2)$ for $S^{+}$ and $-60\,q + O(q^2)$ for $P S^{-} P$. Hence no diagonal matrix $D$ with non-zero entries in $\mathbb{Z}[[q]]$ satisfies $D\, S^{+} = (P S^{-} P)\, D$.*

4. *(Contrast with $4_1$.) Let $S^{\pm}$ be the [Stokes matrices of $4_1$](#prop:figure-eight-stokes-leading), and let $P$ and $E(c)$ be the matrices of size two of the same form. Put $U = S^{+} E(-3)$ and $D = \operatorname{diag}(1, -1)$. Then $P S^{-} P = U^{\mathsf T} E(-3)$, and*
$$
  D U D = U^{\mathsf T}, \qquad D\, E(3)\, D = E(-3), \qquad D\, S^{+} D = P S^{-} P .
$$

**Why $P S^{-} P$ belongs to the mirror image**

The index $1$ stands for the geometric branch, $2$ for the complex conjugate branch and $3$ for the real one. The perturbative series of the mirror image are those of the knot at $-\tau$, up to constant factors. So the plane of the Borel transform turns by half a turn, and the upper and the lower half plane change places. A half turn keeps the direction in which a ray crosses the singularities, so no inverse is needed. The variable $q$ becomes $q^{-1}$, and the source writes $S^{-}$ as a series in the inverse variable, so that $S^{-}(q)$ appears with the same $q$. The geometric branch of the mirror image is the conjugate branch of the knot, which gives the exchange $P$. If the $q$-series are the Stokes matrices of the perturbative series, as the source conjectures \cite{garoufalidis-gu-marino2023peacock}, then $P S^{-} P$ is the upper Stokes matrix of the mirror image and $P S^{+} P$ the lower one. The proposition itself is about the $q$-series and does not use this.

**What it says about the constants**

The factor $E(4)$ belongs to the positive real axis and $U$ to the open upper half plane. The entries of $C$ are the Stokes constants at $q = 0$, one for each ordered pair of different branches \cite[eqs.~(96)--(98)]{garoufalidis-gu-marino2023peacock}. In the mirror image each of them changes its sign. None changes its absolute value, and none moves to another pair. In particular $4$ belongs to the pair $(1,2)$ and $3$ to the pair $(1,3)$, both for the knot and for its mirror image, and the mirror image does not exchange them.

The sign of one constant has no meaning by itself, because the sign of each perturbative series is a choice. This is why (3) is needed. The product of the entries $(1,2)$ and $(2,1)$ does not depend on any normalisation of the series. With the identification above it separates $5_2$ from its mirror image. For $4_1$, which is equal to its mirror image, the change of sign of one series is enough, as it must be.

Beyond $q = 0$ the statement about absolute values fails at a fixed power of $q$: the matrix $U^{\mathsf T}$ has the coefficients of $U$ at the transposed places. The source observes two symmetries in its computed series \cite[eqs.~(100), (101)]{garoufalidis-gu-marino2023peacock}. Together they say, for different branches, that the constant of the mirror image at a singularity is minus the constant of the knot at the complex conjugate point.

**Related results**

[The connection theorem](#thm:fivetwo-stokes-connection) has the mirror image in another way: there $S^{+}$ expresses the state integral of the mirror image through that of the knot.
