Let $p>1$, set $q=p^{2}$, and assume $1<q<5$. Let
$$
\theta_p(w) \;=\; \sum_{n\in\mathbb{Z}} p^{-n(n+1)/2}\,w^{n}
$$
be the $q$-theta series attached to the ramified binding operator
$$
L \;=\; (p^{4}z^{2}-1)\,\tau^{2} \;-\; (p^{2}-1)\,\tau \;-\; (p^{2}-1),
\qquad \tau F(z)=F(pz).
$$
Let $t_1,t_2\in\mathbb{C}^{\times}$ be the conjugate roots ($t_2=\overline{t_1}$) of the regular-singular indicial polynomial $t^{2}+(q-1)t+(q-1)=0$ at $z=0$, and let $T=\sqrt{(p^{2}-1)/p^{3}}>0$ be the positive root of the irregular indicial relation $T^{2}p^{3}=p^{2}-1$ at $z=\infty$. Then:

1. **Vanishing on the negative orbit.** $\theta_p(w)=0$ for every $w\in -p^{\mathbb{Z}}$.
2. **Holomorphy and winding increment.** $\theta_p$ is holomorphic on $\mathbb{C}^{*}$ and satisfies $\theta_p(pw)=w\,\theta_p(w)$, with logarithmic derivative
   $$
   p\,\frac{\theta_p'(pw)}{\theta_p(pw)} \;=\; \frac{1}{w} \;+\; \frac{\theta_p'(w)}{\theta_p(w)}
   $$
   and contour increment
   $$
   \oint_{|z|=p\rho}\frac{\theta_p'(z)}{\theta_p(z)}\,dz
     \;=\; 2\pi i \;+\; \oint_{|z|=\rho}\frac{\theta_p'(z)}{\theta_p(z)}\,dz
   $$
   on every circle $|z|=\rho>0$ disjoint from the zeros of $\theta_p$.
3. **Exact zero divisor of $\theta_p$.** For $w\in\mathbb{C}^{*}$,
   $$
   \theta_p(w)=0 \;\iff\; w\in -p^{\mathbb{Z}},
   $$
   and every zero is simple ($\operatorname{ord}_{w}\theta_p=1$).
4. **Analytic canonical solutions and $p$-elliptic connection matrix.** The $0$-side series $G_t(z)=\sum_{k\ge 0}g_k(t)z^{k}$ ($g_0=1$, $g_1=0$) defines an even holomorphic function on $\lVert z\rVert<1$ for $t\in\{t_1,t_2\}$, and the $\infty$-side series $H_{\pm T}(u)=\sum_{k\ge 0}h_k(\pm T)u^{k}$ ($h_0=1$, $H_{-T}(-u)=H_T(u)$) defines an entire function on $\mathbb{C}$. The theta-normalised functions
   $$
   y_{0,j}(z) \;=\; \frac{\theta_p(z)}{\theta_p(z/t_j)}\,G_{t_j}(z) \quad (j=1,2),
   \qquad
   y_{\infty,\pm}(z) \;=\; \frac{H_{\pm T}(z^{-1})}{\theta_p(\pm z/T)}
   $$
   are meromorphic on $0<\lVert z\rVert<1$ and $\mathbb{C}^{*}$, respectively, and solve $Ly=0$ on $0<\lVert z\rVert<p^{-2}$ and $\mathbb{C}^{*}$ off the denominator zero orbits. Their $2\times 2$ fundamental Casoratian matrices $Y_0(z)$ and $Y_\infty(z)$ have non-identically-vanishing determinants, and the connection matrix $P(z)=Y_0(z)^{-1}Y_\infty(z)$ is meromorphic on $0<\lVert z\rVert<p^{-1}$ and $p$-elliptic: $P(pz)=P(z)$ for $0<\lVert z\rVert<p^{-2}$.
5. **Complete pole divisor and theta factorisation of $P$.** Every pole of the first column of $P$ on $0<\lVert z\rVert<p^{-1}$ (and hence by $p$-ellipticity on $\mathbb{C}^{*}$) lies in $(-p^{\mathbb{Z}})\cup(-T\cdot p^{\mathbb{Z}})$, and every pole of the second column lies in $(-p^{\mathbb{Z}})\cup(+T\cdot p^{\mathbb{Z}})$; the common locus $-p^{\mathbb{Z}}$ arises from the shared numerator $\theta_p(z)$ of the $0$-side characters. More precisely, there exist nonzero constants $c_{0,0},c_{1,0}\in\mathbb{C}^{\times}$ such that
   $$
   P(z) \;=\;
   \begin{pmatrix}
   c_{0,0}\,\dfrac{\theta_p(z/t_1)\,\theta_p(t_1 z/T)}{\theta_p(z)\,\theta_p(z/T)} &
   c_{0,0}\,\dfrac{\theta_p(z/t_1)\,\theta_p(-t_1 z/T)}{\theta_p(z)\,\theta_p(-z/T)} \\[1.2ex]
   c_{1,0}\,\dfrac{\theta_p(z/t_2)\,\theta_p(t_2 z/T)}{\theta_p(z)\,\theta_p(z/T)} &
   c_{1,0}\,\dfrac{\theta_p(z/t_2)\,\theta_p(-t_2 z/T)}{\theta_p(z)\,\theta_p(-z/T)}
   \end{pmatrix}.
   $$
   The right-hand side is meromorphic on $\mathbb{C}^{*}$ and invariant under $z \mapsto pz$, so it continues $P$ to $\mathbb{C}^{*}$. Every point of the two orbits is a pole of the corresponding column.
6. **Closed-form connection cross-ratio of elliptic order $2$.** Setting $\alpha=t_2/T$ (so $\lvert\alpha\rvert=q^{3/4}$ and $\overline{\alpha}=t_1/T$), the cross-ratio $\chi(z)=(P_{0,0}P_{1,1})/(P_{0,1}P_{1,0})$ satisfies
   $$
   \chi(z) \;=\; \frac{\theta_p(z/\alpha)\,\theta_p(-z/\overline{\alpha})}{\theta_p(-z/\alpha)\,\theta_p(z/\overline{\alpha})},
   $$
   with unit prefactor. In the fundamental annulus $p<\lVert z\rVert<p^{2}$, the four points $\{-\alpha,\overline{\alpha},\alpha,-\overline{\alpha}\}$ have common modulus $p^{3/2}=q^{3/4}$ and are pairwise distinct, giving $\chi$ exact elliptic order $2$ with simple zeros at $-\alpha,\overline{\alpha}$ and simple poles at $\alpha,-\overline{\alpha}$.

*Proof.* For (1), the involution $n\mapsto 2k-1-n$ on $\mathbb{Z}$ preserves $-n(n+1)/2+kn$ and flips $(-1)^n$, so $\theta_p(-p^k)=-\theta_p(-p^k)=0$. For (2), completed-square Gaussian domination gives locally uniform convergence on compact annuli in $\mathbb{C}^{*}$, yielding holomorphy and termwise differentiation of $\theta_p(pw)=w\,\theta_p(w)$; scaling $z\mapsto pz$ in the circle integral converts $1/w$ into $2\pi i$. For (3), the annulus zero-counting integral equates the winding difference $2\pi i$ across any clean fundamental annulus $\rho<|z|<p\rho$ to the sum of zero multiplicities inside it, forcing a unique simple zero at the lattice point $-p^k$ in each period.

For (4), since $1<q<5$, every root of $u^{2}+(q-1)u+(q-1)=0$ has $\operatorname{Re}u=-(q-1)/2$, $\operatorname{Im}u\neq 0$, and $\lvert u\rvert^{2}=q-1$, so $\lvert tp^k\rvert=\sqrt{q-1}\,p^k>\sqrt{q-1}$ prevents $0$-side denominator vanishing for all $k\ge 1$. Likewise $T^{2}p^{3}=p^{2}-1$ rewrites the $\infty$-side recursion denominator as $(p^{2}-1)(p^{-2k}-1)\neq 0$ for $k\ge 1$. Uniform geometric bounds on compact subsets give holomorphy of $G_t$ on $\lVert z\rVert<1$ and entirety of $H_{\pm T}$ on $\mathbb{C}$ \cite[§3.3]{ramis-sauloy-zhang2013}; splitting off the $k=0,1$ series heads shows that $y_{0,j}$ and $y_{\infty,\pm}$ satisfy $Ly=0$, and the shared companion matrix cancels in $P(pz)=Y_0(pz)^{-1}Y_\infty(pz)=P(z)$ \cite[§0.1--0.2]{sauloy2000}.

For (5), $\det Y_0(z)=(\theta_p(z)^{2}/[\theta_p(z/t_1)\theta_p(z/t_2)])B_0(z)$, where the holomorphic Casoratian bracket $B_0(z)=t_2 G_{t_1}(z)G_{t_2}(pz)-t_1 G_{t_2}(z)G_{t_1}(pz)$ obeys $(p^{4}w^{2}-1)B_0(pw)=-B_0(w)$ with $B_0(0)=t_2-t_1\neq 0$. Iterated contraction $z\mapsto p^{-m}z\to 0$ rules out zeros of $B_0$ on $\lVert z\rVert<p^{-1}$. Explicit inversion of $Y_0(z)$ cancels $\theta_p(z/t_1)\theta_p(z/t_2)$ into the numerators, leaving $P_{0,s}(z)=[\theta_p(z/t_1)/(\theta_p(z)\theta_p(\pm z/T))]\,\Phi_{0,s}(z)$ and $P_{1,s}(z)=-[\theta_p(z/t_2)/(\theta_p(z)\theta_p(\pm z/T))]\,\Phi_{1,s}(z)$ with $\Phi_{r,s}$ holomorphic on $0<\lVert z\rVert<p^{-1}$, excluding poles off $(-p^{\mathbb{Z}})\cup(\mp T\cdot p^{\mathbb{Z}})$. Combining the $0$- and $\infty$-side operator brackets gives $\Phi_{0,+}(pz)=(t_1/T)z\,\Phi_{0,+}(z)$ and $\Phi_{1,+}(pz)=(t_2/T)z\,\Phi_{1,+}(z)$, matching the multiplier of $\theta_p((t_j/T)z)$. Integrating $\Phi_{r,+}(z)/[z\,\theta_p((t_j/T)z)]$ across a clean annulus surrounding a zero of $\theta_p((t_j/T)z)$ yields zero by $p$-invariance while extracting the simple-pole residue, forcing $\Phi_{r,+}$ to vanish along the entire simple zero orbit of $\theta_p((t_j/T)z)$. The removable holomorphic quotient is $p$-invariant on $0<\lVert z\rVert<p^{-1}$, attains its maximum modulus on a compact interior fundamental annulus, and is therefore constant ($c_{0,0}$ and $-c_{1,0}$). Deck symmetry $G_t(-z)=G_t(z)$ and $H_{-T}(-u)=H_T(u)$ gives $\Phi_{r,-}(z)=\Phi_{r,+}(-z)$, equating the column constants within each row, and non-vanishing of the $\infty$-side Casoratian bracket $C_\infty(u)$ along the imaginary axis ($C_\infty(0)=2$ with $p^{4}-u^{2}>0$ on $i\mathbb{R}$) ensures $\det P(iy)\neq 0$, hence $c_{0,0}\neq 0$ and $c_{1,0}\neq 0$. By (2) numerator and denominator of each entry both gain the factor $\pm z^{2}/T$ under $z \mapsto pz$, which gives the invariance. The two orbits are real, while the zeros of $\theta_p(z/t_j)$ and $\theta_p(\pm t_j z/T)$ are not, because $t_j$ is not real and $T$ is. So no numerator vanishes on the orbits, and every point of them is a pole.

For (6), Vieta's product $t_1 t_2=p^{2}-1=T^{2}p^{3}$ gives $t_1/T=p^{3}/\alpha$ and $t_2/T=p^{3}/\overline{\alpha}$. Applying $\theta_p(p^{3}w)=p^{3}w^{3}\theta_p(w)$ to all four factors in $\chi=(P_{0,0}P_{1,1})/(P_{0,1}P_{1,0})$ cancels $c_{0,0}$, $c_{1,0}$, $\theta_p(z)$, $\theta_p(\pm z/T)$, $\theta_p(z/t_j)$, the cubic monomials, and the two minus signs, leaving the stated theta quotient with unit prefactor. Since $\operatorname{Re}\alpha=-(q-1)/(2T)<0$ and $\operatorname{Im}\alpha\neq 0$, the four points $\{-\alpha,\overline{\alpha},\alpha,-\overline{\alpha}\}$ are pairwise distinct of modulus $\lvert t_2\rvert/T=\sqrt{q-1}/(\sqrt{q-1}/p^{3/2})=p^{3/2}\in(p,p^{2})$, and by (3) no other orbit points meet $[p,p^{2}]$. By (3) each theta factor of $\chi$ has only simple zeros, and at each of the four points exactly one factor vanishes, so the zeros and poles are simple. $\square$
