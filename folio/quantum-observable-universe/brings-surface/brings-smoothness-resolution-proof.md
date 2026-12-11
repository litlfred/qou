**Proof.** Smoothness is a Jacobian computation, and it reduces to a fact about Vandermonde determinants: the three power sums can fail to be transverse only at a point whose coordinates take at most two values, and the equations rule such points out. The resolution statement then follows from smoothness of the colour cubic, which makes the colour difference a local coordinate at each branch point.

*Item 1: smoothness.* By the Jacobian criterion, $\mathcal{S}=\{p_1=p_2=p_3=0\}\subset\mathbb{P}^4$ is a smooth curve at a point $x\neq0$ as soon as the $3\times5$ Jacobian $\partial(p_1,p_2,p_3)/\partial(x_0,\dots,x_4)$ has rank $3$ there. Its columns are $(1,2x_i,3x_i^2)^{\mathsf T}$, so the minor on columns $i,j,k$ is $6$ times a Vandermonde determinant,
$$
  \det J_{ijk}(x)=6\,(x_j-x_i)(x_k-x_i)(x_k-x_j).
$$
Rank $3$ fails only if every such minor vanishes, that is, if among any three coordinates two are equal, so that the coordinates take at most two distinct values $a$ and $b$. Then $(x_r-a)(x_r-b)=0$ for every $r$, and summing over $r$ gives $p_2-(a+b)p_1+5ab=0$, hence $ab=0$ on $\mathcal{S}$. Say $a=0$: the coordinates are $0$ or $b$, and $p_1=m\,b=0$ with $m$ the number of coordinates equal to $b$, so $b=0$ or $m=0$. Either way $x=0$, which is not a point of $\mathbb{P}^4$. So the Jacobian has rank $3$ everywhere on $\mathcal{S}$, the three hypersurfaces meet transversally, and $\mathcal{S}$ is smooth. (The equation $p_3=0$ is not needed for this step.)

*Item 2: the branch points need no external resolution.* The colour values over a point $z$ are the three roots $r_1, r_2, r_3$ of the colour cubic $F(X,z)=0$ ([colour cubic](#prop:color-elliptic)). The discriminant of $F$ in $X$ is the product of the squared differences of the roots, and it equals $-D(z,1)$:
$$
  (r_1-r_2)^2\,\bigl((r_1-r_3)(r_2-r_3)\bigr)^2 = -D(z,1).
$$
Let $z_c$ be a branch point, so $D(z_c,1)=0$, and write $D(z,1) = (z-z_c)\,Q(z,z_c)$ with $Q$ the divided difference, so that $Q(z_c,z_c) = D'(z_c)$. With $\delta = r_1 - r_2$ the identity reads
$$
  \delta^2\,\bigl((r_1-r_3)(r_2-r_3)\bigr)^2 = -(z-z_c)\,Q(z,z_c).
$$
Two facts make both cofactors units near the branch point. First, $D'(z_c)\neq0$: an explicit Bézout identity $A\,D + B\,D' = 16000$ shows that $D$ and $D'$ have no common zero, so every branch point is a simple zero of the discriminant. Second, $(r_1-r_3)(r_2-r_3)\neq0$ at $z_c$: if all three roots met, Vieta's formulas would give $3r = -(z+1)$, $3r^2 = z^2+z+1$ and $r^3 = -(z^3+z^2+z+1)$, and these three equations have no common solution (eliminating $r$ leaves $2z^2+z+2$ and $(z+1)(13z^2-z+13)$, which are coprime). So only two sheets meet, and $z - z_c$ equals $\delta^2$ times a function that does not vanish at the branch point.

This is what "intrinsic" means here. The projection to the $z$-line looks singular at $z_c$ because two sheets meet, but $\delta$ (equivalently $X-X_c$) is a holomorphic coordinate on the curve itself, in which the projection is the double cover $\delta\mapsto z_c+\tfrac c4\delta^2(1+O(\delta))$. The parameter one would introduce by blowing up the collision is already present as a difference of colour coordinates, so the smooth curve needs no further resolution. $\square$
