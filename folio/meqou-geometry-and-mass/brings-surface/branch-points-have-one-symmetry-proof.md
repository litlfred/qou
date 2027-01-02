*(a)* The idea is to attach to $D$ two quadratic forms in a way that is compatible with linear maps. A linear map that keeps $D$ up to a factor must keep both, and this leaves almost no freedom.

*Coordinates.* Put $s = z + w$ and $t = z - w$. Then
$$
  16\,D = f(s, t) := 50s^6 + 125s^4t^2 + 80s^2t^4 + t^6 ,
$$
and the exchange of $z$ and $w$ is $t \mapsto -t$. Let $M$ be the linear map in the statement, written in the coordinates $s, t$, so that $f\circ M = kf$. Here $k \ne 0$, because $M$ is invertible and $f \ne 0$.

*Two quadratic forms.* For a form $g(s, t)$ let $g(\partial_t, -\partial_s)$ be the differential operator obtained by putting in the derivatives. Also let
$$
  (f, f)_4 = \sum_{j=0}^4(-1)^j\tbinom4j\,(\partial_s^{4-j}\partial_t^jf)(\partial_s^j\partial_t^{4-j}f) .
$$
This is $(\partial_s\partial_{t'} - \partial_t\partial_{s'})^4$ applied to $f(s, t)f(s', t')$, with $(s', t') = (s, t)$ afterwards. Under a linear change of variables with the matrix $M$, the chain rule multiplies the operator in the bracket by $\det M$, and it changes the pair $(\partial_t, -\partial_s)$ by $M$ and a factor $\det M$. So for forms $f, g$
$$
  (f\circ M, f\circ M)_4 = (\det M)^4\,(f, f)_4\circ M,
$$
and $(g\circ M)(\partial_t, -\partial_s)\,(f\circ M)$ is a power of $\det M$ times $\bigl(g(\partial_t, -\partial_s)f\bigr)\circ M$. For our $f$ these constructions give, up to non-zero constant factors,
$$
  i = (f, f)_4 \sim 1425s^4 - 1050s^2t^2 + 281t^4,
$$
$$
  l = i(\partial_t, -\partial_s)f \sim 387s^2 - 55t^2, \qquad m = l(\partial_t, -\partial_s)i \sim 36525s^2 - 29593t^2 .
$$
Since $f\circ M = kf$, the forms $l\circ M$ and $m\circ M$ are multiples of $l$ and $m$. The forms $l$ and $m$ are linearly independent, since $387\cdot29593 - 55\cdot36525 \ne 0$ and $K$ has characteristic zero. So they span the same space as $s^2$ and $t^2$. Hence $M$ maps the span of $s^2$ and $t^2$ to itself.

*The end.* Let $M$ be $s \mapsto \alpha s + \beta t$, $t \mapsto \gamma s + \epsilon t$. Then $(\alpha s + \beta t)^2$ has no term $st$, so $\alpha\beta = 0$, and in the same way $\gamma\epsilon = 0$. Since $M$ is invertible, there are two cases.

* $\beta = \gamma = 0$. The coefficients of $s^6$ and $s^4t^2$ give $\alpha^6 = k = \alpha^4\epsilon^2$, so $\epsilon = \pm\alpha$. This is $\alpha$ times the identity or $\alpha$ times the exchange of $z$ and $w$.
* $\alpha = \epsilon = 0$. The coefficients give $\gamma^6 = 50k$, $50\beta^6 = k$, $80\beta^2\gamma^4 = 125k$ and $125\beta^4\gamma^2 = 80k$. Let $r = \beta^2/\gamma^2$. The first two give $r^3 = 1/2500$, and the last two give $r = (80/125)^2 = 256/625$. But $(256/625)^3 \ne 1/2500$, so this case is impossible.

*(b)* We have
$$
  D(z, 1) = (4z^3 + 3z^2 + 3z + 4)^2 + 2z^2(z^2 + 1) .
$$
For real $z \ne 0$ the second term is positive, and $D(0, 1) = 16$. $\square$
