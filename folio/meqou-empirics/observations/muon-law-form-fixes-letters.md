Let $m$ be an additive map from a group of classes of graded states to a commutative ring $R$, and $s$ the shift by one step, with $m(s\,x) = p\,m(x)$. A letter of weight $a \ge 1$ raises the degree by $a$ steps, so dividing it out takes the class $A$ to $A - s^a A$. Let $a_1, \dots, a_d \ge 1$, and let $B$ be what is left of $A$ when the letters of these weights are divided out one after the other.

1. *The factor.* $\prod_i (1 - p^{a_i})\; m(A) = m(B)$.
2. *The form fixes the letters.* In $\mathbb{Z}[X]$, $\prod_i (1 - X^{a_i}) = (1 - X)^2$ if and only if there are exactly two letters, each of weight one.
3. *One value can be enough.* If $p$ is a root of no nonzero polynomial with integer coefficients and $\prod_i (1 - p^{a_i}) = (1 - p)^2$, then there are exactly two letters, each of weight one.
4. *The form excludes a last letter.* If $R \ne 0$, no polynomial $f \in R[X]$ satisfies $(1 - X)^2 f = 1$.
5. *Loop values have another form.* Let $q$ be a unit and $n \ge 1$. If each letter of a two-letter strand weighs $q^{-n}$ and the strand counts as $q + q^{-1}$, the factor is $1 - (q + q^{-1})\,q^{-n} + q^{-2n} = (1 - q^{-(n-1)})(1 - q^{-(n+1)})$.

**Reading.** With $p = q^{-1}$, item 2 is about the law $m(B) = \hbar_q^2\,m(A)$ of the [lepton relation](#def:muon-lepton-relation), read as an identity in $q$. A dressed state with finitely many states below it has a polynomial in $X$ as the sum of its weights, and item 4 says that this sum is never $(1 - X)^{-2}$. In item 5 the two exponents $n - 1$ and $n + 1$ are never both one, so by item 2 loop values never give the form of the law. The proposition does not say why the law has this form. Letters whose weight is not a positive whole power of $q^{-1}$ are outside it.
