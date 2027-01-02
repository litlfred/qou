The [birthday](#meqou-foundations:def:surreal-birthday-grading) $b(x)$ is the length of the sign sequence of $x$, by [the theorem on sign expansions](#meqou-foundations:thm:surreal-conway-gonshor-expansion). Let $\varepsilon = 1/\omega$. Then

$$
  b(0) = 0, \qquad b(n) = n \text{ for } n \in \mathbb{N}, \qquad b(\tfrac12) = 2, \qquad b(\pi) = b(\varepsilon) = b(\omega) = \omega,
$$

$$
  b(\varepsilon / 2^n) = \omega + n, \qquad b(2\varepsilon) = \omega + 1, \qquad b(\varepsilon^2) = \omega \cdot 2, \qquad b(\omega^2) = \omega^2 .
$$

**The numbers born by day $\omega$.** They are the real numbers, $\omega$, $-\omega$, and the numbers $d + \varepsilon$ and $d - \varepsilon$ for the dyadic rationals $d$. So $\varepsilon$ is the only positive infinitesimal among them, and $\omega$ is the only positive infinite number. To see this, let $b(x) \leq \omega$. The simplest number in a cut is born before all other numbers in the cut. So if $x$ lies in a cut whose simplest number is born on day $\omega$, then $x$ is that number. If $x$ is above all natural numbers then $x$ lies in the cut $\{0, 1, 2, \ldots \mid\ \}$ of $\omega$. If $x - d$ is a positive infinitesimal then $x$ lies in the cut $\{d \mid d + 1, d + \tfrac12, d + \tfrac14, \ldots\}$ of $d + \varepsilon$. If $x$ is finite and not infinitely close to a dyadic rational, let $r$ be the supremum of the dyadic rationals below $x$. Then $x$ lies in the dyadic cut of the real number $r$, and $x = r$. The cases of negative $x$ and negative $x - d$ follow by symmetry.

**Properties of the birthday grading.**
1. **Exhaustiveness**: $\bigcup_\alpha \mathrm{Hom}_{\mathbf{C}}(X, Y)_{\leq \alpha} = \mathrm{Hom}_{\mathbf{C}}(X, Y)$.
2. **Sums**: if $f \in \mathrm{Hom}_{\mathbf{C}}(X, Y)_{\leq \alpha}$ and $g \in \mathrm{Hom}_{\mathbf{C}}(X, Y)_{\leq \beta}$, then $-f \in \mathrm{Hom}_{\mathbf{C}}(X, Y)_{\leq \alpha}$ and $f + g \in \mathrm{Hom}_{\mathbf{C}}(X, Y)_{\leq \alpha \oplus \beta}$, where $\oplus$ is the natural sum of ordinals.

**Products do not follow this rule.** The numbers $2$ and $3$ have birthdays $2$ and $3$, and $2 \cdot 3 = 6$ has birthday $6 > 2 \oplus 3$. So a composition or a tensor product of $f$ and $g$ need not lie in the stage $\alpha \oplus \beta$, already for the category with one object and endomorphism ring $\mathbf{No}$. A single stage need not be closed under sums or under multiplication by $2$ either: $\varepsilon$ is born on day $\omega$ and $2\varepsilon$ on day $\omega + 1$. The numbers born before day $\omega$ are closed under both operations. They are the ring $\mathbb{Z}[\tfrac12]$ of the dyadic rationals.
