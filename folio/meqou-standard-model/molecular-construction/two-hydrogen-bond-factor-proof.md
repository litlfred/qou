The idea is that symmetry doubles a zero at $q = 1$ or $q = -1$, because these are the two points that $q \mapsto q^{-1}$ leaves in place.

**(a)** Each bond has exactly one donor. Sorting the bonds by donor gives $n$ groups of $d$ bonds, hence $dn$ bonds, each with energy $e$.

**Symmetric zeros.** Let $\varepsilon = \pm 1$, and let $f$ be symmetric with $f(\varepsilon) = 0$. By the factor theorem, $f = (q - \varepsilon)\,h$ for a Laurent polynomial $h$. The mirror image of $q - \varepsilon$ is
$$q^{-1} - \varepsilon = -\varepsilon q^{-1}(q - \varepsilon).$$
Since $f$ is its own mirror image and $q - \varepsilon$ can be cancelled, $h(q) = -\varepsilon q^{-1} h(q^{-1})$. At $q = \varepsilon$ this reads $h(\varepsilon) = -h(\varepsilon)$, so $h(\varepsilon) = 0$ and $q - \varepsilon$ divides $h$ as well. Write $f = (q - \varepsilon)^2 k$. Because $(q - \varepsilon)^2 = q\,(q + q^{-1} - 2\varepsilon)$,
$$f = (q + q^{-1} - 2\varepsilon)\, g, \qquad g = qk.$$
The first factor is symmetric and can be cancelled, so $g$ is symmetric.

**(b)** This is the case $\varepsilon = 1$. Conversely, $q + q^{-1} - 2$ is symmetric and vanishes at $1$, and so does its product with a symmetric $g$.

**(c)** By (b), $f = (q + q^{-1} - 2)\,g$. At $q = -1$ the first factor is $-4$, so $g(-1) = 0$. The case $\varepsilon = -1$ applied to $g$ gives a second factor $q + q^{-1} + 2$, and
$$(q + q^{-1} - 2)(q + q^{-1} + 2) = (q + q^{-1})^2 - 4 = (q - q^{-1})^2.$$
The converse is again a direct check. For the last claim, the values at $1$ and $-1$ are $2a + 2b + c = 0$ and $2a - 2b + c = 0$. So $b = 0$ and $c = -2a$, and $a(q^2 + q^{-2} - 2) = a(q - q^{-1})^2$.

**(d)** The mirror image of $(1 - q^{-1})^2$ is $(1 - q)^2$; at $q = 2$ the two values are $\tfrac14$ and $1$. The product is $(1 - q^{-1})(1 - q) = 2 - q - q^{-1}$.

**(e)** The factor $f_{c,m}$ is $(q - q^{-1})^2$ times the symmetric element $c\,(q - q^{-1})^{2m-2}$, so (c) applies. If $q > 0$ and $q \ne 1$, then $q(q - q^{-1}) = (q - 1)(q + 1) \ne 0$. So $(q - q^{-1})^{2m}$ is a power of a nonzero square and is positive. Multiplying it by $2cE$ gives a value that is positive for $c \ge 1$ and strictly increases with $c$.

**(f)** Apply (b) to $f - 1$. $\qquad\blacksquare$
