**Scope.** Two things are proved: the change of variables that carries the half-integer toroidal Legendre equation onto the $w$-equation, and the algebraic identities behind the identification $w = z\,z_-$, $x = \cosh 2\eta$. The statement leaves two things open, and they stay open here: whether this $w$ is the variable of the Markov-parameter recursion, and any closure of $\Delta_\lambda$. The numerical comparisons in the statement are not part of the proposition and are not used.

The idea is that $x = \frac{1}{2w} - 1$ is a Möbius map, so the chain rule turns $d/dx$ into a multiple of $d/dw$ with polynomial coefficients. After clearing the denominator $4w^2$, which comes from $1 - x^2$, the Legendre operator becomes a polynomial differential operator in $w$. On the loop-value side, the product $z\,z_-$ is unchanged by the bar involution, and a function of $q$ with that symmetry is a function of $q^2 + q^{-2}$. That is why the toroidal coordinate comes out as $\cosh 2\eta$.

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
Multiplying by $4$ gives $4w^2(4w-1) f_{ww} + 16w^2 f_w + (4n^2 - 1) f$. So $f$ solves the toroidal equation of degree $n - \frac12$ in $x$ exactly when it solves the stated equation in $w$. The computation uses only the derivation rules and the inversion of $2w$, so it holds over any field of characteristic zero, for every $n$. It does not depend on what $w$ is later identified with.

**Step 3: the loop values.** Take $z = \frac{q^3}{q^2+1}$. Then
$$
z - (q - q^{-1}) = \frac{q^4 - (q^2 - 1)(q^2 + 1)}{q(q^2+1)} = \frac{1}{q(q^2+1)} = z_- ,
$$
and substituting $q^{-1}$ into $z$ gives $\frac{q^{-3}}{q^{-2} + 1} = \frac{1}{q(q^2 + 1)}$. So the [bar involution](#meqou-foundations:def:bar-involution) $q \mapsto q^{-1}$ exchanges $z$ and $z_-$. Since $z \ne z_-$ as rational functions, $z$ is not bar-invariant, and so is not a function of $q + q^{-1} = 2\cosh\eta$. The product of the two loop values is bar-invariant, and it simplifies to
$$
z\,z_- = \frac{q^2}{(q^2 + 1)^2} = \frac{1}{(q + q^{-1})^2} = \frac{1}{[2]_q^{\,2}} .
$$

**Step 4: the toroidal coordinate.** With $w = z\,z_-$,
$$
x = \frac{1}{2w} - 1 = \frac{q^2 + 2 + q^{-2}}{2} - 1 = \frac{q^2 + q^{-2}}{2},
$$
which is $\cosh 2\eta$ when $q = e^{\eta}$. Equivalently, $w = \frac{1}{q^2 + 2 + q^{-2}} = \frac{1}{2(\cosh 2\eta + 1)}$. For real $\eta$, $x \ge 1$, with equality only at $q = 1$, so $x$ is a genuine toroidal coordinate. Combining with Step 2, the half-integer toroidal harmonics in $\cosh 2\eta$ are exactly the solutions of the $w$-equation at $w = z\,z_-$. ∎
