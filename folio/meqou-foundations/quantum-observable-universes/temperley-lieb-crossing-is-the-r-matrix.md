Let $K$ be a commutative ring, $s \in K$ a unit, $q = s^{-2}$ and $p = q^{-1} = s^2$. Let $\mathcal{O}$ be the coordinate algebra with generators $a, b, c, d$, let $V = K^2$ with basis $e_0, e_1$, and let $\rho$ send a planar diagram to a comodule map, all as in [the theorem on comodule maps](#prop:temperley-lieb-comodule-maps). Write $U = \cup \circ \cap$ for the diagram with a cap below a cup. A closed loop has the value $-(s^2 + s^{-2})$.

There are two ways to cross $n$ strands over $m$ strands.

- *With diagrams.* One strand crosses one strand by $\sigma = s \cdot 1 + s^{-1}\,U$. This is the rule of the Kauffman bracket. Starting from $\beta_{1,1} = \sigma$, the crossing $\beta_{n,m}$ of $n$ strands with $m$ strands is built by $\beta_{n+1,m} = (\beta_{n,m} \otimes 1)(1 \otimes \beta_{1,m})$ and $\beta_{n,m+1} = (1 \otimes \beta_{n,1})(\beta_{n,m} \otimes 1)$. It has $nm$ simple crossings.
- *With the algebra.* There is a unique bilinear form $r \colon \mathcal{O} \times \mathcal{O} \to K$ with
$$
  r(xy, z) = \sum r(x, z_{(1)})\,r(y, z_{(2)}), \quad r(x, yz) = \sum r(x_{(1)}, z)\,r(x_{(2)}, y), \quad r(x, 1) = r(1, x) = \varepsilon(x) ,
$$
whose values on the generators are $r(a, a) = r(d, d) = s$, $r(a, d) = r(d, a) = s^{-1}$, $r(c, b) = s - s^{-3}$, and $0$ for the other pairs. It gives the map
$$
  c(v \otimes w) = \sum w_{(0)} \otimes v_{(0)}\; r(v_{(1)}, w_{(1)}) , \qquad c_{n,m} \colon V^{\otimes n} \otimes V^{\otimes m} \to V^{\otimes m} \otimes V^{\otimes n} .
$$

*The two agree: $\rho(\beta_{n,m}) = c_{n,m}$ for all $n$ and $m$. So the maps $c_{n,m}$ are a braiding on the category of the comodules $V^{\otimes n}$, and the equivalence of this category with the Temperley--Lieb category respects the braidings. The same holds for the idempotent completions of the two categories.*

The only assumption is that $s$ is a unit. So the statement holds at roots of unity, and over rings with zero divisors.

On $V \otimes V$ both maps are
$$
  e_0e_0 \mapsto s\,e_0e_0, \quad e_1e_1 \mapsto s\,e_1e_1, \quad e_1e_0 \mapsto s^{-1}e_0e_1, \quad e_0e_1 \mapsto s^{-1}e_1e_0 + (s - s^{-3})\,e_0e_1 .
$$
This is $s^{-1}$ times a map $g$ with $g^2 = (s^2 - s^{-2})\,g + 1$, the Hecke relation with $q^{-1}$ in place of $q$. It is the inverse of the Hecke generator $q - e$ in the theorem on comodule maps; compare [the quadratic relation of the crossing](#prop:tl-braiding-quadratic).

The theorem is known. The crossing rule is Kauffman's \cite{kauffman1987}, and the form $r$ on the coordinate algebra goes back to Faddeev, Reshetikhin and Takhtajan \cite{faddeev-reshetikhin-takhtajan1988}; see \cite[Ch. VIII, XIII]{kassel1995} and \cite{kauffman-lins1994,turaev1994}. Costantino and Lê read the values of $r$ off crossing diagrams over a general commutative ring \cite[Theorem 3.5]{costantino-le2019}.
