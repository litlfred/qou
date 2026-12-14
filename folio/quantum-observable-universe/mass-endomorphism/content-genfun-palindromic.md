*For $n \geq 1$ let $f^\lambda$ be the number of standard Young tableaux of shape
$\lambda \vdash n$ and $\mathrm{content}(\lambda) = \sum_{(i,j)\in\lambda}(j-i)$ the
content sum, and set*

$$
C_n(q) \;=\; \sum_{\lambda \vdash n} f^\lambda\, q^{\,\mathrm{content}(\lambda)}
\;\in\; \mathbb{Z}[q, q^{-1}] .
$$

*Then $C_n$ is **palindromic**,*

$$
C_n(q) \;=\; C_n(q^{-1}),
$$

*its first moment vanishes, $\sum_{\lambda\vdash n} f^\lambda\,\mathrm{content}(\lambda) = 0$,
and its deviation from the classical value is **bar-even of second order**,*

$$
(q-1)^2 \;\Big|\; C_n(q) - C_n(1) \quad\text{in } \mathbb{Z}[q,q^{-1}],
\qquad\text{that is,}\qquad C_n(q) - C_n(1) \;=\; O\!\big((q-1)^2\big),
$$

*where $C_n(1) = \sum_{\lambda\vdash n} f^\lambda = I(n)$ is the number of involutions of
$S_n$ \cite{stanley1999}.*

By [balanced dimension sum as an involution generating function](#prop:binding-period-involution-statistic),
$C_n(q)$ is the content-only face of the binding statistic — the object obtained by
retaining the RSK shape and discarding the descent (major-index) data. The bar-even
$O((q-1)^2)$ deviation is exactly the q-rigidity measured for the level-1/2 alien datum
$\Delta_{\omega_0}$: the content sector carries no linear q-deformation, so it activates
only at second order.

All three properties come from a single structural fact: partition conjugation
$\lambda \mapsto \lambda'$ is an involution that preserves $f^\lambda$ and negates the
content. For example, $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$.
