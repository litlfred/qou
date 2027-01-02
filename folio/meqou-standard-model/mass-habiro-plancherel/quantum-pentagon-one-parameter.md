*Let $K$ be a commutative ring and $l \in K$. In the completed quantum plane over $K$ with the generators $a, b$ and the relation $ab = l\,ba$, consider the equation*
$$
  f(a)\,g(b) = g(b)\,H\,f(a), \qquad H = \sum_{j \geq 0} h_j\, b^j a^j, \tag{P}
$$
*for power series $f = \sum f_n x^n$ and $g = \sum g_n x^n$ and for coefficients $h_j$, with $f_0 = g_0 = h_0 = 1$. Every power series in $ba$ has the form $H$, because $(ba)^j = l^{\,j(j-1)/2}\, b^j a^j$. For $p \in K$ such that all $1 - p^i$ with $i \geq 1$ are units, let $e_p(x) = \sum_{n \geq 0} x^n / \big((1-p)(1-p^2)\cdots(1-p^n)\big)$ be the quantum exponential with the parameter $p$.*

1. *If (P) holds, and the coefficients $f_1$ and $g_1$ are units, then for all $n \geq 0$*
$$
  (1 - l^{\,n+1})\,f_{n+1} = (1 - l)\,f_1 f_n, \qquad (1 - l^{\,n+1})\,g_{n+1} = (1 - l)\,g_1 g_n .
$$
2. *Let all $1 - l^i$, $1 - p^i$ and $1 - r^i$ with $i \geq 1$ be units. There are coefficients $h_j$ such that (P) holds for $f = e_p$ and $g = e_r$ if and only if $p = l$ and $r = l$.*
3. *If $l = 1$, so that $a$ and $b$ commute, then (P) holds for all $f$ and $g$, with $H = 1$.*

*Proof.* The idea is that (P) links each coefficient of $f$ to the next one by a rule that contains $l$ and $f_1$, but not $p$ or $r$. For a quantum exponential, the coefficients of $x$ and $x^2$ together then determine the parameter.

*Item 1.* Write every product with the powers of $b$ on the left. Compare the coefficients of $b\,a^{n+1}$ in (P). On the left, moving $b$ past $a^{n+1}$ gives $l^{\,n+1} f_{n+1} g_1$. On the right, the one factor $b$ comes either from $g$ or from $H$, and this gives $g_1 f_{n+1} + h_1 f_n$. So
$$
  (1 - l^{\,n+1})\,f_{n+1}\,g_1 = -h_1 f_n .
$$
For $n = 0$ this is $-h_1 = (1-l)\,f_1 g_1$. Insert this, and cancel the unit $g_1$. The coefficients of $b^{n+1} a$ give the rule for $g$ in the same way.

*Item 2.* Let (P) hold for $e_p$ and $e_r$. Their first coefficients $1/(1-p)$ and $1/(1-r)$ are units, so item 1 applies. The rule for $f = e_p$ and $n = 1$ is
$$
  \frac{1 - l^2}{(1-p)(1-p^2)} = \frac{1-l}{(1-p)^2} ,
$$
and after clearing the denominators it is $(1-l)(1-p)(l-p) = 0$. Since $1-l$ and $1-p$ are units, $p = l$. In the same way $r = l$. Conversely, for $p = r = l$ the equation is [the quantum pentagon](#prop:faddeev-kashaev-pentagon-quantum-plane) with $H = e_l(-ba)$ \cite[§2.5, Thm. I]{kirillov1995}.

*Item 3.* All factors commute, so $f(a)\,g(b) = g(b)\,f(a)$. $\square$

**Remark (not part of the proved statement).** The classical limit of the pentagon is Rogers' five-term identity for the dilogarithm \cite{faddeev_kashaev1994}. Its five-term pattern is that of the shapes in a [2--3 move](#meqou-geometry-and-mass:thm:two-three-move). By item 2, if all $1 - l^i$ are units, the pentagon (P) holds for two quantum exponentials only if they have the same parameter. By item 3, if $a$ and $b$ commute, it gives no condition.
