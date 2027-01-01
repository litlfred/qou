The idea is that $x = \frac{1}{2w} - 1$ is a Möbius map, so the chain rule turns $d/dx$ into a multiple of $d/dw$ with polynomial coefficients. After clearing the denominator $4w^2$, which comes from $1 - x^2$, the Legendre operator becomes a polynomial differential operator in $w$.

**Step 1: the derivatives.** Let $w \ne 0$ and $x = \frac{1}{2w} - 1$, so $\frac{dx}{dw} = -\frac{1}{2w^2}$. For a function $f$, write $f_w$ and $f_{ww}$ for its $w$-derivatives. By the chain rule $\frac{d}{dx} = -2w^2\,\frac{d}{dw}$, so
$$
\frac{df}{dx} = -2w^2 f_w, \qquad
\frac{d^2f}{dx^2} = -2w^2\frac{d}{dw}\bigl(-2w^2 f_w\bigr) = 4w^4 f_{ww} + 8w^3 f_w .
$$

**Step 2: the coefficients.** Write $x = \frac{1 - 2w}{2w}$. Then
$$
1 - x^2 = \frac{4w^2 - (1 - 2w)^2}{4w^2} = \frac{4w - 1}{4w^2}.
$$
Substituting into the Legendre operator gives
$$
(1 - x^2)\frac{d^2f}{dx^2} = (4w - 1)\bigl(w^2 f_{ww} + 2w f_w\bigr), \qquad
-2x\frac{df}{dx} = 2w(1 - 2w)\, f_w .
$$
The key cancellation is in the first-order terms: $2w(4w - 1) + 2w(1 - 2w) = 4w^2$. The terms linear in $w$ cancel, so the whole first-order coefficient is $4w^2$. Hence
$$
(1 - x^2) f'' - 2x f' + \bigl(n^2 - \tfrac14\bigr) f
= w^2(4w - 1) f_{ww} + 4w^2 f_w + \bigl(n^2 - \tfrac14\bigr) f .
$$
Multiplying by $4$ gives $4w^2(4w-1) f_{ww} + 16w^2 f_w + (4n^2 - 1) f$. So $f$ solves the toroidal equation of degree $n - \frac12$ in $x$ exactly when it solves the stated equation in $w$. The computation uses only the derivation rules and the inversion of $2w$, so it holds over any field of characteristic zero, for every $n$. It does not depend on what $w$ is later identified with. ∎
