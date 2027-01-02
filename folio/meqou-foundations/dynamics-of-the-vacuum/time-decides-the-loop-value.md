A strand has a [time](#def:quantum-universe) $T_Y$, its twist by one turn. If we close the strand, we get a loop, and the loop has a value. If the crossing of the strand with itself has two eigenvalues, and their sum can be cancelled, then the time decides the value of the loop.

*Setting.* Let $\mathbf{C}$ be a braided monoidal category, linear over a commutative ring $R$ with $R$-bilinear tensor product. Let it have duals and a time operator $T$ such that $T_{X^\vee} = (T_X)^\vee$ for every object $X$. In [a quantum observable universe](#def:quantum-observable-universe) this is part of axiom W0. Let $Y$ be an object and let $\beta$ be the crossing of $Y$ with itself. We assume:

- $\beta^2 = (x + y)\,\beta - x y$ with $x, y \in R$. If $x - y$ is a unit, then $Y \otimes Y$ is cut by two projections into a part on which $\beta$ is $x$ and a part on which it is $y$. One of the parts may be zero.
- $T_Y = a \cdot \mathrm{id}_Y$ with a unit $a \in R$.
- The loop of $Y$, closed with the time operator as [in a ribbon category](#thm:curl-is-twist), is $d \cdot \mathrm{id}_{\emptystrand}$ with $d \in R$.

We write $[k] = q^{k-1} + q^{k-3} + \dots + q^{1-k}$.

*Then:*

1. $\bigl( (x + y)\, d \bigr) \cdot \mathrm{id}_Y = \bigl( a + x y\, a^{-1} \bigr) \cdot \mathrm{id}_Y$. *So if $x + y$ is not a zero divisor, and only the scalar $0$ acts as zero on $Y$, then $a$ decides $d$.*

2. *Suppose that only the scalar $0$ acts as zero on $Y$. If $b$ is a unit with $(x + y)\,d = b + x y\, b^{-1}$, then $(a - b)(a b - x y) = 0$. So if $R$ is a domain, then for given $x$, $y$ and $d$ there are at most two times, $a$ and $x y / a$.*

3. *Let $Y$ also be a strand of degree $k \ge 2$ with trivial determinant, as in the [dimension formula](#prop:strand-dimension-duality), with units $r$, $q$ and $x = r q$, $y = -r q^{-1}$. Suppose that only the scalar $0$ acts as zero on $Y$. Then*
$$
  a = \varepsilon\, r\, q^k \qquad \text{and} \qquad d = \varepsilon\, [k] \qquad \text{with } \varepsilon \in R , \; \varepsilon^2 = 1 .
$$

4. *In item 3, $(\varepsilon\, r^k q)^k = 1$. For odd $k$ this gives $\varepsilon = r^k q$.*

So for a strand of degree $k$ with trivial volume, the value of the loop is the quantum integer $[k]$ up to the factor $\varepsilon$, which is a sign if $R$ is a domain. For a [fundamental strand](#def:fundamental-object), axiom W2 says $(r q^{-1})^{k-1}\, a = 1$. Then $\varepsilon = r^k q$ for even $k$ too.

*Examples.*

- *$N$ letters.* The standard crossing of $\mathfrak{sl}_N$, scaled to the eigenvalues $q$ and $-q^{-1}$, has [the time $q^N$](#prop:oriented-skein-category-presentation). Item 1 gives $(q - q^{-1})\,d = q^N - q^{-N}$, which $d = [N]$ satisfies. For a trivial determinant one takes the scale $r$ with $r^N q = 1$. Then the time is $r\,q^N$, and the loop is still $[N]$.
- *The fundamental strand of degree two.* Under the conditions of item 2 on the page about [the crossing and the loop value](#thm:crossing-from-loop-value) the eigenvalues are $u$ and $-u^{-3}$ with a unit $u$, called $a$ there, and the time is $u^3$. Item 1 gives $(u - u^{-3})\,d = u^3 - u^{-5}$, which $d = u^2 + u^{-2}$ satisfies. On that page the loop is closed with the volume form and its coform. There the loop with one crossing is $-u^3$, so the loop value has the opposite sign.
- *Opposite eigenvalues.* Let $y = -x$. Then $\beta^2 = x^2$, and item 1 says $a^2 = x^2$ on $Y$. It says nothing about $d$. An example is the flip of two vector spaces with $T = \mathrm{id}$ and $x = 1$. There the loop value is the dimension, which can be any natural number.

*The skein rule.* Let $x = r q$ and $y = -r q^{-1}$ with a unit $r$, and put $z = q - q^{-1}$ and $v = a / r$. Then item 1 is $z\, d = v - v^{-1}$ on $Y$. This is the condition between the crossing, the curl and the loop in [the HOMFLY–PT skein rule](#prop:five-one-and-ten-one-thirty-two-share-every-skein-value). There $v$ is called $u$. So in a ribbon category it need not be assumed. If $z$ is a unit, it gives the value of the circle in [the oriented skein category](#prop:oriented-skein-category-presentation).

**Earlier work.** The notions of twist and ribbon category are due to Joyal and Street \cite{joyal1993} and Turaev \cite{turaev1994}. The relation in the skein rule goes back to the HOMFLY–PT polynomial \cite{freyd-etal1985,przytycki-traczyk1987}, and item 1 is well known. The values in item 3 are well known for the strands of $\mathcal{U}_q(\mathfrak{sl}_N)$.
