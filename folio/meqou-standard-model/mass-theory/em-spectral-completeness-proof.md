The algebra $E$ has rank two and contains an element $c$ with two eigenvalues whose
difference is a unit. This splits $E$ into two copies of $R$, and every claim is read off
in the two coordinates.

Write $\lambda_+ = q$ and $\lambda_- = -q^{-1}$. The difference
$\lambda_+ - \lambda_- = [2]_q$ is a unit of $R$ by assumption. So the idempotents
of the statement are defined, $e_+ = d\,(c - \lambda_-)$ and $e_- = d\,(\lambda_+ - c)$
with $d = [2]_q^{-1}$; both are polynomials in $c$. Since $c = u\,c_{A,A}$ with $u$ a
unit, $\{\mathrm{id}, c\}$ is a basis of $E$ because $\{\mathrm{id}, c_{A,A}\}$ is one.

*Item 1.* The sum $e_+ + e_-$ is $d\,(\lambda_+ - \lambda_-)\,\mathrm{id} = \mathrm{id}$.
The product $e_+ e_-$ is $-d^2 (c - \lambda_+)(c - \lambda_-)$, which is zero by
the Hecke relation (the two factors commute, being polynomials in $c$). Then
$e_+^2 = e_+(\mathrm{id} - e_-) = e_+$, and likewise for $e_-$. Every element of $E$
is $a\,\mathrm{id} + b\,c$ by the basis hypothesis, and $\mathrm{id} = e_+ + e_-$,
$c = \lambda_+ e_+ + \lambda_- e_-$ (item 3), so every $x \in E$ has coordinates
$x = \alpha e_+ + \beta e_-$. These coordinates are unique: a relation
$\alpha e_+ + \beta e_- = 0$ rewritten in the basis $\{\mathrm{id}, c\}$ has
coefficient $d(\alpha - \beta)$ on $c$, so $\alpha = \beta$, and then coefficient
$\alpha\, d\,(\lambda_+ - \lambda_-) = \alpha$ on $\mathrm{id}$, so $\alpha = \beta = 0$.
In coordinates, multiplication is componentwise,
$(\alpha e_+ + \beta e_-)(\gamma e_+ + \delta e_-) = \alpha\gamma\, e_+ + \beta\delta\, e_-$.
This gives centrality at once, and $e_\pm \neq 0$ because their coordinates are
$(1, 0)$ and $(0, 1)$. For uniqueness, let $f + g = \mathrm{id}$ and $fg = 0$. Then
$f^2 = f(\mathrm{id} - g) = f$. With $f = \alpha e_+ + \beta e_-$, the equation
$f^2 = f$ reads $\alpha^2 = \alpha$, $\beta^2 = \beta$. Since $R$ is an integral domain, $\alpha, \beta \in \{0, 1\}$,
so $f \in \{0, e_+, e_-, \mathrm{id}\}$. The cases $f = 0$ and $f = \mathrm{id}$
($g = 0$) are excluded, and $g = \mathrm{id} - f$ is the other idempotent.

*Item 2.* In coordinates $e_+ x e_+ = \alpha e_+$ and $e_- x e_- = \beta e_-$, so the
corners are $R e_\pm$. In a category that splits idempotents, complementary
idempotents $e_\pm$ with $e_+ + e_- = \mathrm{id}$ give the direct sum of their
images, and the endomorphisms of the image of $e_\pm$ are the corner $e_\pm E e_\pm$.

*Item 3.* $\lambda_+ e_+ + \lambda_- e_- = d\,\bigl(\lambda_+ (c - \lambda_-) +
\lambda_-(\lambda_+ - c)\bigr) = d\,(\lambda_+ - \lambda_-)\,c = c$. If
$c\,x = \mu\,x$ with $x = \alpha e_+ + \beta e_- \neq 0$, comparing coordinates gives
$(\lambda_+ - \mu)\alpha = 0$ and $(\lambda_- - \mu)\beta = 0$; one of $\alpha, \beta$
is non-zero, so $\mu$ is $\lambda_+$ or $\lambda_-$ ($R$ has no zero divisors).
Conversely $c\,e_\pm = \lambda_\pm e_\pm$. Dividing by $u$ gives the eigenvalues of
$c_{A,A}$.

*Item 4.* The trace is $R$-linear, so $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) =
\mathrm{tr}_q(e_+ + e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})$, and the
categorical dimension is multiplicative, $\dim_q(A \otimes A) = (\dim_q A)^2 = [2]_q^{\,2}$.
With $[2]_v = v + v^{-1}$ and $[3]_v = v^2 + 1 + v^{-2}$, expanding the square gives
$[2]_v^{\,2} = v^2 + 2 + v^{-2} = [3]_v + 1$. Subtracting, $\mathrm{tr}_q(e_-) = 1$ exactly
when $\mathrm{tr}_q(e_+) = [3]_q$.

The braiding enters only through the basis and the Hecke relation: items 1–3 hold for any
algebra $E$ with such an element $c$, and item 4 for any linear form with value $[2]_q^{\,2}$
on the identity. $\square$
