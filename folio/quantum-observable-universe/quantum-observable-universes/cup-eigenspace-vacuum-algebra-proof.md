*Item 1.* $e(e(x)) = \varepsilon(x)\,\varepsilon(\eta)\,\eta = \delta\, e(x)$. Then $\sigma(\eta) = a\eta + b\,\varepsilon(\eta)\,\eta = (a + b\delta)\eta$, and on $\ker\varepsilon$ the term $b\,e(x)$ vanishes.

*Item 2.* The equation $\sigma(x) = (a + b\delta)x$ reads $b\,\varepsilon(x)\,\eta = b\,\delta\,x$. Since $b$ acts regularly, $\varepsilon(x)\,\eta = \delta x$, so $x = \delta^{-1}\varepsilon(x)\,\eta \in R\eta$; conversely $x = r\eta$ satisfies it by item 1. The equation $\sigma(x) = a x$ reads $b\,\varepsilon(x)\,\eta = 0$, so $\varepsilon(x)\,\eta = 0$, and applying $\varepsilon$ gives $\varepsilon(x)\,\delta = 0$, so $\varepsilon(x) = 0$. Every $x$ splits as $\delta^{-1}\varepsilon(x)\,\eta + (x - \delta^{-1}\varepsilon(x)\,\eta)$, the second term in $\ker\varepsilon$, and $r\eta \in \ker\varepsilon$ forces $r\delta = 0$, so $r = 0$; the same computation shows $r \mapsto r\eta$ is injective. On a free module of rank $n^2$ the two pieces then have ranks $1$ and $n^2 - 1$ (this rank count is the one step not formalised), and $n^2 - 1 = 3$ exactly when $n = 2$.

*Item 3.* $(\sigma - a)(x) = b\,\varepsilon(x)\,\eta$ lies in $R\eta$, and $(\sigma - a)(b^{-1}\delta^{-1}\eta) = \eta$.

*Item 4.* $\binom{n}{2} = 1$ has the single solution $n = 2$ among natural numbers, and $\binom{n}{2} \ge \binom{3}{2} = 3$ for $n \ge 3$.

*Item 5.* A quotient of a Noetherian ring is Noetherian, and the augmentation is surjective because it is split by the inclusion of scalars. $\square$
