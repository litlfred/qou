**Scope.** The Lobachevsky function is $\pi$-periodic and not constant, so no sum of its values is concave on all of $\mathbb{R}$. The concavity claim is therefore read on the set of $t$ where the three angles stay positive,
$$
  D = \{\, t \in \mathbb{R} : \alpha + tu > 0,\ \beta + tv > 0,\ \gamma + tw > 0 \,\},
$$
that is, on the part of the line that lies in the open angle simplex. This is what is proved, and it is the reading that Rivin's maximisation uses.

The idea is that $\Lambda$ on its own is not concave: $\Lambda'' = -\cot$ is positive on $(\pi/2, \pi)$. What makes the sum concave is the constraint. Along a direction with $u + v + w = 0$, the second derivative is minus a quadratic form in the cotangents of the angles. After clearing one positive factor, that form is a sum of two squares. The obtuse angle, if there is one, is absorbed by the identity and needs no separate case.

**Step 1: the line stays in the simplex.** For every $t$, $(\alpha + tu) + (\beta + tv) + (\gamma + tw) = \pi + t(u + v + w) = \pi$. So on $D$ the three angles are positive and sum to $\pi$, and in particular each is less than $\pi$. The set $D$ is an intersection of three open half-lines, hence an open interval, and so convex.

**Step 2: the derivatives of $\Lambda$.** Write $\Lambda(\theta) = \tfrac12\mathrm{Cl}_2(2\theta)$, where $\mathrm{Cl}_2$ is the Clausen function. The Clausen series has derivative $\mathrm{Cl}_2'(\phi) = -\log(2\sin(\phi/2))$ on $(0, 2\pi)$. The chain rule then gives
$$
  \Lambda'(\theta) = -\log(2\sin\theta), \qquad \Lambda''(\theta) = -\cot\theta \qquad (0 < \theta < \pi),
$$
the standard formulas of \cite{milnor1982}. The inner factor $2$ cancels the $\tfrac12$, and differentiating $\log\sin$ gives $\cot$. Write $f(t) = \Lambda(\alpha + tu) + \Lambda(\beta + tv) + \Lambda(\gamma + tw)$. By Step 1 all three arguments lie in $(0,\pi)$ for $t \in D$, so
$$
  f''(t) = -\bigl(u^2\cot\alpha_t + v^2\cot\beta_t + w^2\cot\gamma_t\bigr),
$$
where $\alpha_t, \beta_t, \gamma_t$ are the three angles at parameter $t$.

**Step 3: the quadratic form is positive.** Fix a point of the simplex with angles $\alpha, \beta, \gamma$ and set $a = \cot\alpha$, $b = \cot\beta$, $c = \cot\gamma$. Since $\gamma = \pi - \alpha - \beta$, the addition formula gives $c = -\cot(\alpha+\beta) = (1 - ab)/(a + b)$. Here
$$
  a + b = \frac{\sin(\alpha+\beta)}{\sin\alpha\,\sin\beta} = \frac{\sin\gamma}{\sin\alpha\,\sin\beta} > 0,
$$
because all three sines are positive. Substituting $w = -(u+v)$ and multiplying the form by $a + b$,
$$
  (a+b)(au^2 + bv^2) + (1 - ab)(u+v)^2 = (au - bv)^2 + (u+v)^2 .
$$
To check this, expand both sides. The $ab\,u^2$ and $ab\,v^2$ terms cancel against those from $-ab(u+v)^2$, which leaves $a^2u^2 - 2ab\,uv + b^2v^2 + (u+v)^2$. The right-hand side is a sum of squares, so it is nonnegative. It vanishes only if $u + v = 0$ and $au = bv$, that is, only if $v = -u$ and $(a+b)u = 0$. Since $a + b \neq 0$, this forces $u = v = w = 0$. For a nonzero direction the right-hand side is therefore strictly positive, and dividing by $a + b > 0$ gives $u^2\cot\alpha + v^2\cot\beta + w^2\cot\gamma > 0$.

**Step 4: assembly.** By Step 1, every $t \in D$ gives a point of the simplex, so Step 3 applies there and Step 2 gives $f''(t) < 0$ on all of $D$. A function that is twice differentiable on an open interval with negative second derivative is strictly concave on it, because $f'$ is strictly decreasing there. So $f$ is strictly concave on $D$. Every segment in the open simplex lies on such a line, so this also gives strict concavity of $\Lambda(\alpha) + \Lambda(\beta) + \Lambda(\gamma)$ on the open simplex itself. ∎
