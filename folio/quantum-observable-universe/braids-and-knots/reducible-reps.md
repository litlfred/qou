A representation $\rho\colon\pi_1(S^3\setminus K)\to\mathrm{PSL}(2,\mathbb{C})$ is *reducible* when all elements of its image fix one point of $\mathbb{P}^1(\mathbb{C})$. This holds exactly when the image is upper triangular in one basis of $\mathbb{C}^2$. The two diagonal entries, defined up to a common sign, are then characters, which factor through the abelianisation of the knot group. The commutator subgroup acts by unipotent matrices, and these commute with each other.

The image consists of motions with a common axis only if it also fixes a second point, that is, only if it is diagonal in one basis. A reducible representation need not have this property, and it need not be abelian. For the trefoil group $\langle x, y \mid xyx = yxy\rangle$, the maps $x\colon z\mapsto tz$ and $y\colon z\mapsto tz+1$ with $t^2-t+1=0$ satisfy the relation and fix $\infty$, but they do not commute. If no point is fixed, the image spans all $2\times 2$ matrices. This is Burnside's theorem, and it holds over every algebraically closed field.

The [quantum group](#def:quantum-su2) $\mathcal{U}_q(\mathfrak{su}(2))$ shows the same division. A one-dimensional representation sends $E$ and $F$ to $0$ and $K$ to $\pm 1$, so it sees only the Cartan part. On the two-dimensional irreducible representation $E$ and $F$ act off the diagonal, and the image of $\mathcal{U}_q$ is the full matrix algebra.

The relations of $\mathcal{U}_q$ make sense over any commutative ring in which $q$ and $q-q^{-1}$ are invertible. The monomials $F^{c}E^{a}K^{n}$ ($c, a \in \mathbb{N}$, $n \in \mathbb{Z}$) are a basis over every such ring, also when $q$ is a root of unity. In particular $\mathcal{U}_q$ is free, hence flat, over the ring $\mathbb{Z}[q^{\pm 1}, (q-q^{-1})^{-1}]$ of the parameter. Filter $\mathcal{U}_q$ by the degree $c+a$. Up to terms of lower degree,
$$
  F^{c}E^{a}K^{n}\cdot F^{c'}E^{a'}K^{n'} \equiv q^{2n(a'-c')}\,F^{c+c'}E^{a+a'}K^{n+n'}.
$$
So the associated graded algebra $\mathrm{gr}\,\mathcal{U}_q$ is commutative up to powers of $q^2$, and it is commutative exactly when $q^2=1$.

If all quantum integers $[m]_q$, $m \geq 1$, are invertible, the basis agrees with the Lusztig divided-power monomials $F^{(c)}E^{(a)}K^{n}$ up to the units $[a]_q!\,[c]_q!$. If $[l]_q=0$ for some $l \geq 1$, then $\mathcal{U}_q$ contains no divided powers $E^{(m)}$, $F^{(m)}$ with $m \geq l$, and Lusztig's form is a different algebra.

A positive-characteristic analogue is the [integration theorem](#prop:skew-poisson-integration). Over a commutative ring of characteristic $p$, it takes a free algebra modulo the relations $\eta\zeta-\zeta\eta=\pi(\eta,\zeta)$ and the $p$-th power relations. When these relations form a Gröbner--Shirshov basis, the normal words are a PBW basis, and strong multiplicativity of $\pi$ is the condition for the comultiplication to descend to the quotient. That theorem concerns formal groups over the ring itself, not lifts.
