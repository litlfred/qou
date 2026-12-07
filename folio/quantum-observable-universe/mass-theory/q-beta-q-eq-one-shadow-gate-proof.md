This proof is conditional on two inputs about the canonical ladder, both
taken as hypotheses: (H2) its $N = 2$ correction is the factor
$1 - b(q)^2\hbar_q^4$, and (H3) its $N = 3$ coefficient has, in the
:refterm[classical limit]{#classical-limit-functor}, the value of the
Jones polynomial of the Hopf link at $q = 1$. Neither is derived here.
Given them, the argument is short: each hypothesis pins one coefficient
to an integer at $q = 1$, and the coefficients are determined by the
Habiro element, so a candidate with different integers cannot be the
one that generates the ladder.

**Setting.** A candidate Habiro element $F(q)$ for the
$\mathfrak{Q}_\beta$ precision ladder generates coefficient functions
$c_k(q)$ through its $q$-difference kernel
([$c_k$ recursion](q-beta-c-k-recursion-from-habiro-q-difference.md)),
and the ladder correction is
$\prod_{k \ge 2}\bigl(1 + c_k(q)\,u^k\bigr)$ in the ladder variable
$u = b(q)\,\hbar_q^2$.

**Step 1: the $c_2$ anchor.** Since $u = b\hbar_q^2$, the factor in (H2)
is $1 - b^2\hbar_q^4 = 1 - u^2$. Comparing with $1 + c_2 u^2$ gives
$c_2(q) = -1$ for every $q$, over any commutative ring
([$c_2$ structural identity](q-beta-c-2-eq-neg-one-structural.md)).
A constant function has that constant as its limit, so
$\lim_{q \to 1} c_2(q) = -1$.

**Step 2: the $c_3$ anchor.** By (H3) it remains to evaluate
$J_{\mathrm{Hopf}}(1)$. Use the normalization $J_{\mathrm{unknot}} = 1$
and the skein relation
$q^{-1} J_{L_+} - q\, J_{L_-} = (q^{1/2} - q^{-1/2})\,J_{L_0}$.

1. At $q = 1$ the right-hand side vanishes and both coefficients on
   the left equal $1$, so $J_{L_+}(1) = J_{L_-}(1)$: at $q = 1$ the
   invariant does not notice crossing changes.
2. Crossing changes turn any diagram of an $n$-component link into a
   diagram of $n$ split unknots, so $J_L(1)$ depends only on $n$.
3. A split unknotted component multiplies the invariant by the loop
   value $-(q^{1/2} + q^{-1/2})$, which is $-2$ at $q = 1$.

Hence $J_L(1) = (-2)^{n-1}$, and the two-component Hopf link gives
$J_{\mathrm{Hopf}}(1) = -2$. This agrees with the closed form
$J(q) = -q^{1/2} - q^{5/2}$ of the positive Hopf link. So
$\lim_{q \to 1} c_3(q) = -2$.

**Step 3: the gate.** Suppose a candidate $F$ yields coefficient functions
with $\lim_{q\to 1} c_2(q) \ne -1$ or $\lim_{q\to 1} c_3(q) \ne -2$. Its
$c_2$ or $c_3$ then differs from the canonical ladder's, as functions of
$q$, because their limits at $q = 1$ differ. The $c_k$ are determined by
$F$ through the $q$-difference kernel, so $F$ does not generate the
canonical ladder and is refuted. Both anchors are integers read at
$q = 1$, so the test uses no value of the
:refterm[aether]{#aether} parameter $q_0$ and no measured input.
$\blacksquare$
