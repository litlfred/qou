Near the unit matrix, $\mathrm{SL}_2$ is cut down to a point by three equations, $\beta = 0$, $\gamma = 0$, $\alpha = 1$. The quantum versions of these three elements still form a regular sequence, and they commute up to powers of $q$. They give a resolution of the bimodule $A$ of length $3$. Going through the resolution, the value $\alpha = 1$ moves to $\alpha = q^2$; this shift is what $\nu$ records.

The relations of $A$ are $\alpha\beta = q\beta\alpha$, $\alpha\gamma = q\gamma\alpha$, $\beta\delta = q\delta\beta$, $\gamma\delta = q\delta\gamma$, $\beta\gamma = \gamma\beta$, $\alpha\delta = 1 + q\beta\gamma$ and $\delta\alpha = 1 + q^{-1}\beta\gamma$. The coproduct is that of a $2 \times 2$ matrix with rows $(\alpha, \beta)$ and $(\gamma, \delta)$, and the antipode is $S(\alpha) = \delta$, $S(\beta) = -q^{-1}\beta$, $S(\gamma) = -q\gamma$, $S(\delta) = \alpha$. One writes $\Delta(a) = \sum a_1 \otimes a_2$.

**Step 1: a regular sequence.** The monomials $\alpha^n\beta^i\gamma^j$ and $\delta^n\beta^i\gamma^j$ form a basis of $A$ over $R$. Right multiplication by $\beta$ or by $\gamma$ raises one exponent by one. So $x\beta = 0$ implies $x = 0$, and $x\gamma \in A\beta$ implies $x \in A\beta$. Modulo $A\beta + A\gamma$ there remain the powers $\alpha^n$, $n \in \mathbb{Z}$, with $\alpha^{-1} = \delta$, and right multiplication by $\alpha$ moves $\alpha^n$ to $\alpha^{n+1}$. Let $l \in R$ and $x(\alpha - l) \in A\beta + A\gamma$. The coefficients $x_n$ of $x$ at $\alpha^n$ satisfy $x_n = l\,x_{n+1}$, and only finitely many are nonzero, so all vanish and $x \in A\beta + A\gamma$. Thus $\beta, \gamma, \alpha - l$ is a regular sequence for right multiplication.

The map that fixes the generators is an anti-isomorphism from $A$ to $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$. It carries the result to left multiplication: $\beta, \gamma, \alpha - l$ is also regular when the ideals are $\beta A$ and $\beta A + \gamma A$.

Let $\chi \colon A \to R$ be a character with $\chi(\beta) = \chi(\gamma) = 0$. Then $x - \chi(x)$ lies in $A\beta + A\gamma + A(\alpha - \chi(\alpha))$ for every $x$. It holds for the generators; for $\delta$ use $\chi(\alpha)\chi(\delta) = 1$ and $\delta\alpha = 1 + q^{-1}\beta\gamma$. It passes to products because $xy - \chi(xy) = x(y - \chi(y)) + (x - \chi(x))\chi(y)$. In the same way $x - \chi(x) \in \beta A + \gamma A + (\alpha - \chi(\alpha))A$.

**Step 2: a Koszul complex.** Let $E$ be an $R$-algebra with elements $b, c, a$ such that $bc = cb$, $ab = q\,ba$, $ac = q\,ca$, and let $b, c, a - l$ be regular for right multiplication. Consider
$$
0 \longrightarrow E \xrightarrow{\ d_3\ } E^3 \xrightarrow{\ d_2\ } E^3 \xrightarrow{\ d_1\ } E,
$$
$$
\begin{aligned}
d_1(x, y, z) &= xb + yc + z(a - l),\\
d_2(x, y, z) &= \bigl(y(a - ql) - xc,\ \ xb + z(a - ql),\ -q(yb + zc)\bigr),\\
d_3(w) &= \bigl(w(a - q^2l),\ q\,wc,\ -q\,wb\bigr).
\end{aligned}
$$
The rule $(a - qr)b = q\,b(a - r)$, and the same rule for $c$, make this a complex; they are the reason why $l$ is replaced by $ql$ and then by $q^2l$. It is exact. Suppose $d_1(x, y, z) = 0$. Then $z(a - l) \in Eb + Ec$, so $z \in Eb + Ec$, and subtracting a value of $d_2$ one reaches $z = 0$. Now $yc \in Eb$, so $y \in Eb$, and subtracting another value one reaches $y = 0$. Then $xb = 0$ and $x = 0$. Suppose $d_2(x, y, z) = 0$. Then $zc = -yb$ gives $z = wb$ for some $w$, and $(y + wc)b = 0$ gives $y = -wc$. Adding $q^{-1}d_3(w)$ one reaches $y = z = 0$, and then $xb = 0$. Finally $d_3$ is injective because $wb = 0$ implies $w = 0$.

