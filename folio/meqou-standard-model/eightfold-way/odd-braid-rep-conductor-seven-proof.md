The proof follows the proof of [the primitive theorem](#prop:primitive-braid-rep-conductor-seven) and changes only the two
places where primitivity is used.

Put $X = \rho(\sigma_1\sigma_2\sigma_1)$ and $Y = \rho(\sigma_1\sigma_2)^{-1}$, so $\rho(\sigma_1) = YX$. In the normal form
of that proof, with coordinates in which $Y(x, y, z) = (cz, x, y)$ and $X = r \cdot R_{s,u}$ for the reflection
$R_{s,u}(x, y, z) = (-x + sy + uz, y, z)$, the finite-image step leaves three cases: $su = c$, $u^3 = cs^3$, or
$su = 2c$ with $s^3c + u^3 = -5c^2$. The last case gives $\rho(\sigma_1)^7$ scalar and $\rho(\sigma_1)$ not scalar, hence
the conclusion, exactly as before. It remains to exclude the first two cases without primitivity.

*Case $u^3 = cs^3$.* If $s \ne 0$ the representation is projectively self-dual, as in the primitive proof. If $s = 0$ then
$u = 0$; choose $t$ with $t^3 = c^2$ (so $t \ne 0$). The diagonal form
$\beta(v, w) = v_1w_1 + t\,v_2w_2 + t^2v_3w_3$ is nondegenerate, $X$ multiplies it by $r^2$ (it acts by $\pm r$ on each
coordinate), and $Y$ multiplies it by $t$, because $\beta(Yv, Yw) = c^2v_3w_3 + t\,v_1w_1 + t^2v_2w_2$ and $c^2 = t \cdot t^2$.
So $\rho(\sigma_1) = YX$ and $\rho(\sigma_2) = XY$ both multiply $\beta$ by $tr^2$: the representation is projectively
self-dual, which is excluded.

*Case $su = c$, $u^3 \ne cs^3$.* Then $s, u \ne 0$ and $u \ne s^2$. For $w_0 = (su, u, s)$ one computes
$YX w_0 = r\,Yw_0$ and $YX(Yw_0) = r s^{-1}c\,w_0$, so $(YX)^2w_0 = \kappa w_0$ with $\kappa = r^2s^{-1}c$, and
$(YX)^{2j+1}w_0 = \kappa^j r\,Yw_0$. If $(YX)^{2j+1}$ were a scalar $x$, then $L\,Yw_0 = x\,w_0$ with $L = \kappa^jr \ne 0$.
In coordinates $Yw_0 = (cs, su, u)$, so the second and third entries give $Lsu = xu$ and $Lu = xs$, hence $x = Ls$ and
$L(u - s^2) = 0$, so $u = s^2$, a contradiction. So no odd power of $\rho(\sigma_1)$ is a scalar, which the hypothesis
excludes.

Over $\mathbb{C}$ cube roots exist, and Schur's lemma turns irreducibility into absolute irreducibility.
