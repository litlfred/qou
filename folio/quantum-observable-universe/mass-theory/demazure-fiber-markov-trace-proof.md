The idea is that $T^{\mathrm{Dem}}$ is $y_\lambda$ rescaled by the ratio
$D_w(\lambda)/D_{w_0}(\lambda)$. The ratio is defined because its denominator is a
nonempty sum of positive terms, and at $w = w_0$ numerator and denominator coincide,
so the ratio is $1$. One standard fact of representation theory is used and not
proved here: the Demazure character at the longest element is the full character of
$V(\lambda)$, namely the Schur polynomial $s_\lambda$. Nothing is asserted about
$y_\lambda$ beyond its being the given Markov coefficient.

*Step 1: the denominator is nonzero.* At $w = w_0$ the Demazure module is all of
$V(\lambda)$, so $D_{w_0}(\lambda) = s_\lambda(x_1, \dots, x_n)$. Under the principal
specialisation $x_i \mapsto q^{i-1}$ each semistandard tableau $T$ of shape $\lambda$
with entries in $\{1, \dots, n\}$ contributes the monomial
$q^{\sum_{x \in T}(T(x) - 1)}$, which is positive for $q > 0$. There is at least one
such tableau whenever $\ell(\lambda) \le n$ (fill row $i$ with $i$), so
$D_{w_0}(\lambda) > 0$. The same value is given in closed form by the hook-content
formula \cite{macdonald1995},
$s_\lambda(1, q, \dots, q^{n-1}) = q^{n(\lambda)} \prod_{x \in \lambda}
(1 - q^{n + c(x)})/(1 - q^{h(x)})$, the same hook-content shape that
[the hook telescope](#prop:macdonald-hook-telescope) gives for $y_\lambda$. Hence the quotient $D_w(\lambda)/D_{w_0}(\lambda)$ is defined.

*Step 2: saturation at $w_0$.* Substituting $w = w_0$ gives
$T^{\mathrm{Dem}}(\lambda; w_0) = y_\lambda \cdot D_{w_0}(\lambda)/D_{w_0}(\lambda)
= y_\lambda$, the division being legitimate by Step 1. $\square$
