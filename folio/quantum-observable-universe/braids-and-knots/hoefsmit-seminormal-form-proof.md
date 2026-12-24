**(i) The representation for general $\lambda$.** Write $c_\rho = q^{-1} + a_\rho$ for the
coefficient of $v_{s_i s}$ in the displayed action, so that
$\sigma_i v_s = a_\rho v_s + c_\rho v_{s_i s}$. The proof that these operators satisfy the
relations of $H_n(R,q)$ uses four identities between the scalars, then one piece of
combinatorics, then a computation that only sees three contents at a time.

*The scalar identities.* For $\rho \neq 0$, $a_\rho + a_{-\rho} = h$ and
$c_\rho c_{-\rho} = a_\rho a_{-\rho} + 1$; both are proved in (ii) below. Next,
$a_1 = h/(1 - q^{-2}) = q$ and $a_{-1} = h - q = -q^{-1}$, so $c_{-1} = 0$; and $c_1$ never
matters, because $s_i s$ is not standard when $\rho = 1$, so one may take $c_1 = 0$ (this point is
taken up again below). The last identity is the three-term relation

$$
  a_u\, a_v \;=\; a_{u+v}\,\big(a_u + a_v - h\big), \qquad u,\ v,\ u + v \neq 0 .
$$

With $x = q^{-2u}$ and $y = q^{-2v}$, $a_u = h/(1-x)$, $a_v = h/(1-y)$,
$a_{u+v} = h/(1-xy)$, and

$$
  \frac{1}{1-x} + \frac{1}{1-y} - 1 = \frac{1 - xy}{(1-x)(1-y)},
$$

so the right-hand side is $\frac{h}{1-xy}\cdot\frac{h(1-xy)}{(1-x)(1-y)} = a_u a_v$.

*Enlarging the basis.* Define the same formula on the space with basis *all* fillings of
$\lambda$ by $1, \dots, n$, standard or not. There swapping $i$ and $i{+}1$ is always defined
and is an involution, and $s_i s_{i+1} s_i = s_{i+1} s_i s_{i+1}$ holds on fillings because it
holds in $S_n$. In coordinates, the $v_s$-coordinate of $\sigma_i f$ is
$a_\rho f(s) + c_{-\rho} f(s_i s)$, with $\rho$ the axial distance in $s$ (the tableau $s_i s$
has axial distance $-\rho$). Restricting $f$ to the standard tableaux commutes with each
$\sigma_i$. The only case to check is a standard $s$ whose swap $s_i s$ is not standard. Then
$i$ lies weakly above and to the left of $i{+}1$. Every cell between them is filled by an
entry between $i$ and $i{+}1$, so the two cells are neighbours in a row or in a column. Hence
$\rho = \pm 1$, and the coefficient $c_{\mp 1}$ of the non-standard value $f(s_i s)$ is $0$.
So a relation whose two sides have equal coordinates at every standard tableau, computed on
all fillings, holds for the $\rho_\lambda(\sigma_i)$.

*The contents of $i$, $i{+}1$, $i{+}2$ are distinct.* Two cells with equal content lie on one
diagonal, so one is weakly above and to the left of the other. If $i$ and $i{+}1$ were on one
diagonal, the cells between them would need entries strictly between $i$ and $i{+}1$. If $i$
and $i{+}2$ were, say at $(r,c)$ and $(r{+}k,c{+}k)$, both $(r,c{+}1)$ and $(r{+}1,c)$ would
lie in $\lambda$ between them and both would have to hold $i{+}1$. So for a standard tableau
the axial distances $u = c(i{+}1) - c(i)$, $v = c(i{+}2) - c(i{+}1)$ and $u + v$ are all
non-zero.

*The relations.* At a filling, each relation is now a finite computation in the scalars at
$u$, $v$, $u + v$, because a swap permutes the contents of $i, i{+}1, i{+}2$. The quadratic
relation is the $2 \times 2$ computation of (ii). Far commutation holds because the swaps of
two disjoint pairs commute and leave each other's axial distances unchanged. For the braid
relation, take the $v_s$-coordinates of both sides applied to $f$. They are combinations of the
values of $f$ at the six fillings $w\,s$, $w \in S_3 = \langle s_i, s_{i+1}\rangle$. At the
three fillings reached through two or three swaps the two sides carry the same factors in a
different order, since each swap only moves contents. At $s_i s$ the difference of the two
coefficients is

$$
  c_{-u}\big(a_u a_v + a_{u+v} a_{-u} - a_{u+v} a_v\big),
$$

which is $c_{-u}$ times the three-term relation once $a_{-u} = h - a_u$. At $s_{i+1}s$ it is
$-c_{-v}$ times the same relation. At $s$ itself, after replacing each $c_x c_{-x}$ by
$a_x a_{-x} + 1$ and each $a_{-x}$ by $h - a_x$, the difference is

$$
  \big(a_u - a_v\big)\big(a_u a_v - a_{u+v}(a_u + a_v - h)\big),
$$

which vanishes too. This proves $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$,
so $\rho_\lambda$ is a representation.

*The $\rho_\lambda$ are the irreducible representations.* This is Hoefsmit's theorem
\cite{hoefsmit1974} (§2.3, Theorem (2.3.1)), in the form given by Ram \cite{ram1997} (§3,
Theorem 3.23). The Jucys–Murphy elements $J_1 = 1$, $J_{k+1} = \sigma_k J_k \sigma_k$ act diagonally:
$J_k v_s = q^{2c(s,k)} v_s$, by induction on $k$ from the formula for $\sigma_k$. A standard tableau is
determined by its sequence of contents, since the content of the cell holding $k$ says on which
diagonal the next cell was added. As $q$ is not a root of unity, different tableaux, of the same shape
or not, therefore have different joint eigenvalues, and some polynomial in the $J_k$ acts as the
projection onto a given $v_s$ and as $0$ on every other tableau vector of every shape.

So a non-zero submodule of $\rho_\lambda$ contains some $v_s$. The coefficient
$c_\rho = q^{-1}(q^2 - q^{-2\rho})/(1 - q^{-2\rho})$ of $v_{s_i s}$ in $\sigma_i v_s$ is zero only for
$\rho = -1$, when $s_i s$ is not standard. Hence the submodule contains $v_{s_i s}$ whenever $s_i s$ is
standard, and any two standard tableaux of one shape are joined by such swaps, so it is everything:
$\rho_\lambda$ is irreducible. Two different shapes have different joint eigenvalues, so the
$\rho_\lambda$ are pairwise non-isomorphic. The same projections and swaps produce every matrix unit of
every block, so $H_n(R,q) \to \prod_{\lambda \vdash n} \mathrm{End}(V_\lambda)$ is onto. The two sides
have the same dimension, $n! = \sum_\lambda d_\lambda^2$, so the map is an isomorphism, and the
$\rho_\lambda$ are all the irreducible representations.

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

**Remarks (not part of the proof)**

*Generality.* The argument uses only the four scalar identities, so the relations hold over any
commutative ring in which $q$ and every $q^{2k} - 1$, $k \neq 0$, are invertible. Over $\mathbb{R}$
the coupling can be symmetrised as in (ii).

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
