The prolonged Seiberg--Witten periods $a_D^{(n)} = \varphi(M^n v_0)$ are orbits of
the jet-prolongation operator $M$
([abelianisation along a cycle](#meqou-geometry-and-mass:prop:mi-sw-abelianisation)) acting on the
Gauss--Manin period space $V$ of the SW family over :refterm[Bring's surface]{#meqou-foundations:brings-surface}. Since $V$
is **finite-rank** — it is the de Rham cohomology of the family, $\dim V \leq 2g
= 8$ for the genus-$4$ Bring curve — the operator $M$ satisfies its
characteristic polynomial (Cayley--Hamilton):
$M^d = \sum_{j<d} c_j\,M^j$ with $d \leq \mathrm{rank}\, V$ and $c_j$ the
characteristic-polynomial coefficients. Therefore the operator powers — and
hence the periods — satisfy the depth-$d$ linear recurrence

$$
M^{\,n+d} = \sum_{j<d} c_j\,M^{\,n+j},
\qquad
a_D^{(n+d)} = \sum_{j<d} c_j\,a_D^{(n+j)},
$$

with **$n$-independent** kernel $c$, for every $n$.

The terms of the binding recurrence do not satisfy a recurrence of this kind, so [they are not prolonged periods](#prop:binding-terms-not-prolonged-periods) of such an operator.
