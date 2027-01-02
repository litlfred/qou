A strand has a [time](#def:quantum-universe) $T_Y$, its twist by one turn. If we close the strand, we get a loop, and the loop has a value. If the crossing of the strand with itself has two eigenvalues, and their sum can be cancelled, then the time decides the value of the loop.

*Setting.* Let $\mathbf{C}$ be a braided monoidal category, linear over a commutative ring $R$ with $R$-bilinear tensor product. Let it have duals and a time operator $T$ such that $T_{X^\vee} = (T_X)^\vee$ for every object $X$. In [a quantum observable universe](#def:quantum-observable-universe) this is part of axiom W0. Let $Y$ be an object and let $\beta$ be the crossing of $Y$ with itself. We assume:

- $\beta^2 = (x + y)\,\beta - x y$ with $x, y \in R$. If $x - y$ is a unit, then $Y \otimes Y$ is cut by two projections into a part on which $\beta$ is $x$ and a part on which it is $y$. One of the parts may be zero.
- $T_Y = a \cdot \mathrm{id}_Y$ with a unit $a \in R$.
- The loop of $Y$, closed with the time operator as [in a ribbon category](#thm:curl-is-twist), is $d \cdot \mathrm{id}_{\emptystrand}$ with $d \in R$.

We write $[k] = q^{k-1} + q^{k-3} + \dots + q^{1-k}$.

*Then:*

1. $\bigl( (x + y)\, d \bigr) \cdot \mathrm{id}_Y = \bigl( a + x y\, a^{-1} \bigr) \cdot \mathrm{id}_Y$. *So if $x + y$ is not a zero divisor, and only the scalar $0$ acts as zero on $Y$, then $a$ decides $d$.*

2. *Suppose that only the scalar $0$ acts as zero on $Y$. If $b$ is a unit with $(x + y)\,d = b + x y\, b^{-1}$, then $(a - b)(a b - x y) = 0$. So if $R$ is a domain, then for given $x$, $y$ and $d$ there are at most two times, $a$ and $x y / a$.*

3. *Let $x = r q$ and $y = -r q^{-1}$, where $r$, $q$ and $[1], \dots, [k]$ are units and $k \ge 2$. Let $Y$ be a strand of degree $k$ with trivial determinant, as in the [dimension formula](#prop:strand-dimension-duality): each crossing acts on the volume form $Y^{\otimes k} \to \emptystrand$ by $-r q^{-1}$, and every map from $Y^{\otimes (k+1)}$ on which each crossing acts by $-r q^{-1}$ is zero. Suppose that only the scalar $0$ acts as zero on $Y$. Then*
$$
  a = \varepsilon\, r\, q^k \qquad \text{and} \qquad d = \varepsilon\, [k] \qquad \text{with } \varepsilon \in R , \; \varepsilon^2 = 1 .
$$

4. *Under the conditions of item 3, let $g = (r q^{-1})^{k-1}\, a$. Then $g^2 = 1$ and $g^k = 1$. So for odd $k$*
$$
  (r q^{-1})^{k-1}\; a = 1 .
$$

So for a strand of degree $k$ with trivial determinant, the value of the loop is the quantum integer $[k]$ up to the factor $\varepsilon$, which is a sign if $R$ is a domain.

*The axiom on antisymmetry.* Axiom W2 of a [fundamental strand](#def:fundamental-object) has several parts. One of them is an equation between the time $a$ and the scalar $c$ by which a crossing acts on the volume form: $(-c)^{k-1}\, a = 1$. Let $Y$ be a fundamental strand that satisfies the conditions of item 3, so $c = -r q^{-1}$. Then the equation is $g = 1$.

- For odd $k$ it follows from the other conditions, by item 4. An example is a strand of degree three whose crossing has two eigenvalues.
- For even $k$ only $g^2 = 1$ follows, and the axiom fixes this factor, which is a sign if $R$ is a domain.

The other parts of W2 are assumed here. [The notes on the axioms](#rem:qou-axioms-notes) say that the time axiom alone gives $g^k = 1$. The equation $g^2 = 1$ needs also the two eigenvalues and $T_{X^\vee} = (T_X)^\vee$.

*The sign in even degree.* Suppose that every object of $\mathbf{C}$ is the sum of an even and an odd part, that there are no maps between even and odd objects except zero, that the degrees add under $\otimes$, and that $Y$ is odd. Replace $T$ by $-T$ on the odd parts. This is again a time operator that respects duals. The crossing does not change, but $a$, $d$ and $g$ change the sign. So if $2 \ne 0$ in $R$, then for even $k$ the conditions of item 3 do not decide the sign. An example is the strand of $\mathfrak{sl}_N$ with $N$ even, graded by the number of strands modulo $2$. For odd $k$ and $R \ne 0$ there is no such grading, because the volume form would be a map from an odd object to an even one.

*Examples.*

- *$N$ letters.* The standard crossing of $\mathfrak{sl}_N$, scaled to the eigenvalues $q$ and $-q^{-1}$, has [the time $q^N$](#prop:oriented-skein-category-presentation). Item 1 gives $(q - q^{-1})\,d = q^N - q^{-N}$, which $d = [N]$ satisfies. For a trivial determinant one takes the scale $r$ with $r^N q = 1$. Then the time is $r\,q^N$, and the loop is still $[N]$.
- *The fundamental strand of degree two.* Under the conditions of item 2 on the page about [the crossing and the loop value](#thm:crossing-from-loop-value) the eigenvalues are $u$ and $-u^{-3}$ with a unit $u$, called $a$ there, and the time is $u^3$. Item 1 gives $(u - u^{-3})\,d = u^3 - u^{-5}$, which $d = u^2 + u^{-2}$ satisfies. On that page the loop is closed with the volume form and its coform. There the loop with one crossing is $-u^3$, so the loop value has the opposite sign.
- *Opposite eigenvalues.* Let $y = -x$. Then $\beta^2 = x^2$, and item 1 says $a^2 = x^2$ on $Y$. It says nothing about $d$. An example is the flip of two vector spaces with $T = \mathrm{id}$ and $x = 1$. There the loop value is the dimension, which can be any natural number.

*The skein rule.* Let $x = r q$ and $y = -r q^{-1}$ with a unit $r$, and put $z = q - q^{-1}$ and $v = a / r$. Then item 1 is $z\, d = v - v^{-1}$ on $Y$. This is the condition between the crossing, the curl and the loop in [the HOMFLY–PT skein rule](#prop:five-one-and-ten-one-thirty-two-share-every-skein-value). There $v$ is called $u$. So in a ribbon category it need not be assumed. If $z$ is a unit, it gives the value of the circle in [the oriented skein category](#prop:oriented-skein-category-presentation).

**Earlier work.** The notions of twist and ribbon category are due to Joyal and Street \cite{joyal1993} and Turaev \cite{turaev1994}. The relation in the skein rule goes back to the HOMFLY–PT polynomial \cite{freyd-etal1985,przytycki-traczyk1987}, and item 1 is well known. The values in item 3 are well known for the strands of $\mathcal{U}_q(\mathfrak{sl}_N)$.
