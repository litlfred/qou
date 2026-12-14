**(i) The representation for general $\lambda$.** This is Hoefsmit's theorem
\cite{hoefsmit1974} (§2.3, Theorem (2.3.1)), in the form given by Ram \cite{ram1997}
(§3, Theorems 3.22 and 3.23): the displayed action respects the Hecke and braid
relations, and the modules obtained for $\lambda \vdash n$ are irreducible, pairwise
non-isomorphic and exhaust the irreducibles. We use it as cited.

**(ii) The $2\times 2$ blocks.** Fix $s$ with $s_i s$ standard, so $i$ and $i{+}1$ lie in
different rows and columns and $\rho \neq 0$; swapping them reverses the axial distance,
so $s_i s$ has axial distance $-\rho$. On the span of $v_s, v_{s_i s}$ the generator acts by

$$
  \begin{pmatrix} a_\rho & q^{-1} + a_{-\rho} \\ q^{-1} + a_\rho & a_{-\rho} \end{pmatrix}.
$$

Everything rests on one identity for the diagonal entries. Since
$\frac{1}{1 - x^{-1}} = \frac{-x}{1-x}$,

$$
  a_\rho + a_{-\rho} = h\Big(\frac{1}{1 - q^{-2\rho}} + \frac{1}{1 - q^{2\rho}}\Big)
  = h\,\frac{1 - q^{2\rho}}{1 - q^{2\rho}} = h .
$$

Expanding the product of the off-diagonal entries and using this,
$(q^{-1} + a_\rho)(q^{-1} + a_{-\rho}) = q^{-2} + q^{-1} h + a_\rho a_{-\rho}
= a_\rho a_{-\rho} + 1$, because $q^{-2} + q^{-1}(q - q^{-1}) = 1$. Rescaling $v_{s_i s}$ by
a factor $t$ multiplies one off-diagonal entry by $t$ and the other by $t^{-1}$, leaving the
product fixed; choosing $t$ to make them equal gives the symmetric block with
$b^2 = a_\rho a_{-\rho} + 1$. That block has trace $a_\rho + a_{-\rho} = h$ and determinant
$a_\rho a_{-\rho} - b^2 = -1$, so by Cayley–Hamilton it satisfies $M^2 = hM + 1$, the Hecke
relation. When $s_i s$ is not standard, $i$ and $i{+}1$ share a row ($\rho = 1$) or a
column ($\rho = -1$), and $a_{1} = q$, $a_{-1} = -q^{-1}$ are the two roots of
$x^2 = hx + 1$.

**(iii) The case $n = 3$.** The shapes $(3)$ and $(1,1,1)$ have a single tableau, on which
every $\sigma_i$ acts by $a_1 = q$, respectively $a_{-1} = -q^{-1}$; both scalars solve
$x^2 = hx + 1$, and scalars commute, so the braid relation holds. The shape $(2,1)$ has two
tableaux, $s$ with first row $1,2$ and $t$ with first row $1,3$. In both, $1$ and $2$ share
a row or a column, so $\sigma_1$ is diagonal, $\mathrm{diag}(q, -q^{-1})$. Swapping $2$ and
$3$ exchanges $s$ and $t$; in $s$ the axial distance is $c(3) - c(2) = -1 - 1 = -2$, so
$\sigma_2$ is the symmetric block of (ii) with

$$
  a_{-2} = \frac{h}{1 - q^{4}} = \frac{-q^{-1}}{1 + q^{2}},
  \qquad a_{2} = h - a_{-2} = \frac{q^{3}}{1 + q^{2}} .
$$

The Hecke relations for $\sigma_1$ and $\sigma_2$ are the two cases already treated. For the
braid relation, multiply out both sides; with $\sigma_1$ diagonal, the four entries of
$\sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2$ are, after replacing $b^2$ by
$a_{-2}a_2 + 1$, combinations of two scalar identities: the off-diagonal entries are
$-b\,(a_{-2}q - a_2 q^{-1} + 1)$, and the diagonal ones reduce, through the same
expression, to $a_{-2}(1 + q^2) + q^{-1}$ and to $a_{-2} + a_2 - h$. All three vanish
by the closed forms of $a_{\mp 2}$ above: $a_{-2}q = -\frac{1}{1+q^2}$ and
$a_2q^{-1} = \frac{q^2}{1+q^2}$ differ by $-1$. So $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$.
Finally $a_{-2}a_2 + 1 = \frac{q^4 + q^2 + 1}{(1+q^2)^2} > 0$, so the real number $b$
exists. $\square$

### Remarks (not part of the proof)

*$R$-matrix reading.* For $\ell(\lambda) \le 2$ these matrices are the evaluations of the $U_q(\mathfrak{sl}_2)$ $R$-matrix on the corresponding Schur–Weyl summand \cite{jimbo1986}, which is how they enter the crossings of braid and knot diagrams.

The classical Young seminormal form (Young \cite{young1901}, Rutherford
\cite{rutherford1948}) represents the symmetric group $S_n$ on the basis
of standard Young tableaux with diagonal entry $1/\rho$ for the
transposition $(i, i{+}1)$, where $\rho$ is the axial distance.
Hoefsmit \cite{hoefsmit1974} and independently Wenzl \cite{wenzl1988}
showed that the $q$-deformation replaces $1/\rho$ with

$$
  a_\rho = \frac{h}{1 - q^{-2\rho}},
  \quad h = q - q^{-1},
$$

which at $q = 1$ (where $h \to 0$, $q^{-2\rho} \to 1$) recovers
$a_\rho \to 1/\rho$ by l'H\^{o}pital's rule. The symmetric normalisation of (ii),
carried out on all blocks at once, is Wenzl's orthogonal form \cite{wenzl1988}.

**Connection to the $R$-matrix.**
In the :refterm[quantum group]{#quantum-su2} $U_q(\mathfrak{sl}_2)$, the universal $R$-matrix
$\mathcal{R} \in U_q(\mathfrak{sl}_2)^{\otimes 2}$ acts on the tensor
product $V_\lambda \otimes V_\mu$ of irreducible representations.  The
Hoefsmit matrix $\rho_\lambda(\sigma_i)$ is the evaluation of $\check{R}
= P \circ \mathcal{R}$ (the braiding map) on the $i$-th and
$(i{+}1)$-th tensor factors in the $n$-fold tensor product
$V^{\otimes n}$, restricted to the isotypic component of type $\lambda$;
for the two-dimensional $V$ of $U_q(\mathfrak{sl}_2)$ only the $\lambda$ with
$\ell(\lambda) \le 2$ occur \cite{jimbo1986}.

This identification is what allows the Hecke algebra trace
$\mathrm{tr}_M(\rho_\lambda(\beta))$ to compute the Jones polynomial
$J_K(q) = \sum_\lambda w_\lambda \cdot \chi_\lambda(\beta) / d_\lambda$,
where $\beta$ is the braid whose closure is the knot $K$.

**Application to figure-eight BW coefficients.**
The trace $\chi_{4_1}([2{,}1]) = \mathrm{tr}(\rho_{[2,1]}(\sigma_1 \sigma_2^{-1}
\sigma_1^{-1} \sigma_2)) = 2 - [3]_q$ is computed by multiplying four $2 \times 2$
Hoefsmit matrices in the standard representation of $H_3(R, q)$.  The
result $2 - [3]_q = -1 - h^2$ lands on a $q$-integer expression
because each matrix entry is a rational function of $q$, and the
trace is a Laurent polynomial in $q$.
