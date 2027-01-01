The idea is that the Reeb readouts act by scalars on each weight, while $X_\pm$ move between the two chiralities. Squaring $D$ therefore produces a cross term with coefficient $u(\varphi+\psi)$. Once that term is removed, the commutation relation turns both diagonal entries into the same Casimir.

For item 1, apply $D$ twice and collect terms. The first entry is $\varphi(\varphi x+uX_+y)+uX_+(uX_-x+\psi y)$, which is $\varphi^2x+u^2X_+X_-x+u(\varphi+\psi)X_+y$. The second entry is symmetric. If $u(\varphi+\psi)=0$ the cross term is zero. For the converse, take $z$ of weight $m$ with counit $1$: $\alpha^m$ if $m\ge0$, $\delta^{-m}$ if $m<0$. Put $y=\beta z\in F_{m-1}$. The fields are twisted derivations, $X_+(\beta z)=q^{-m}(X_+\beta)z+\beta X_+z$, and $X_+\beta=\alpha$. The counit is multiplicative with $\varepsilon(\alpha)=1$ and $\varepsilon(\beta)=0$, so $\varepsilon(X_+y)=q^{-m}$. Applying $\varepsilon$ to $u(\varphi+\psi)X_+y=0$ gives $u(\varphi+\psi)q^{-m}=0$, and $q$ is a unit.

For item 2, let $x\in F_n$. Then $X_+x\in F_{n+2}$, and the relation on $F_{n+2}$ gives $X_-X_+(X_+x)=q^{-2}X_+X_-(X_+x)-c_{n+2}X_+x$. Hence
$$
\Omega X_+x = q^{n+2}X_-X_+X_+x+b(n+2)X_+x = q^{n}X_+X_-X_+x+\bigl(b(n+2)-q^{n+2}c_{n+2}\bigr)X_+x,
$$
which is $X_+\Omega x$ exactly when $b(n+2)-q^{n+2}c_{n+2}=b(n)$. For $X_-$, apply $X_-$ to the relation on $F_n$, so that $X_-X_-X_+x=q^{-2}X_-X_+X_-x-c_nX_-x$. Comparing with $\Omega X_-x=q^{n-2}X_-X_+X_-x+b(n-2)X_-x$ gives the same recursion at $n-2$. A solution is built on each parity class by fixing $b(0)=b(1)=0$ and running the recursion upwards and downwards.

For item 3, set $\psi=-\varphi$, so item 1 leaves the diagonal. On $y\in F_{m-1}$, $u^2X_-X_+y=u^2q^{1-m}(\Omega y-b(m-1)y)$. On $x\in F_{m+1}$ the relation gives $X_+X_-x=q^2(X_-X_+x+c_{m+1}x)$, and $u^2q^2X_-X_+x=u^2q^{1-m}(\Omega x-b(m+1)x)$. The recursion $b(m+1)=b(m-1)+q^{m+1}c_{m+1}$ cancels the $c_{m+1}$ term, so both entries equal $u^2q^{1-m}\Omega+\varphi^2-u^2q^{1-m}b(m-1)$. The coefficients are matched using only $q^{1-m}q^{m+1}=q^2$ and $q^{1-m}q^{m-1}=1$. No inverse other than that of $q$ is used, and $X_+$, $X_-$ and $D$ are never assumed to commute.
