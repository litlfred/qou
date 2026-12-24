A strand that crosses the volume form can slide past it. This turns the crossing by a quarter turn and gives its inverse. Turning again multiplies the coefficients of the crossing by ratios that are different from $1$ when the loop value is generic, so most coefficients vanish, and what is left is the identity and the cup-cap.

**Setup: rank two and the quarter turn.** By the Noetherian condition 3(b) the free fibre $V$ has rank at most two. The volume form excludes rank zero. Chirality excludes rank one, because there $B$ is multiplication by a scalar, and sliding a strand past the volume form gives $B = B^{-1}$. So $V$ has rank two. Put $E = w \circ d$, so $E^2 = \delta E$ and $dB = -s^{-1} d$. For an operator $X$ on $V \otimes V$ let $T(X)$ be the operator with
$$
  (\mathrm{id} \otimes d)(X \otimes \mathrm{id}) = (d \otimes \mathrm{id})(\mathrm{id} \otimes T(X)) . \tag{1}
$$
It exists and is unique because $d$ is non-degenerate, and it is linear in $X$. The [snake identities](#def:snake-identity) give $T(\mathrm{id}) = E$ and $T(E) = \mathrm{id}$. Naturality of the braiding on $d$ and the hexagon axiom say that a strand slides past the volume form, that is
$$
  T(B) = B^{-1}, \qquad T(B^{-1}) = B . \tag{2}
$$

**Step 1: the form of the crossing over an algebraically closed field.** Suppose $\delta^2 \neq 4$, and extend the scalars to an algebraic closure $K$ of the fraction field of $R$. Isotropic vectors give a basis in which $d$ is simple. The quadratic form $v \mapsto d(v \otimes v)$ has discriminant $-(\delta + 2)\det d$, which is not zero. So it has two independent isotropic vectors $e_0, e_1$. Put $x = d(e_0 \otimes e_1)$ and $y = d(e_1 \otimes e_0)$. Then
$$
  w = y^{-1} e_0 \otimes e_1 + x^{-1} e_1 \otimes e_0, \qquad \delta = \frac{x}{y} + \frac{y}{x}, \qquad \delta^2 - 4 = \Bigl(\frac{x}{y} - \frac{y}{x}\Bigr)^2,
$$
so $x^2 \neq y^2$.

Write $B^{kl}_{ij}$ for the coefficient of $e_k \otimes e_l$ in $B(e_i \otimes e_j)$, put $\bar 0 = 1$, $\bar 1 = 0$, and $d_0 = x$, $d_1 = y$. In this basis the quarter turn (1) only moves coefficients and rescales them, and applying (2) twice gives the half turn
$$
  B^{kl}_{ij} = \frac{d_k d_l}{d_i d_j}\, B^{\bar j\, \bar i}_{\bar l\, \bar k} . \tag{3}
$$
This determines the coefficients.

- *The number of vectors $e_1$ changes by two.* Then (3) returns the same coefficient, multiplied by $x^2/y^2$ or $y^2/x^2$. So it is $0$.
- *The number changes by one.* Apply (3) twice. The coefficient returns, again multiplied by $x^2/y^2$ or $y^2/x^2$. So it is $0$.
- *The number does not change.* Then (3) says that $B^{00}_{00} = B^{11}_{11}$, denoted $a$, and that $B^{10}_{01} = B^{01}_{10}$, denoted $b$. Two coefficients remain, $u = B^{01}_{01}$ and $u' = B^{10}_{10}$.

The remaining two are fixed by $B B^{-1} = \mathrm{id}$, where (2) gives the coefficients of $B^{-1} = T(B)$ in terms of those of $B$. On $e_0 \otimes e_0$ it gives $ab = 1$. On the span of $e_0 \otimes e_1$ and $e_1 \otimes e_0$ it gives
$$
  u u' = 0, \qquad u'\Bigl(a + \frac{x}{y}\, b\Bigr) = 0, \qquad u\Bigl(a + \frac{y}{x}\, b\Bigr) = 0 ,
$$
and $dB = -s^{-1}d$ gives $u + \frac{y}{x} b = u' + \frac{x}{y} b$. Since $x^2 \neq y^2$ and $b \neq 0$, the last equation says $u \neq u'$, so exactly one of them is zero. If $u = 0$, then $a = -\frac{x}{y} b$ and $u' = \bigl(\frac{y}{x} - \frac{x}{y}\bigr) b$. If $u' = 0$, then $a = -\frac{y}{x} b$ and $u = \bigl(\frac{x}{y} - \frac{y}{x}\bigr) b$. In both cases
$$
  u = a + \frac{x}{y}\, b, \qquad u' = a + \frac{y}{x}\, b ,
$$
and these are the coefficients of $a \cdot \mathrm{id} + bE$. So $B = a \cdot \mathrm{id} + bE$ over $K$.

**Step 2: the coefficients lie in $R$.** Return to a basis of $V$ over $R$, with $d_{ij} = d(e_i \otimes e_j)$ and $w = \sum w_{kl}\, e_k \otimes e_l$. All these numbers and all coefficients of $B$ lie in $R$. An off-diagonal coefficient of $B$ is $b\, d_{ij} w_{kl}$ with $(i,j) \neq (k,l)$, so
$$
  b\, d_{11} w_{00} \in R, \qquad b\, d_{10} w_{01} \in R .
$$
By the snake identities the matrices $(d_{ij})$ and $(w_{ij})$ are inverse to each other. Hence $P = d_{00} w_{00} = d_{11} w_{11}$ and $S = d_{10} w_{01}$ satisfy $P + S = 1$, and
$$
  b = b\,(P + S)^2 = (b\, d_{11} w_{00})(d_{00} w_{11}) + (b\, d_{10} w_{01})(2P + S) \in R .
$$
This uses $P^2 = d_{00} w_{00}\, d_{11} w_{11}$. Then $a = B^{00}_{00} - b\, d_{00} w_{00}$ lies in $R$ too. This proves item 2.

**Step 3: a generic loop value gives the quadratic.** Let $B = a \cdot \mathrm{id} + bE$ with $ab = 1$. Then $dB = (a + b\delta)\, d$, so $a + b\delta = -s^{-1}$, and
$$
  (B - a)(B + s^{-1}) = bE\,(bE - b\delta) = 0 .
$$
So $p = a$ is a root. To see that $a^4 \neq 1$, apply $T$. By (2), $B^{-1} = T(B) = aE + b \cdot \mathrm{id}$, and $B B^{-1} = \mathrm{id}$ reads
$$
  ab \cdot \mathrm{id} + (a^2 + b^2 + ab\,\delta)\, E = \mathrm{id} .
$$
Since $ab = 1$ and $E \neq 0$, this gives $\delta = -(a^2 + b^2)$, and so $\delta^2 - 4 = (a^2 - b^2)^2$. This is not zero, so $a^2 \neq b^2 = a^{-2}$ and $a^4 \neq 1$.

**Step 4: the quadratic gives a generic loop value.** Suppose $(B - p)(B + s^{-1}) = 0$ with $p^4 \neq 1$. Put $\alpha = p - s^{-1}$ and $\gamma = p s^{-1}$, so $B^2 = \alpha B + \gamma$. Work over the fraction field. If $p = 0$, then $B = -s^{-1} \cdot \mathrm{id}$ because $B$ is invertible, and $T(B) = B^{-1}$ would make $E$ a multiple of the identity, which is impossible since $E$ has rank one. So $\gamma \neq 0$, and $B = \alpha + \gamma B^{-1}$. Apply $T$ to get $B^{-1} = \alpha E + \gamma B$, and substitute:
$$
  (1 - \gamma^2)\, B = \alpha\,(\mathrm{id} + \gamma E) . \tag{4}
$$
If $\gamma^2 = 1$, then (4) forces $\alpha = 0$, because $\mathrm{id} + \gamma E \neq 0$. Then $s^{-1} = p$, so $\gamma = p^2$ and $p^4 = 1$, against the assumption. So $\gamma^2 \neq 1$, and (4) gives $B = a \cdot \mathrm{id} + bE$ with $b = \gamma a$. As in Step 3, $BB^{-1} = \mathrm{id}$ with $B^{-1} = T(B)$ gives $ab \cdot \mathrm{id} + (a^2 + b^2 + ab\,\delta) E = \mathrm{id}$. The operators $\mathrm{id}$ and $E$ are linearly independent, so $ab = 1$ and $\delta = -(a^2 + b^2)$. Now $b^2 = \gamma\, ab = \gamma$ and $a^2 = \gamma^{-1}$, so
$$
  \delta^2 - 4 = (a^2 - b^2)^2 = (\gamma^{-1} - \gamma)^2 \neq 0 .
$$
This proves item 1. $\square$
