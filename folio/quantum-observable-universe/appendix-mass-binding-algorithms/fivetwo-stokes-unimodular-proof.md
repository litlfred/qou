All three claims are finite computations with explicit matrices, and the structure of the matrices makes each computation short. Both leading Stokes matrices are unipotent, so their determinants are $1$ without any cancellation. The inversion relation is one $3 \times 3$ product, and once it holds it also explains why the two determinants agree. The $W_{-1}$ determinant is a single cofactor expansion over $\mathbb{Q}$.

**The input.** The leading coefficient matrices of the $5_2$ Stokes sandwich \cite{garoufalidis-gu-marino2023peacock} are

$$
S^{+}(0) = \begin{pmatrix} 1 & 4 & 0 \\ 0 & 1 & 0 \\ -3 & -9 & 1 \end{pmatrix},
\qquad
S^{-}(0) = \begin{pmatrix} 1 & 0 & 3 \\ -4 & 1 & -3 \\ 0 & 0 & 1 \end{pmatrix},
\qquad
W_{-1}(0) = \begin{pmatrix} -\tfrac16 & 0 & 1 \\ \tfrac56 & 1 & 1 \\ \tfrac{23}{6} & 2 & 1 \end{pmatrix}.
$$

These matrices are the data of the statement and are taken as given.

**Step 1: unimodularity.** The middle row of $S^{+}(0)$ is the unit row $(0, 1, 0)$, so expanding the determinant along it leaves the $2 \times 2$ minor $\begin{pmatrix} 1 & 0 \\ -3 & 1 \end{pmatrix}$, which is triangular with determinant $1$. In the same way the last row of $S^{-}(0)$ is $(0, 0, 1)$, leaving the triangular minor $\begin{pmatrix} 1 & 0 \\ -4 & 1 \end{pmatrix}$ of determinant $1$. Equivalently, $S^{\pm}(0) - I$ is nilpotent (its cube is zero), so each matrix is unipotent and every eigenvalue equals $1$. This is the leading-order shadow of the requirement that a Stokes matrix change the basis of asymptotic solutions without changing the volume form.

**Step 2: the inversion relation.** The transpose is

$$
S^{+}(0)^{\mathsf T} = \begin{pmatrix} 1 & 0 & -3 \\ 4 & 1 & -9 \\ 0 & 0 & 1 \end{pmatrix},
$$

and multiplying by $S^{-}(0)$ row by row gives $(1, 0, 3 - 3) = (1,0,0)$, then $(4 - 4,\ 1,\ 12 - 3 - 9) = (0, 1, 0)$, then $(0, 0, 1)$. So $S^{+}(0)^{\mathsf T} S^{-}(0) = I$, that is, $S^{-}(0)$ is the inverse transpose of $S^{+}(0)$. Taking determinants, $\det S^{+}(0) \cdot \det S^{-}(0) = 1$; the two determinants are therefore reciprocal, and Step 1 shows each equals $1$.

The relation ties the two chirality blocks together without making them equal. The constant $4$ sits in position $(0,1)$ of $S^{+}(0)$ and the constant $3$ in position $(0,2)$ of $S^{-}(0)$, and transposition followed by inversion is a different operation from the chirality swap $\tau$ of [the DT spectrum split](#prop:fivetwo-dt-spectrum-split). The ordered pair $(4, 3)$ is untouched by Step 2.

**Step 3: the $W_{-1}$ determinant.** Expanding along the first row, whose middle entry is $0$,

$$
\det W_{-1}(0) = -\tfrac16\,(1 \cdot 1 - 1 \cdot 2) + 1 \cdot \bigl(\tfrac56 \cdot 2 - 1 \cdot \tfrac{23}{6}\bigr)
= \tfrac16 - \tfrac{13}{6} = -2 .
$$

The entries have denominator $6$, so the computation lives over $\mathbb{Q}$, and the sign comes out negative. $\blacksquare$

**Scope.** The proof covers the $q^{0}$ coefficients. At the next orders the inversion relation says that the coefficient of $q^{k}$ in $S^{+}(q)^{\mathsf T} S^{-}(q)$ vanishes for $k \geq 1$; for each fixed $k$ that is again a finite integer computation on the higher coefficient matrices of the sandwich, which we do not reproduce here. The all-orders identity $\det S^{\pm}(q) = 1$ and the identification of these matrices with the Stokes data of the resummed series are not proved here.
