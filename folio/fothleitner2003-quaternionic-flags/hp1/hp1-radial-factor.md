We would like more natural coordinates for $\mathbb{H}$, namely if $v=\rho\cdot\exp(\theta_1 i)\exp(\theta_2 j)\exp(\theta_3 k)\in\mathbb{H}$, then we have $\aleph = \frac{g(\rho)}{\rho^3}\,\partial_\rho\wedge\Theta$, for $\Theta=\partial_{\theta_1}\wedge\partial_{\theta_2}\wedge\partial_{\theta_3}$, the $\mathrm{Sp}(1)$-invariant $3$-vector field on $\mathrm{Sp}(1)\simeq S^3$. To find $g(\rho)$, we divide $\aleph$ by its value at $v=0$, the South pole. After a computer assisted computation we see that $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$. Thus we have proved that:

**Proposition 4.2.** *The invariant quatrisson structure on $S^4\simeq\mathbb{HP}^1$ is given by*

$$
\chi := \frac{(1+\rho^2)^4}{\rho^3}\,\partial_\rho\wedge\Theta
$$

*and the Bruhat quatrisson structure is given by*

$$
\aleph = \frac{(1+\rho^2)(1+3\rho^4)}{\rho^3}\,\partial_\rho\wedge\Theta .
$$

*In particular we have that* $\aleph = \frac{1+3\rho^4}{(1+\rho^2)^3}\,\chi$.

> **Erratum E4.2 (settled by the author 2026-12-04: Proposition 4.2 is right).** The two displays of Proposition 4.2 agree with each other (Lean: `FothLeitner2003.HP1.aleph_eq_ratio_mul_chi`), but the sentence before it does not: with $\aleph=\frac{g(\rho)}{\rho^3}\partial_\rho\wedge\Theta$, Proposition 4.2 gives $g(\rho)=(1+\rho^2)(1+3\rho^4)$, and the printed $g(\rho)=\frac{1+3\rho^4}{(1+\rho^2)^3}$ is the ratio $\aleph/\chi$. The two differ at every $\rho\ne 0$ (Lean: `FothLeitner2003.HP1.printed_g_ne`). The value of $\aleph/\chi$ itself is proved below.

**Corrected sentence (this edition, erratum E4.2).** After a computer assisted computation we see that $g(\rho)=(1+\rho^2)(1+3\rho^4)$, so that $\aleph/\chi = \frac{1+3\rho^4}{(1+\rho^2)^3}$.

**Proof of the factor (this edition).** Put $r=(1+\rho^2)^{-1/2}$. Translate the tangent space at $\Sigma k_x$ from the right to $\mathfrak{sp}_2/\mathfrak{s}\simeq\mathbb{H}$, where a matrix is read off by its entry $u$ at $(1,2)$. There the invariant field $\chi$ is a constant multiple of the volume element $\omega$ of $\mathbb{H}$, and $\aleph$ is the image of $\mathrm{Ad}_{k_x}\Lambda-\Lambda$, a multiple of $\omega$ that depends on $v$. Multiplying out $k_xXk_x^*$ for the matrix $X\in\mathfrak{sp}_2$ with entry $u$ at $(1,2)$, entry $-\bar u$ at $(2,1)$ and zero diagonal gives, modulo the diagonal,

$$
\mathrm{Ad}_{k_x}\colon u\mapsto-r^2(\bar vu\bar v+\bar u).
$$

Write $v=\rho w$ with $|w|=1$, and $u=wy$. Then $\bar vu\bar v+\bar u=(\rho^2y+\bar y)\bar w$. Multiplication by a unit quaternion on either side has determinant $1$. The map $y\mapsto\rho^2y+\bar y$ multiplies $1$ by $\rho^2+1$ and each of $i,j,k$ by $\rho^2-1$. So $\mathrm{Ad}_{k_x}$ has determinant $r^8(\rho^2+1)(\rho^2-1)^3=\frac{(\rho^2-1)^3}{(\rho^2+1)^3}$ on $\mathbb{H}$, and the coefficient of $\omega$ in $\aleph$ is

$$
\frac{(\rho^2-1)^3-(\rho^2+1)^3}{(1+\rho^2)^3}=-2\,\frac{1+3\rho^4}{(1+\rho^2)^3}.
$$

At the South pole $v=0$ it is $-2$. Dividing by this value gives $\aleph/\chi=\frac{1+3\rho^4}{(1+\rho^2)^3}$, as in Proposition 4.2. $\square$

Lean: `FothLeitner2003.HP1.prop_4_2` proves this for every $v\in\mathbb{H}$, and over any commutative ring $K$ in place of $\mathbb{R}$, for $v$ in the quaternions over $K$ with $r\in K$ such that $r^2(1+|v|^2)=1$; and `alephR_kv` gives the coefficient. The formula for $\chi$ in the coordinates $\rho,\theta_1,\theta_2,\theta_3$ is not in Lean.
