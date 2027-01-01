*Work over a commutative ring in which $12$ is invertible. For $n \ge 0$ and
$l \ge 1$ put $E_l^{(n)}(q) = \sum_{s \ge 1} s^{l-1} q^{s(n+1)}/(1-q^s)$ and
$E_2(q) = 1 - 24\,E_2^{(0)}(q)$. For $m \ge -1$ let $H^{+}_{0,m}, H^{+}_{1,m},
H^{+}_{2,m}$ be the formal power series*

$$
\sum_{n \ge 0} \frac{q^{\,n(n+1)+nm}}{(q;q)_n^{3}}\, a^{+}_{k,n},
\qquad
a^{+}_{0,n} = 1,\quad
a^{+}_{1,n} = 1 + 2n + m - 3E_1^{(n)},\quad
a^{+}_{2,n} = (a^{+}_{1,n})^2 - 3E_2^{(n)} - \tfrac16 E_2,
$$

*and let $H^{-}_{0,m}, H^{-}_{1,m}, H^{-}_{2,m}$ be the series*

$$
\sum_{n \ge 0} (-1)^n \frac{q^{\,n(n+1)/2+nm}}{(q;q)_n^{3}}\, a^{-}_{k,n},
\qquad
a^{-}_{0,n} = 1,\quad
a^{-}_{1,n} = \tfrac12 + n + m - 3E_1^{(n)},\quad
a^{-}_{2,n} = (a^{-}_{1,n})^2 - 3E_2^{(n)} - \tfrac1{12} E_2 .
$$

*Let $W_m(q)$ be the $3 \times 3$ matrix with rows
$(H^{+}_{0,m+i}, H^{+}_{1,m+i}, H^{+}_{2,m+i})$, $i = 0, 1, 2$, and let
$W_{-m-2}(q^{-1})$ be the matrix with rows
$(H^{-}_{0,m+i}, -H^{-}_{1,m+i}, H^{-}_{2,m+i})$, $i = 2, 1, 0$. Then
$\det W_m(q) = 2$ for all $m \ge -1$, and for all $m \ge 0$*

$$
\tfrac12\, W_{m-1}(q)
\begin{pmatrix} 0 & 0 & 1 \\ 0 & 2 & 0 \\ 1 & 0 & 0 \end{pmatrix}
W_{-m-1}(q^{-1})^{\mathsf T}
= \begin{pmatrix} 1 & 0 & 0 \\ 0 & 0 & 1 \\ 0 & 1 & 3 - q^{m} \end{pmatrix}.
$$

*Define the Stokes matrices of the $5_2$ knot, with
$J = \begin{pmatrix} 0 & 0 & 1 \\ 0 & -2 & 0 \\ 1 & 0 & 0 \end{pmatrix}$, by*

$$
S^{+}(q) = \tfrac12
\begin{pmatrix} 0 & 1 & 0 \\ 0 & 1 & 1 \\ -1 & 0 & 0 \end{pmatrix}
W_{-1}(q^{-1})\, J\, W_{-1}(q)^{\mathsf T}
\begin{pmatrix} 0 & 0 & -1 \\ 1 & 1 & 0 \\ 0 & 1 & 0 \end{pmatrix},
$$

$$
S^{-}(q) = \tfrac12
\begin{pmatrix} 0 & 3 & -1 \\ 0 & -1 & 0 \\ 1 & 0 & 0 \end{pmatrix}
W_{-1}(q)\, J\, W_{-1}(q^{-1})^{\mathsf T}
\begin{pmatrix} 0 & 0 & 1 \\ 3 & -1 & 0 \\ -1 & 0 & 0 \end{pmatrix}.
$$

*Then the entries of $S^{+}(q)$ and $S^{-}(q)$ are images of power series in
$\mathbb{Z}[[q]]$, and to all orders in $q$*

$$
\det S^{+}(q) = \det S^{-}(q) = 1,
\qquad
S^{+}(q)^{\mathsf T}\, S^{-}(q) = I .
$$

*Their constant terms are*

$$
S^{+}(0) = \begin{pmatrix} 1 & 4 & 0 \\ 0 & 1 & 0 \\ -3 & -9 & 1 \end{pmatrix},
\qquad
S^{-}(0) = \begin{pmatrix} 1 & 0 & 3 \\ -4 & 1 & -3 \\ 0 & 0 & 1 \end{pmatrix}.
$$

**Content of the statement**

**Unimodularity.** Stokes matrices are transition data between asymptotic
sectors: they change the basis, and they do not change the volume. The
condition $\det S^{\pm}(q) = 1$ is the algebraic form of this fact.

**The inversion relation.** $(S^{+})^{\mathsf T} S^{-} = I$ says that the two
chirality blocks are not independent: one is determined by the other,
transposed. Transposition is not the chirality involution. It relates the
blocks while leaving the ordered pair of off-diagonal constants $(4, 3)$
genuinely ordered, which is why the split recorded in
[The $5_2$ DT spectrum $\{3,4\}$ splits across chirality](#prop:fivetwo-dt-spectrum-split) survives.

**Integrality.** The formulas for the $H^{\pm}$ contain the fractions $\tfrac12$,
$\tfrac16$ and $\tfrac1{12}$, and the matrices $W_m$ are not integral. The
fractions cancel in $S^{\pm}$. The proof exhibits integral series, so that
$S^{\pm}(q)$ is defined over every commutative ring, and unimodularity and the
inversion relation hold there too.

**The order of the columns.** The columns of $W_m$ are numbered $k = 0, 1, 2$, as
in the source. With the columns in the order $2, 1, 0$ the determinant is $-2$.

**Non-claims**

That these $q$-series are the Stokes matrices of the resummed perturbative
series of $5_2$ is an analytic statement, a conjecture of the source \cite{garoufalidis-gu-marino2023peacock}, for which Fantini and Wheeler give a proof \cite{fantini-wheeler2024}.
The proposition does not contain it. Two analytic statements are proved elsewhere in this chapter: $S^{+}$ is the
[matrix that connects the state integral of $5_2$ with that of its mirror image](#thm:fivetwo-stokes-connection), and
quotients of the entries of $S^{\pm}$ are the
[Stokes constants of the asymptotic series of these integrals](#thm:fivetwo-borel-singularities).
