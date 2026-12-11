*Proof.*
Write $\lambda_+ = q^{1/2}$, $\lambda_- = -q^{-1/2}$ and $c = c_{A,A}$. The
difference $\lambda_+ - \lambda_- = q^{1/2} + q^{-1/2}$ is a unit of $R$, because
$(q^{1/2} + q^{-1/2})(q^{1/2} - q^{-1/2}) = q - q^{-1}$ is one. So the idempotents
of the statement are defined, $e_+ = d\,(c - \lambda_-)$ and $e_- = d\,(\lambda_+ - c)$
with $d = (\lambda_+ - \lambda_-)^{-1}$; both are polynomials in $c$.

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
$f^2 = f$ reads $\alpha^2 = \alpha$, $\beta^2 = \beta$. Since $R$ is an integral domain
(a localisation of the Laurent ring $\mathbb{Z}[q^{\pm 1/2}]$), $\alpha, \beta \in \{0, 1\}$,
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
Conversely $c\,e_\pm = \lambda_\pm e_\pm$.

*Item 4.* The trace is $R$-linear, so $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) =
\mathrm{tr}_q(e_+ + e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})$, and the
categorical dimension is multiplicative, $\dim_q(A \otimes A) = (\dim_q A)^2 = [2]_q^{\,2}$.
With $[2]_v = v + v^{-1}$ and $[3]_v = v^2 + 1 + v^{-2}$, expanding the square gives
$[2]_v^{\,2} = v^2 + 2 + v^{-2} = [3]_v + 1$. Subtracting, $\mathrm{tr}_q(e_-) = 1$ exactly
when $\mathrm{tr}_q(e_+) = [3]_q$.

In Lean the hypothesis is the structure `TwoStrand` (basis $\{1, c\}$, the Hecke
relation, an inverse $d$ of $\lambda_+ - \lambda_-$), and
`em_spectral_completeness_two_strand` proves items 1–4 over any integral domain;
`half_power_bezout` produces $d$ from the unit $q - q^{-1}$, and `qint_three_add_one`
and `trace_singlet_iff` give the $q$-integer identity of item 4.
$\square$
