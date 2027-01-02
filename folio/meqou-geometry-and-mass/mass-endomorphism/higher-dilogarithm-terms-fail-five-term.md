Let $k$ be a field and $K = k(x)$ the field of rational functions. Suslin's *five-term relation* \cite{suslin1991} for a function $f$ with values in an abelian group is
$$
  f(x) - f(y) + f\!\left(\frac{y}{x}\right) - f\!\left(\frac{1 - x^{-1}}{1 - y^{-1}}\right) + f\!\left(\frac{1 - x}{1 - y}\right) = 0 . \tag{1}
$$

*(a) Let $P \in k[w]$ be a polynomial, and let $f(z) = P\bigl(1/(1 - z)\bigr)$ for $z \in K$, $z \ne 1$. If (1) holds in $K$ for one $y \in k$ with $y \ne 0, 1$, then $P = 0$.*

*(b) Let $a \in k$, and let $f(z) = a \cdot \operatorname{ord}(1 - z)$, where $\operatorname{ord}$ is the order of vanishing at $x = 1$. If (1) holds for one $y \in k$ with $y \ne 0, 1$, then $a = 0$.*

*The quantum dilogarithm.* Let $k$ have characteristic $0$. With the Bernoulli numbers $B_0 = 1$, $B_1 = -\tfrac12$, $B_2 = \tfrac16$, and so on,
$$
  \log\prod_{i \ge 0}(1 - q^ix) = -\sum_{j \ge 1}\frac{x^j}{j\,(1 - q^j)} = \sum_{n \ge 0}\frac{B_n}{n!}\,t^{n-1}\,\mathrm{Li}_{2-n}(x), \qquad \mathrm{Li}_s(x) = \sum_{j \ge 1}\frac{x^j}{j^s} .
$$
The first equality is one of power series in $x$ and $q$. In the second, each $1/(1 - q^j)$ is a rational function of $q$, expanded at $q = e^t$; this is [the expansion of the quantum dilogarithm](#prop:q-pochhammer-todd-series) with $\hbar = -t$. The first term is $\mathrm{Li}_2(x)/t$ and the second is $\tfrac12\log(1 - x)$. All later terms are multiples of polynomials in $w = 1/(1 - x)$: $\mathrm{Li}_0 = w - 1$, and $\mathrm{Li}_{-m-1} = (w^2 - w)\,\tfrac{d}{dw}\mathrm{Li}_{-m}$, so $\mathrm{Li}_{-m}$ has degree $m + 1$ and leading coefficient $m!$. Any combination of $\mathrm{Li}_0, \mathrm{Li}_{-1}, \mathrm{Li}_{-2}, \dots$ with coefficients that are not all zero is then a non-zero polynomial in $w$. *By (a) it does not satisfy the five-term relation.* By (b) the same is true for the logarithm, in the sense of the order at $x = 1$.

The five-term relation is what a sum over the tetrahedra of an ideal triangulation needs in order not to change when two tetrahedra are replaced by three. So no combination of the later terms with coefficients that are not all zero, added up with the shapes and signs of (1), is unchanged by this move for all shapes. The first term is different: the dilogarithm satisfies the relation after a correction by products of logarithms and a constant. For $0 < y < x < 1$ the function $L(z) - \pi^2/6$, where $L$ is the Rogers dilogarithm, satisfies (1). This is [Abel's relation](#thm:rogers-abel-five-term) for the pair $x$, $y/x$, together with the [reflection formula](#lem:rogers-dilogarithm-reflection).
