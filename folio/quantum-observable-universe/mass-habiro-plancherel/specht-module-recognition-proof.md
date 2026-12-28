Over a field of characteristic $0$ one would split $V$ into irreducible representations. Over $R$ there is nothing to split. Instead one uses identities in $\mathbb{Z}[S_n]$, which can be checked on the rational Specht modules and then hold on every representation over every ring.

**Central elements.** For a tableau of shape $\nu$ let $C$ be the group of permutations that preserve each column, $\kappa=\sum_{\pi\in C}\mathrm{sgn}(\pi)\,\pi$, and $z_\nu=\sum_{g\in S_n}g\kappa g^{-1}$, a central element of $\mathbb{Z}[S_n]$. The element $\kappa$ maps $S^\nu$ to the multiples of the polytabloid, and the trace of $\kappa$ on $S^\nu$ is $|C|$. So $z_\nu$ acts on $S^\nu$ as an integer $c_\nu$ with $c_\nu\dim S^\nu=n!\,|C|$. This integer is the same over every ring. It divides $n!\,|C|$, which divides $(n!)^2$, so it is a unit in $R$.

**Killing elements of $\mathbb{Z}[S_n]$.** An element of $\mathbb{Z}[S_n]$ that acts as zero on every rational Specht module is zero. Let $w\in\mathbb{Z}[S_n]$ act as zero on $S^\nu_{\mathbb{Q}}$ for all $\nu$ outside a set $D$ of partitions. Then $w\prod_{\nu\in D}(c_\nu-z_\nu)$ acts as zero on all rational Specht modules, so it is zero. If $V$ has no sign vectors for the shapes $\nu\in D$, then $\kappa V=0$ for these shapes, so $z_\nu$ acts as zero on $V$ and $\prod c_\nu\cdot w$ acts as zero. Since the $c_\nu$ are units, $w$ acts as zero on $V$.

**A map $S^\mu\to V$.** Let $\kappa$ belong to $t$. On $S^\mu$ one has $\kappa x=L(x)e_t$ for a linear form $L$. Averaging $x\mapsto L(x)v$ over $S_n$ gives the equivariant map

$$\psi(x)=\sum_{g\in S_n}L(g^{-1}x)\,g v .$$

For $V=S^\mu$ and $v=e_t$ this is $z_\mu x=c_\mu x$. The claim is that $\psi(e_t)=c_\mu v$ in general. The coefficients $L(g^{-1}e_t)$ are integers that do not depend on the ring, so $b=\sum_gL(g^{-1}e_t)\,g$ is an element of $\mathbb{Z}[S_n]$, and one has to show $(b-c_\mu)v=0$. The element $(b-c_\mu)\kappa$ acts as zero on $S^\mu_{\mathbb{Q}}$, by the case $V=S^\mu$. It acts as zero on $S^\nu_{\mathbb{Q}}$ unless $\mu\trianglerighteq\nu$, because $\kappa$ does. By (2) and the previous step it acts as zero on $V$. As $v$ is a sign vector, $\kappa v=|C|v$, and $|C|$ divides $n!$, so it is a unit. Hence $(b-c_\mu)v=0$. So $\varphi=c_\mu^{-1}\psi$ is an equivariant map $S^\mu\to V$ with $\varphi(e_t)=v$.

**A left inverse.** Averaging $y\mapsto l(\kappa y)\,e_t$ over $S_n$ gives an equivariant map $V\to S^\mu$. Because $\kappa\,g\,\psi(x)=c_\mu L(gx)\,v$ and $l(v)=1$, its composite with $\psi$ is $c_\mu^2$. After division by $c_\mu$ it is an equivariant map $r\colon V\to S^\mu$ with $r\varphi=1$. In particular $r$ is onto.

**Conclusion.** Let $p\colon S^\mu\to V$ be the linear surjection from (3). Then $r p$ is a surjective endomorphism of the finitely generated module $S^\mu$ over a commutative ring, so it is injective. Hence $r$ is injective as well, $r$ is an isomorphism, and $r(v)=r\varphi(e_t)=e_t$.

**Over a field.** A vector $v$ is non-zero exactly when some linear form takes the value $1$ on it. The space $V$ is a quotient of $S^\mu$ exactly when it has finite dimension at most $\dim S^\mu$.

**The module $S^{(2,1)}$ and its dual.** A tabloid of shape $(2,1)$ is determined by the label $b$ in its second row. Sending it to the unit vector of $b$ identifies the permutation module with $R^3$. A tableau with first column $a,b$ has the polytabloid $\{t\}-\{(a\,b)\,t\}$, which goes to the vector with $1$ at $b$ and $-1$ at $a$. These vectors span the vectors of sum zero, so $S^{(2,1)}=\{x\in R^3:\sum x_i=0\}$. The pairing $\sum x_iy_i$ with a vector $x\in R^3$ is a linear form in $y\in S^{(2,1)}$. Every linear form arises in this way, because $S^{(2,1)}$ has the basis $(1,0,-1)$, $(0,1,-1)$. The form is zero exactly when all $x_i$ are equal. Hence the dual is $R^3/R(1,1,1)$.

Suppose that $6$ is not a zero divisor. The three hypotheses hold for $S^{(2,1)}$ itself. In (2) one uses that a sign vector $v$ of $S^\mu$ for the columns of shape $\nu$ satisfies $\kappa v=|C|v$, that $|C|$ divides $n!$, and that $\kappa S^\mu=0$ unless $\nu\trianglerighteq\mu$. For the dual, take the class of the vector with $1$ at $a$ and $-1$ at $b$. It is a sign vector for the columns of $t$. If $c$ is the third label, the form $x\mapsto x_a-x_c$ is $1$ on it. This is (1). The equivariant map

$$R^3/R(1,1,1)\to S^{(2,1)},\qquad [x]\mapsto 3x-\Big(\sum x_i\Big)(1,1,1)$$

is injective because $3$ is not a zero divisor, so (2) passes from $S^{(2,1)}$ to the dual. For (3), the linear map that takes $y$ with sum zero to the class of $(y_0,y_1,0)$ is onto, since $x$ and $(x_0-x_2,\,x_1-x_2,\,0)$ have the same class.

**When the two are isomorphic.** If $3$ is invertible, the map above is an isomorphism with inverse $y\mapsto[y/3]$. For the converse, let $w=(1,1,-2)$ in $S^{(2,1)}$. Modulo $3$ it is $(1,1,1)$, so $gw-w\in 3S^{(2,1)}$ for all $g\in S_3$. In the dual, a class $[x]$ with $g[x]-[x]\in3\,R^3/R(1,1,1)$ for all $g$ is itself a multiple of $3$: for $g=(i\,j)$ the vector $gx-x$ has the entry $x_j-x_i$ at $i$ and $0$ at the third place, so $x_j-x_i\in3R$, and $x-x_0(1,1,1)\in3R^3$. An isomorphism would therefore make $w$ a multiple of $3$ in $S^{(2,1)}$. Its first entry is $1$, so $3$ would be invertible. $\square$
