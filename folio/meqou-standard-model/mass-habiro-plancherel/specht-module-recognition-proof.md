Over a field of characteristic $0$ one would split $V$ into irreducible representations. Over $R$ there is nothing to split. Instead one uses identities in $\mathbb{Z}[S_n]$, which can be checked on the rational Specht modules and then hold on every representation over every ring.

**Central elements.** For a tableau of shape $\nu$ let $C$ be the group of permutations that preserve each column, $\kappa=\sum_{\pi\in C}\mathrm{sgn}(\pi)\,\pi$, and $z_\nu=\sum_{g\in S_n}g\kappa g^{-1}$, a central element of $\mathbb{Z}[S_n]$. The element $\kappa$ maps $S^\nu$ to the multiples of the polytabloid, and the trace of $\kappa$ on $S^\nu$ is $|C|$. So $z_\nu$ acts on $S^\nu$ as an integer $c_\nu$ with $c_\nu\dim S^\nu=n!\,|C|$. This integer is the same over every ring. It divides $n!\,|C|$, which divides $(n!)^2$, so it is a unit in $R$.

**Killing elements of $\mathbb{Z}[S_n]$.** An element of $\mathbb{Z}[S_n]$ that acts as zero on every rational Specht module is zero. Let $w\in\mathbb{Z}[S_n]$ act as zero on $S^\nu_{\mathbb{Q}}$ for all $\nu$ outside a set $D$ of partitions. Then $w\prod_{\nu\in D}(c_\nu-z_\nu)$ acts as zero on all rational Specht modules, so it is zero. If $V$ has no sign vectors for the shapes $\nu\in D$, then $\kappa V=0$ for these shapes, so $z_\nu$ acts as zero on $V$ and $\prod c_\nu\cdot w$ acts as zero. Since the $c_\nu$ are units, $w$ acts as zero on $V$.

**A map $S^\mu\to V$.** Let $\kappa$ belong to $t$. On $S^\mu$ one has $\kappa x=L(x)e_t$ for a linear form $L$. Averaging $x\mapsto L(x)v$ over $S_n$ gives the equivariant map

$$\psi(x)=\sum_{g\in S_n}L(g^{-1}x)\,g v .$$

For $V=S^\mu$ and $v=e_t$ this is $z_\mu x=c_\mu x$. The claim is that $\psi(e_t)=c_\mu v$ in general. The coefficients $L(g^{-1}e_t)$ are integers that do not depend on the ring, so $b=\sum_gL(g^{-1}e_t)\,g$ is an element of $\mathbb{Z}[S_n]$, and one has to show $(b-c_\mu)v=0$. The element $(b-c_\mu)\kappa$ acts as zero on $S^\mu_{\mathbb{Q}}$, by the case $V=S^\mu$. It acts as zero on $S^\nu_{\mathbb{Q}}$ unless $\mu\trianglerighteq\nu$, because $\kappa$ does. By (2) and the previous step it acts as zero on $V$. As $v$ is a sign vector, $\kappa v=|C|v$, and $|C|$ divides $n!$, so it is a unit. Hence $(b-c_\mu)v=0$. So $\varphi=c_\mu^{-1}\psi$ is an equivariant map $S^\mu\to V$ with $\varphi(e_t)=v$.

**A left inverse.** Averaging $y\mapsto l(\kappa y)\,e_t$ over $S_n$ gives an equivariant map $V\to S^\mu$. Because $\kappa\,g\,\psi(x)=c_\mu L(gx)\,v$ and $l(v)=1$, its composite with $\psi$ is $c_\mu^2$. After division by $c_\mu$ it is an equivariant map $r\colon V\to S^\mu$ with $r\varphi=1$. In particular $r$ is onto.

**Conclusion.** Let $p\colon S^\mu\to V$ be the linear surjection from (3). Then $r p$ is a surjective endomorphism of the finitely generated module $S^\mu$ over a commutative ring, so it is injective. Hence $r$ is injective as well, $r$ is an isomorphism, and $r(v)=r\varphi(e_t)=e_t$. $\square$
