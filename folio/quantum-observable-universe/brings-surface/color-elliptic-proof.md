**Proof sketch.** Let $p_k=\sum_j x_j^k$ be the power sums, so :refterm[Bring's surface]{#brings-surface} is $p_1=p_2=p_3=0$. For the color coordinate $x_2$ one has the polynomial identity
$$
  6\,h_3(x_2,x_0,x_1) = A\,p_1 + 3(x_0+x_1+x_2)\,p_2 + 2\,p_3,
$$
where $A=x_0^2+2x_0x_1+2x_0x_2-x_0x_3-x_0x_4+x_1^2+2x_1x_2-x_1x_3-x_1x_4+x_2^2-x_2x_3-x_2x_4-2x_3^2+2x_3x_4-2x_4^2$. Hence $h_3(x_2,x_0,x_1)=0$ on Bring's surface, and by the symmetry in $x_2,x_3,x_4$ the same holds for $x_3$ and $x_4$. Dividing by $x_1^3$ and expanding $h_3(X,z,1)$ gives the cubic. No normalisation of $x_0+x_1$ is needed.

The plane cubic $h_3(X,z,w)=0$ is smooth: its three partial derivatives vanish together only at $X=z=w=0$. A smooth plane cubic has genus $1$. The discriminant of the cubic in $X$ is $-D(z,1)$, with $D$ the binary sextic of the statement; its zeros give the branch points and the singular fibres of $\mathcal{E}_z$. Smoothness, the discriminant identity, and the dehomogenisation follow by direct polynomial verification.

For item 2: when $D(z,1)\neq0$ the cubic $F(\,\cdot\,,z)$ has three distinct roots, so $y^2=F(X,z)$ is a smooth curve of genus $1$ branched over those roots and $\infty$; its $j$-invariant is a rational function of the coefficients of $F$, hence of $z$, and the curve acquires a node exactly where two roots collide, that is at the zeros of $D$.

The plane cubic $h_3(X,z,w)=0$ is projectively equivalent to the curve 50a1, $Y^2Z+XYZ+YZ^2=X^3-XZ^2-2Z^3$. The integer matrix
$$
  M=\begin{pmatrix}-1&-1&-3\\-3&2&1\\2&2&1\end{pmatrix},\qquad \det M=25,
$$
carries the 50a1 form to $25\,h_3$, and $5M^{-1}$, which has integer entries, carries $h_3$ to $5$ times the 50a1 form. Since $M\cdot 5M^{-1}=5I$, the map $[p]\mapsto[Mp]$ is an isomorphism of the two plane cubics over any commutative ring in which $5$ is invertible, in particular over $\mathbb{Q}$; hence $j(\mathcal{E}_{\mathrm{col}})=j(\text{50a1})=-25/2$. The flex $[-1:1:0]$ of $h_3$ is sent to the point at infinity $[0:1:0]$. These identities are verified in Lean (`QOU.BringsSurface.ColourCubicIso50a1`).

One claim is not established here: the identification of the monodromy of $\mathcal{E}_z$ around the six singular fibres with the holonomy generators $H_1,H_2$.
