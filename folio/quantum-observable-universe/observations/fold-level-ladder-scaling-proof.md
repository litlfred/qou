**Proof.** The five parts are separate identities, tied together by one theme:
each tells how a quantity changes from one layer, or one isospin step, to the
next. Part 1 counts sites, part 2 multiplies that count by a level spacing, and
parts 3 to 5 compare second differences of the energy shapes that could sit on
the ladder: quadratic shapes have constant second difference, exponential ones
have a second difference that grows by a fixed factor.

(1) Layer $k$ holds $2k(k+1)$ sites, so
$\operatorname{cl}(n) = \sum_{k=1}^n 2k(k+1)$. The identity
$3\operatorname{cl}(n) = 2n(n+1)(n+2)$ holds at $n = 0$, and passing from $n$ to
$n + 1$ adds $3 \cdot 2(n+1)(n+2)$ to the left side and
$2(n+1)(n+2)\bigl((n+3) - n\bigr) = 6(n+1)(n+2)$ to the right, so it holds for
all $n$ by induction. Evaluating at $n = 1, \dots, 5$ gives
$4, 16, 40, 80, 140$.

(2) With $d_n = \omega/(n(n+1))$, part 1 gives
$\operatorname{cl}(n)\,d_n = \tfrac{2}{3}n(n+1)(n+2)\cdot\omega/(n(n+1)) = \tfrac23(n+2)\omega$.
At fixed $\omega$ this is linear in $n$, and since $\operatorname{cl}(n)$ grows
like $n^3$, a mass number $A$ of order $\operatorname{cl}(n)$ gives $n$ of order
$A^{1/3}$. If $\omega(n+2) = c$, the product is $\tfrac23 c$. Which of these two
spacing laws holds is not decided: each is a named reading with no instance.

(3) For $E(x) = ax + b$, the terms $\pm aT$ cancel and the constants cancel, so
the second difference is $0$. For $E(x) = cx^2$,
$(k+T)^2 + (k-T)^2 - 2k^2 = 2T^2$, so it is $2cT^2$. The Casimir $T(T+1)$ is a
quadratic with leading coefficient $1$ plus an affine part, so its second
difference at step $1$ is $2 \cdot 1 \cdot 1^2 + 0 = 2$.

(4) $w(t+1)w(t-1) = x^{2t+2}x^{2t-2} = x^{4t} = w(t)^2$. Taking logarithms where
they exist, $\log w$ is affine in $t$, so its second difference is $0$, by
part 3.

(5) For a unit $y$, factoring out $y^{T-1}$ gives
$y^{T+1} + y^{T-1} - 2y^T = y^{T-1}(y^2 - 2y + 1) = y^{T-1}(y - 1)^2$.
Raising $T$ by one multiplies $y^{T-1}$ by $y$ and leaves $(y-1)^2$ alone, so
consecutive second differences differ by the factor $y$. When $y > 1$ in an
ordered field, $y^{T-1} > 0$ and $(y-1)^2 > 0$, so each second difference is
positive, and multiplying a positive number by $y > 1$ makes it larger: the
second difference grows strictly with $T$. This is the exponential shape
that part 3 sets against the quadratic one, whose second difference stays
constant. For the $q$-Casimir, if $x^{2l} = 1$ then $x^{2l - m} = x^{-m}$
and $x^{-(2l - m)} = x^m$, so $x^m + x^{-m}$ takes the same value at $m$ and
$2l - m$; and replacing $x$ by $x^{-1}$ swaps the two terms, which leaves the
sum unchanged.

Every identity here is checked in Lean in `QOU.Nuclear.FoldLevelLadder`
(`three_mul_foldClosure`, `closure_mul_spacing`, `sd_affine`, `sd_quadratic`,
`sd_classicalCasimir`, `flavour_logLinear`, `sd_exp`, `sd_exp_succ`,
`sd_exp_strictMono`, `qCasimir_bar`, `qCasimir_linkage`). $\square$
