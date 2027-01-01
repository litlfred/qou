*For $x, y \in (0,1)$, the Rogers dilogarithm $L$ of the
[reflection lemma](#lem:rogers-dilogarithm-reflection) satisfies*

$$
L(x) + L(y) - L(xy)
- L\!\Bigl(\frac{x(1-y)}{1-xy}\Bigr)
- L\!\Bigl(\frac{y(1-x)}{1-xy}\Bigr) = 0 .
$$

*Proof.* Fix $y$ and let $F(x)$ be the left side. Put $A = \log x$, $B = \log(1-x)$, $C = \log y$,
$D = \log(1-y)$, $E = \log(1-xy)$. The two inner arguments satisfy
$$
1 - \frac{x(1-y)}{1-xy} = \frac{1-x}{1-xy},
\qquad
1 - \frac{y(1-x)}{1-xy} = \frac{1-y}{1-xy},
$$
Both inner arguments lie in $(0,1)$, so $L'$ applies to each, and every logarithm that appears after
differentiating is a combination of $A, \dots, E$. Using $\mathrm{Li}_2'(u) = -\log(1-u)/u$, hence
$L'(u) = -\tfrac12\bigl(\log(1-u)/u + \log u/(1-u)\bigr)$, the derivative $-2F'(x)$ is a linear form in
$A, \dots, E$ whose five coefficients are rational functions of $x$ and $y$, and each vanishes
identically. For instance the coefficient of $A$ is
$$
\frac{1}{1-x} - \frac{y}{1-xy} - \frac{1-y}{(1-x)(1-xy)}
= \frac{(1-xy) - y(1-x) - (1-y)}{(1-x)(1-xy)} = 0 .
$$
So $F$ is constant on $(0,1)$. As $x \to 0^+$, three of the five terms tend to $0$ and the remaining
two cancel, so the constant is $0$. $\square$

All the content lies in the logarithm splittings, which use $0 < x, y < 1$ and $1 - xy > 0$. The
relation is stated and proved on $(0,1)^2$ only. Its extension to complex arguments is not part
of this theorem.