**Step 3: the resolution of the bimodule $A$.** Put $E = A^e$ and $\Delta'(a) = \sum a_1 \otimes S(a_2)$. This is a homomorphism of algebras $A \to A^e$. The map
$$
A \otimes_R A \to A^e, \qquad a \otimes y \mapsto (1 \otimes y)\,\Delta'(a)
$$
is bijective, with inverse $x \otimes y \mapsto \sum x_1 \otimes x_2y$. It turns right multiplication by $\Delta'(x)$ into right multiplication by $x$ on the first factor. With a basis of the second factor, $A^e$ becomes a direct sum of copies of $A$, so the elements $b = \Delta'(\beta)$, $c = \Delta'(\gamma)$, $a = \Delta'(\alpha)$ satisfy the hypotheses of step 2 with $l = 1$.

Let $\pi \colon A^e \to A$, $x \otimes y \mapsto xy$. Then $\pi(e\,\Delta'(a)) = \varepsilon(a)\pi(e)$, so $\pi \circ d_1 = 0$. Conversely let $e = \sum (1 \otimes y)\Delta'(a)$ with $\pi(e) = \sum \varepsilon(a)y = 0$. Then $e = \sum (1 \otimes y)\Delta'(a - \varepsilon(a))$, and step 1 for the character $\varepsilon$ puts $e$ in the image of $d_1$. So the Koszul complex is a free resolution of $A$ of length $3$. This proves item 2.

**Step 4: the group $\mathrm{Ext}^3$.** A map $A^e \to N$ is given by the image $n$ of $1$. It extends along $d_3$ to $(A^e)^3$ exactly when $n \in bN + cN + (a - q^2)N$. Hence
$$
\mathrm{Ext}^3_{A^e}(A, N) \cong N \big/ \bigl(bN + cN + (a - q^2)N\bigr),
$$
naturally in $N$. One now describes the subgroup on the right without coordinates.

Let $\chi$ be the character with $\chi(\alpha) = q^2$, $\chi(\delta) = q^{-2}$, $\chi(\beta) = \chi(\gamma) = 0$. Then
$$
\sum S(a_2)\,\nu(a_1) = \chi(a) \qquad (a \in A). \tag{$*$}
$$
The left side at a product $aa'$ is $\sum S(a'_2)\,S(a_2)\nu(a_1)\,\nu(a'_1)$, so it is enough to check the generators. For $\alpha$ it is $q^2\delta\alpha - q\gamma\beta = q^2$, for $\beta$ it is $-q\beta\alpha + \alpha\beta = 0$, for $\gamma$ it is $\delta\gamma - q^{-1}\gamma\delta = 0$, and for $\delta$ it is $-q^{-1}\beta\gamma + q^{-2}\alpha\delta = q^{-2}$.

Let $\tau \colon A^e \to A$, $\tau(u \otimes v) = v\,\nu(u)$. This map is onto, and
$$
\tau\bigl(e\,(u \otimes v)\bigr) = v\,\tau(e)\,\nu(u), \qquad \tau\bigl(\Delta'(a)\,e\bigr) = \chi(a)\,\tau(e),
$$
the second by $(*)$. So $\tau$ vanishes on $K = bA^e + cA^e + (a - q^2)A^e$. In fact $K$ is the kernel of $\tau$. The antipode is bijective, so $a \otimes x \mapsto \Delta'(a)(x \otimes 1)$ is a bijection $A \otimes_R A \to A^e$ too. Write $e = \sum \Delta'(a)(x \otimes 1)$. If $\tau(e) = \nu\bigl(\sum \chi(a)x\bigr) = 0$, then $e = \sum \Delta'(a - \chi(a))(x \otimes 1)$, and step 1 for $\chi$ puts $e$ in $K$.

For $N = A^e$ this gives $\mathrm{Ext}^3_{A^e}(A, A^e) = A^e/K \cong A$ by $\tau$, and the first formula for $\tau$ is the action stated in item 3.

For general $N$ the subgroup is $KN$. It contains $un - n\nu(u)$, because $\tau(u \otimes 1 - 1 \otimes \nu(u)) = 0$. Conversely let $e = \sum u \otimes v$ with $\sum v\nu(u) = 0$. In $A^e$ one has $(1 \otimes \nu(u))(1 \otimes v) = 1 \otimes v\nu(u)$, so
$$
e\,n = \sum \bigl(u \otimes 1 - 1 \otimes \nu(u)\bigr)(1 \otimes v)\,n ,
$$
a sum of elements $un' - n'\nu(u)$. This is item 4.

**Step 5: the lower groups for $N = A^e$.** Applying $\mathrm{Hom}_{A^e}(\,\cdot\,, A^e)$ to the resolution gives a complex of right $A^e$-modules with left multiplications by $b$, $c$ and $a - 1$, $a - q$, $a - q^2$. By the bijection $a \otimes x \mapsto \Delta'(a)(x \otimes 1)$ and step 1, the sequence $b, c, a - q^2$ is regular for left multiplication on $A^e$. The argument of step 2, with left and right exchanged, shows that the complex is exact except at its last term. So $\mathrm{Ext}^i_{A^e}(A, A^e) = 0$ for $i \le 2$, and item 3 follows with item 2.

**Step 6: rigidity.** The map $x \otimes y \mapsto x \otimes \nu^{-1}(y)$ is an isomorphism of left $A^e$-modules from $A^e$ to $\omega \otimes_R \omega$ with the outer action $x(u \otimes v)y = xu \otimes v\nu^{-1}(y)$. So the groups $\mathrm{Ext}^i_{A^e}(A, \omega \otimes_R \omega)$ are those of item 3. The inner action $x(u \otimes v)y = u\nu^{-1}(y) \otimes xv$ corresponds to right multiplication by $\nu^{-1}(y) \otimes \nu(x)$ on $A^e$. By item 3 it acts on $\mathrm{Ext}^3 \cong A$ by $z \mapsto \nu(x)\,z\,y$. In terms of $w = \nu^{-1}(z)$ this is $w \mapsto x\,w\,\nu^{-1}(y)$, the bimodule structure of $\omega$. This is item 5.

The complex $\omega[3] \otimes_R \omega[3]$ is $\omega \otimes_R \omega$ in degree $-6$. So $R\mathrm{Hom}_{A^e}(A, \omega[3] \otimes_R \omega[3])$ has cohomology only in degree $3 - 6 = -3$, where it is $\omega$. A complex with cohomology in one degree is isomorphic to that cohomology in the derived category, so the complex is $\omega[3]$. This is the rigidifying isomorphism.

**Step 7: modules.** Let $M$ be a left $A$-module that is projective over $R$, and let $V = A \otimes_R M$, a projective left $A$-module. The algebra $A^e$ acts on $V$ from the right by $(y \otimes m)(x \otimes z) = yx \otimes zm$, and this action commutes with the left action of $A$. The elements $b$, $c$, $a - 1$ of step 3 act on $V$ by commuting-up-to-$q$ operators, and the formulas of step 2 give a complex
$$
0 \to V \to V^3 \to V^3 \to V \to M \to 0, \qquad V \to M,\ \ y \otimes m \mapsto ym .
$$
It is exact, for the same reasons as before. The bijection $x \otimes m \mapsto (1 \otimes m)\Delta'(x)$ from $A \otimes_R M$ to $V$ turns the action of $\Delta'(x)$ into right multiplication by $x$ on $A$. As $M$ is a direct summand of a free $R$-module, $V$ is a direct summand of a sum of copies of $A$ for these operators, and regularity passes to it. If $\sum y\,m = 0$, then the argument of step 3 with $M$ in place of the second factor puts $\sum y \otimes m$ in the image of $V^3$. So $M$ has a resolution of length $3$ by projective $A$-modules.

Right $A$-modules are left modules over $A^{\mathrm{op}} \cong \mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$, so the same holds for them. This is item 1. $\square$
