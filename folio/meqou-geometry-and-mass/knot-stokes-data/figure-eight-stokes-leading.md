*For $m \in \mathbb{Z}$ with $m \ge -1$ let*

$$
G^{0}_{m}(q) = \sum_{n \ge 0} \frac{(-1)^n q^{\,n(n+1)/2 + mn}}{(q;q)_n^{2}},
\qquad
G^{1}_{m}(q) = \sum_{n \ge 0} \frac{(-1)^n q^{\,n(n+1)/2 + mn}}{(q;q)_n^{2}}
\Bigl(2m + E_1(q) + 2\sum_{j=1}^{n}\frac{1+q^{j}}{1-q^{j}}\Bigr),
$$

*with $E_1(q) = 1 - 4\sum_{n \ge 1} q^n/(1-q^n)$, as formal power series in $q$
over any commutative ring. Let*

$$
W_{-1}(q) = \begin{pmatrix} G^{0}_{-1} & G^{1}_{-1} \\ G^{0}_{0} & G^{1}_{0} \end{pmatrix},
\qquad
J = \begin{pmatrix} 0 & 1 \\ 1 & 0 \end{pmatrix},
$$

*and define the Stokes matrices of the figure-eight knot by*

$$
2S^{+}(q) = \begin{pmatrix} 0 & 1 \\ 1 & 1 \end{pmatrix} W_{-1} J\, W_{-1}^{\mathsf T}
\begin{pmatrix} 0 & -1 \\ 1 & 2 \end{pmatrix},
\qquad
2S^{-}(q) = \begin{pmatrix} -1 & -1 \\ 0 & 1 \end{pmatrix} W_{-1} J\, W_{-1}^{\mathsf T}
\begin{pmatrix} 1 & 0 \\ -2 & 1 \end{pmatrix}.
$$

*Then the constant terms are*

$$
W_{-1}(0) = \begin{pmatrix} 0 & -2 \\ 1 & 1 \end{pmatrix},
\quad \det W_{-1}(0) = 2,
\qquad
2S^{+}(0) = \begin{pmatrix} 2 & 6 \\ 0 & 2 \end{pmatrix},
\quad
2S^{-}(0) = \begin{pmatrix} 2 & 0 \\ -6 & 2 \end{pmatrix}.
$$

*If $2$ is not a zero divisor in the coefficient ring, for example over
$\mathbb{Z}$, it follows that*

$$
S^{+}(0) = \begin{pmatrix} 1 & 3 \\ 0 & 1 \end{pmatrix},
\qquad
S^{-}(0) = \begin{pmatrix} 1 & 0 \\ -3 & 1 \end{pmatrix}.
$$

*To all orders in $q$, the determinant of two consecutive rows is
$G^{0}_{m} G^{1}_{m+1} - G^{1}_{m} G^{0}_{m+1} = 2$ for every $m \ge -1$, so
$\det W_{-1}(q) = 2$. The matrices $2S^{\pm}(q)$ are twice matrices $S^{\pm}(q)$
of formal power series, and if $2$ is not a zero divisor,*

$$
\det S^{+}(q) = \det S^{-}(q) = 1, \qquad S^{+}(q)^{\mathsf T}\, S^{-}(q) = I .
$$

**Content of the statement**

**Every sum is finite at each order.** The $n$-th term of each $G$ starts at
order $q^{\,n(n-1)/2}$, so the coefficient of $q^{i}$ involves only finitely
many terms, and $1/(q;q)_n$ is the formal inverse of a series with constant
term $1$. No Borel transform, no Laplace integral and no sector enters. The
Stokes matrices are elements of a matrix ring over $\mathbb{Z}[[q]]$.

**The constants are the $4_1$ Stokes constants.** The off-diagonal entries
$\pm 3$ are the Stokes constants between the two saddles of the figure-eight
knot, and both leading matrices are unimodular. This is the $4_1$ companion
of [the $5_2$ Stokes matrices](#prop:fivetwo-stokes-unimodular).

**The left factor of $S^{+}$**

The source prints the left factor of $S^{+}$ as
$\begin{pmatrix} 0 & -1 \\ 1 & 1 \end{pmatrix}$. With that factor the constant
term of $S^{+}$ is $\begin{pmatrix} -1 & -3 \\ 0 & 1 \end{pmatrix}$ and
$\det S^{+} = -1$, which contradicts the leading matrix and the $q$-expansion
the same source gives. The factor used here has the sign of its first row
flipped. The sign is not chosen to match: it is fixed by an independent
formula of the same source, which equates the diagonal entry
$S^{+}_{11}(q)$ with the rotated $3$d index of $4_1$. That index, computed from
the tetrahedral index of Dimofte, Gaiotto and Gukov, begins
$1 - 8q - 9q^{2} + 18q^{3} + \cdots$, with leading coefficient $+1$.

**Non-claims**

That these $q$-series *are* the Stokes matrices of the resummed perturbative
series of $4_1$ is a conjecture of the source, and is analytic. It is not proved
here for the whole matrix. The analytic statement is proved for the entry $3$ of
$S^{+}(0)$, in [the theorem on the first singularity](#thm:figure-eight-borel-singularity),
and for the first column of $S^{+}(q)$ to all orders, in
[the theorem on all singularities](#thm:figure-eight-borel-all-singularities).
