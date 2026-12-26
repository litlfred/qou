The idea is to differentiate $V$ along the ray $t \mapsto t x$ for $t \in [0, 1]$. The derivative has an exact form, a Schläfli-type identity. In it, two analytic functions appear that would give exactly $V(tx) = V(0) - t^2 \lvert x \rvert^2$ if one were linear and the other constant. Each is that up to an error of third order in $\lvert x \rvert$. The mean value inequality turns these errors into the fourth-order bound.

Throughout, $\lvert y \rvert \le 1/4$. Put
$$
  \ell(y) = \operatorname{Log} \frac{1 + i e^{y}}{1 - i e^{y}}, \qquad s(y) = \frac{2 e^{y}}{1 + e^{2y}} ,
$$
so that $\ell'(y) = i\, s(y)$ and $\ell(0) = \operatorname{Log} i = i\pi/2$.

**Step 1: the derivative along the ray.** For $0 < \operatorname{Im} z$, Kummer's form $D(z) = \operatorname{Im}\mathrm{Li}_2(z) + \log\lvert z \rvert \arg(1 - z)$ (Theorem \ref{thm:kummer-bloch-wigner-identity}) and $\mathrm{Li}_2'(z) = -\operatorname{Log}(1 - z)/z$ give the classical differential
$$
  dD(z) = \log\lvert z \rvert \, d\arg(1 - z) - \log\lvert 1 - z \rvert \, d\arg z .
$$
Apply it to $z = w = i e^{y}$ and to $z = 1 + w$, with $y = tx$. For $w$: $\log\lvert w \rvert = \operatorname{Re} y$ and $\arg w = \pi/2 + \operatorname{Im} y$, which is valid since $\lvert \operatorname{Im} y \rvert < \pi/2$. For $1 + w$: $1 - (1 + w) = -w$, with $\log\lvert -w \rvert = \operatorname{Re} y$ and $\arg(-w) = \operatorname{Im} y - \pi/2$. Adding the two differentials,
$$
  \tfrac12\, dV = \bigl(\log\lvert 1 + w \rvert - \log\lvert 1 - w \rvert\bigr)\, d\operatorname{Im} y \;-\; \operatorname{Re} y \; d\bigl(\arg(1 + w) - \arg(1 - w)\bigr).
$$
The first bracket is $\operatorname{Re} \ell(y)$. The second is $\operatorname{Im} \ell(y)$, whose derivative along the ray is $\operatorname{Im}(i\, s(y)\, x) = \operatorname{Re}(x\, s(y))$. With $dy = x\, dt$ this gives
$$
  \frac{d}{dt} V(tx) \;=\; 2\Bigl(\operatorname{Im} x \cdot \operatorname{Re} \ell(tx) \;-\; t \operatorname{Re} x \cdot \operatorname{Re}\bigl(x\, s(tx)\bigr)\Bigr).
$$
If $\ell(y)$ were exactly $i\pi/2 + i y$ and $s(y)$ exactly $1$, the right side would be $2(-t (\operatorname{Im} x)^2 - t (\operatorname{Re} x)^2) = -2t\lvert x \rvert^2$. Integrating would give $V(x) = V(0) - \lvert x \rvert^2$ exactly.

**Step 2: the two error estimates.** First, $s(y) - 1 = -(e^{y} - 1)^2/(1 + e^{2y})$. To check it, multiply out $2e^y - 1 - e^{2y}$. On the disc, $\lvert e^{y} - 1 \rvert \le 2\lvert y \rvert$ and $\lvert 1 + e^{2y} \rvert \ge 1$, so $\lvert s(y) - 1 \rvert \le 4\lvert y \rvert^2$. Second, $\psi(t) = \ell(ty) - i\pi/2 - i t y$ vanishes at $t = 0$ and has derivative $i y\,(s(ty) - 1)$, of size at most $4 t^2 \lvert y \rvert^3 \le 4\lvert y \rvert^3$. The mean value inequality on $[0, 1]$ therefore gives $\lvert \ell(y) - i\pi/2 - i y \rvert \le 4 \lvert y \rvert^3$.

**Step 3: the bound.** Let $E(t) = V(tx) + t^2 \lvert x \rvert^2$, so $E(0) = V(0)$ and $E(1) = V(x) + \lvert x \rvert^2$. Using $\lvert x \rvert^2 = (\operatorname{Re} x)^2 + (\operatorname{Im} x)^2$, Step 1 rearranges to
$$
  E'(t) = 2\Bigl(\operatorname{Im} x \cdot \bigl(\operatorname{Re}\ell(tx) + t \operatorname{Im} x\bigr) - t \operatorname{Re} x \cdot \bigl(\operatorname{Re}(x\, s(tx)) - \operatorname{Re} x\bigr)\Bigr).
$$
The first inner bracket is the real part of $\ell(tx) - i\pi/2 - i\,tx$, so by Step 2 it is at most $4\lvert tx \rvert^3 \le 4\lvert x \rvert^3$ in absolute value. The second is the real part of $x\,(s(tx) - 1)$, so it is at most $\lvert x \rvert \cdot 4\lvert x \rvert^2$. With $\lvert \operatorname{Im} x \rvert, \lvert \operatorname{Re} x \rvert \le \lvert x \rvert$ and $0 \le t \le 1$,
$$
  \lvert E'(t) \rvert \le 2\bigl(\lvert x \rvert \cdot 4\lvert x \rvert^3 + \lvert x \rvert \cdot 4 \lvert x \rvert^3\bigr) = 16 \lvert x \rvert^4 .
$$
By the mean value inequality, $\lvert E(1) - E(0) \rvert \le 16 \lvert x \rvert^4$, that is, $\lvert V(x) - V(0) + \lvert x \rvert^2 \rvert \le 16 \lvert x \rvert^4$. ∎
