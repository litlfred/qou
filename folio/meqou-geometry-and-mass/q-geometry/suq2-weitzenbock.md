*Let $R$ be a commutative ring and $q\in R$ a unit. On $\mathcal O_q(SU(2))$ let $X_+$ and $X_-$ be the raising and lowering fields of [the Podleś spinor curvature](#prop:podles-spinor-curvature-trace). They map the weight space $F_n$ to $F_{n\pm2}$ and satisfy $q^{-2}X_+X_- - X_-X_+ = c_n$ on $F_n$, where $c_n = q^{-2}+q^{-4}+\dots+q^{-2n}$ for $n\ge0$ and $c_{-k}=-(1+q^{2}+\dots+q^{2(k-1)})$. A spinor of charge $m\in\mathbb Z$ is a pair $(x,y)$ with $x\in F_{m+1}$, $y\in F_{m-1}$. For $u,\varphi,\psi\in R$ put*
$$
D(x,y)=(\varphi x+u\,X_+y,\ u\,X_-x+\psi y).
$$

1. *(The spin shift is forced.) $D^2(x,y)=\bigl(\varphi^2x+u^2X_+X_-x,\ \psi^2y+u^2X_-X_+y\bigr)+u(\varphi+\psi)\,(X_+y,\ X_-x)$. On each charge sector the cross term vanishes for every $y\in F_{m-1}$ if and only if $u(\varphi+\psi)=0$.*
2. *(The Casimir.) Let $b:\mathbb Z\to R$ satisfy $b(n+2)=b(n)+q^{n+2}c_{n+2}$; such $b$ exist. On $F_n$ put $\Omega=q^{n}X_-X_++b(n)$. Then $\Omega X_+=X_+\Omega$ and $\Omega X_-=X_-\Omega$.*
3. *(The Weitzenböck identity.) If $\psi=-\varphi$, then on the sector of charge $m$*
$$
D^2 = u^2q^{1-m}\,\Omega + \bigl(\varphi^2-u^2q^{1-m}\,b(m-1)\bigr).
$$
*The term of order zero is a scalar on each sector, the same on both chiralities.*

**Remark (not part of the statement).** The Podleś sphere is the sector $m=0$ with $\varphi=\psi=0$ and $u=1$. There [the Podleś spinor curvature](#prop:podles-spinor-curvature-trace) uses the Laplacian of the Levi-Civita connection [@mesland-rennie2024], and its curvature term $\operatorname{diag}(q^2,q^{-2})/(q^2+q^{-2})$ is not scalar. Item 3 uses the Casimir instead, and the two Laplacians differ there by a scalar on each chirality. A spinor curvature on $\mathcal O_q(SU(2))$ defined from a connection, whose Clifford image is the scalar of item 3, is not constructed here.
