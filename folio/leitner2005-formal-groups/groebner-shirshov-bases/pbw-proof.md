The universal enveloping algebra is $U\mathfrak{g} = T\mathfrak{g}/J$, with $J$ as in [Proposition 3.2.1](#prop:jacobi-gs): a linear map $f$ from $\mathfrak{g}$ to an associative algebra extends uniquely to $T\mathfrak{g}$, and the extension kills $J$ exactly when $f([x,y]) = f(x)f(y) - f(y)f(x)$.

**The non-decreasing words span.** Modulo $J$ a word with a descent $x_\alpha x_\beta$, $\alpha > \beta$, equals the word with these letters exchanged plus the shorter words from $[x_\alpha,x_\beta]$. Repeating this stops at non-decreasing words, because the length or the number of inversions drops at each step.

**They are independent.** Let $f$ be a combination of non-decreasing words that lies in $J$. If $f\ne 0$, its leading word contains a descent by [Proposition 3.2.1](#prop:jacobi-gs), since the bracket satisfies the Jacobi identity. A non-decreasing word has no descent, so $f = 0$.

**The symmetric algebra.** Apply the result to the module $\mathfrak{g}$ with the zero bracket, whose enveloping algebra is $S\mathfrak{g}$. The same words form a basis of $S\mathfrak{g}$, and matching the two bases gives the isomorphism of $k$-modules $U\mathfrak{g}\cong S\mathfrak{g}$. $\square$

*Editor's note.* The thesis derives the corollary from [Proposition 3.2.1](#prop:jacobi-gs) and [Theorem 3.1.2](#thm:division).
