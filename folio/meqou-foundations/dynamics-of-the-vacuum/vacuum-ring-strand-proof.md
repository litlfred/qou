Write $x = x_0 + x_1 q$ and $y = y_0 + y_1 q$. Everything rests on $q + q^{-1} = \delta$ and $q q^{-1} = 1$.

**Items 1 and 2.** The product $x \bar y$ is linear in $x$ and, since the bar involution is $k$-linear, in $y$. Expanding with $\bar q = \delta - q$ gives
$$
  E(x, y) = x_0 y_0 - x_0 y_1 + (1 + \delta)\,x_1 y_0 + x_1 y_1 ,
$$
which is the list of entries, with determinant $1 + (1 + \delta) = \delta + 2$. The form sees $x$ and $y$ only through $x \bar y$, and $(ux)\,\overline{(uy)} = u \bar u\, x \bar y$; so multiplication by an element of norm one preserves it, and $q \bar q = 1$. For the exchange, the bar involution negates the coefficient of $q$. Hence $E(y, x)$, the coefficient of $q$ in $(1 + q)\,y \bar x$, is minus the coefficient of $q$ in the conjugate $(1 + q^{-1})\,x \bar y = (1 + q)\,q^{-1} x \bar y$, which is $-E(q^{-1}x, y)$.

**Item 3.** For $z \in k_q$ the coefficient of $q$ is recovered from $z$ and its conjugate: $z - \bar z$ is that coefficient times $q - q^{-1}$. Take $z = (1 + q)\,x \bar y$. Then $\bar z = (1 + q^{-1})\,\bar x y = (1 + q)\,q^{-1}\,\bar x y$, and $z - \bar z$ is the right-hand side. So after the root is adjoined, $x$ and $\bar x$ are the two coordinates of the strand in which $E$ is a multiple of the standard form.

**Item 4.** Let $v$ be the inverse of $\delta + 2$. Since the determinant of $E$ is a unit, $E$ has a dual element, namely
$$
  v\,\bigl(1 \otimes (1 + q) + q \otimes (q - 1 - \delta)\bigr),
$$
and both snake identities are checked on coordinates. Its loop is $v\,\bigl(E(1, 1 + q) + E(q, q - 1 - \delta)\bigr) = v\,\bigl(0 + 1 - (1 + \delta)^2\bigr) = -v\,\delta(\delta + 2) = -\delta$. For any form with a dual element, over any commutative ring, the universal bialgebra preserving the two has an antipode: the two invariance relations say that the generic coaction has a two-sided inverse, obtained by moving a strand around with the form and its dual element. No root of $x^2 - \delta x + 1$ in $k$ is used.

**The discriminant identities.** For entries $a, b, c, d$ with $D = ad - bc$, adding or subtracting $2D$ in $2ad - b^2 - c^2 = -\delta D$ gives two equivalent forms of the same condition:
$$
  (\delta + 2)\,D = (b - c)^2, \qquad (\delta - 2)\,D = (b + c)^2 - 4ad .
$$
The first controls items 5 and 6, the second item 7.

**Item 5.** In $k_q$ the vector $q$ is determined by $1$ through item 2, because $E$ and its transpose differ by the operator $-q^{-1}$. The same recipe applied to $F$ and $e_1$ produces
$$
  f = \bigl(-1 + b(b - c)D^{-1},\; -(b - c)\,a\,D^{-1}\bigr).
$$
Using the first identity one finds $F(e_1, f) = -a$, $F(f, e_1) = (1 + \delta)\,a$ and $F(f, f) = a$, which are $a$ times the entries of $E$. The pair $e_1, f$ is a basis exactly when the second coordinate of $f$ is a unit. By the first identity $(b - c)^2 = (\delta + 2) D$ is a unit, hence so is $b - c$, and $a$ is a unit by hypothesis.

**Item 6.** If a form exists, take $v = D$; then $(\delta + 2)v = (b - c)^2$. Conversely, if $(\delta + 2)v = s^2$ with $v$ a unit, the form with entries $1, s, 0, v$ has $D = v$ and $b - c = s$, so its loop value is $-\delta$.

**Item 7.** Suppose $\delta - 2$ divides $a$, $d$ and $b + c$. Then $(\delta - 2)^2$ divides $(b + c)^2 - 4ad = (\delta - 2) D$. As $D$ is a unit, $\delta - 2 = (\delta - 2)^2 r$ for some $r \in k$. Since $\delta - 2$ is not a zero divisor it may be cancelled, leaving $(\delta - 2)\,r = 1$, and $\delta - 2$ would be a unit. The point is a mismatch of orders: an antisymmetric limit forces the discriminant to vanish to second order, while $\delta - 2$ vanishes only to first order until $q$ is adjoined.

**Item 8.** Since $\varphi(q - e) = q^{-1} - e$,
$$
  (q - e)(q^{-1} - e) = 1 - (q + q^{-1})\,e + e^2 = 1,
$$
and the product in the other order is the same because $e$ commutes with $q$, hence with $q^{-1}$.
