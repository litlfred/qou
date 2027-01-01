Let $R$ be a commutative ring, $q \in R$ a unit and $c \in R$. Let $U$ be the $R$-algebra with generators $E, F, K^{\pm1}$ and relations $KE = q^2EK$, $KF = q^{-2}FK$ and $EF - FE = c\,(K - K^{-1})$, with the coproduct
$$
  \Delta E = E \otimes K + 1 \otimes E, \qquad \Delta F = F \otimes 1 + K^{-1} \otimes F, \qquad \Delta K = K \otimes K .
$$
Where $q - q^{-1}$ is invertible and $c = (q - q^{-1})^{-1}$ this is $\mathcal{U}_q(\mathfrak{sl}_2)$. It acts on the free module $V = Ru \oplus Rv$ by
$$
  Ku = qu,\quad Kv = q^{-1}v,\qquad Fu = v,\quad Fv = 0,\qquad Eu = 0,\quad Ev = c\,(q - q^{-1})\,u .
$$
A bilinear form $\beta$ on $V$, read as a linear map on $V \otimes V$, is *invariant* if $\beta(x \cdot w) = \epsilon(x)\,\beta(w)$ for all $x \in U$ and $w \in V \otimes V$, where $\epsilon$ is the counit.

**Proposition.**

1. *The form $\beta$ is invariant if and only if*
$$
  \beta(v, v) = 0, \qquad \beta(v, u) = -q^{-1}\beta(u, v), \qquad (q^2 - 1)\,\beta(u, u) = 0 .
$$
2. *The $q$-antisymmetric form $\varepsilon_q$ with $\varepsilon_q(u, v) = 1$, $\varepsilon_q(v, u) = -q^{-1}$ and $\varepsilon_q(u, u) = \varepsilon_q(v, v) = 0$ is invariant.*
3. *The invariant forms are exactly the multiples $r\,\varepsilon_q$, $r \in R$, if and only if $q^2 - 1$ is no zero divisor in $R$.*

The [Wess–Zumino derivatives](#def:wess-zumino-derivatives) $\partial_u, \partial_v$ on the quantum plane have the $K$-weights $q, q^{-1}$ of the generators $u, v$ of $V$, and their contraction with the coefficients of $\varepsilon_q$ is the operator $\partial_u\partial_v - q^{-1}\partial_v\partial_u$. Only the weights are compared here; the proposition does not say how $E$ and $F$ act on the derivatives.
