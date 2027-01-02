*(a)* Apply $h \circ X = 0$ to $fg$ and use the twisted Leibniz rule.

*(b)* $T$ is a torus automorphism, so $X_-(Tb) = q^{-2}\,T(X_-b)$ (the weight of $X_-$ under $T$ is $q^{2}$). Then (a) for $X_+$ with $f = a$ and $g = X_-b$ gives $h(a \cdot X_+X_-b) = -h(X_+a \cdot T(X_-b)) = -q^2\,h(X_+a \cdot X_-(Tb))$.

*(c)* By the modular property $h(xy) = h(y\,\sigma x)$, $h(Lu \cdot u) = h(u \cdot \sigma(Lu)) = h(u \cdot L\sigma u)$, since $L$ commutes with torus automorphisms: the scalars of $X_+$ and $X_-$ cancel. Apply (b) with $a = u$ and $b = u$, $b = \sigma u$.

*(d)* With $Tu = \sigma u = u$ both terms of (c) equal $h(X_+u \cdot X_-u)$. One has $X_+(x^*) = -T\bigl((X_-x)^*\bigr)$ for every $x$, since both sides obey the same twisted Leibniz rule and agree on generators. For $u^* = u = Tu$ this gives $X_+u = -q^{-2}(X_-u)^*$, so $h(X_+u \cdot X_-u) = -h(y^*y)$ with $y = q^{-1}X_-u$; this is $\le 0$ by [positivity](#meqou-foundations:prop:oq-su2-haar-positive). The element $\beta\gamma$ is self-adjoint and fixed by $T$ and $\sigma$, so the hypotheses hold for $u = P(\beta\gamma)$, and (b) gives $h(u \cdot Lu) = -q^2\,h(X_+u \cdot X_-u) \ge 0$. $\square$
