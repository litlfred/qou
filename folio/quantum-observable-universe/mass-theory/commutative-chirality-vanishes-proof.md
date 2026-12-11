The idea is that the chirality term is a product of two factors, one of
which is forced to zero by the commutative limit while the other is held
finite by hypothesis (H).

The first factor is $h_{\mathrm{A}}^2$. The map $q \mapsto h_{\mathrm{A}}(q) = q - q^{-1}$
is continuous at $q = 1$, because $q$ and $q^{-1}$ both are (the point
$q = 1$ is away from the pole at $0$), and $h_{\mathrm{A}}(1) = 1 - 1 = 0$.
Hence $h_{\mathrm{A}} \to 0$ and so $h_{\mathrm{A}}^2 \to 0$ as $q \to 1$, and a fortiori as $q \to 1$ through values $q \neq 1$.
This is the algebraic content of the commutative limit: at $q = 1$ the
Hecke relation $(\sigma - q)(\sigma + q^{-1}) = 0$ becomes $\sigma^2 = 1$,
and the parameter $h_{\mathrm{A}}$ that measures the departure from the
symmetric group vanishes. By the
[Frobenius S-classification](#prop:frobenius-s-classification) the
factor $h_{\mathrm{A}}^2$ is $S$-even, so this is the minimal even power
that can multiply the $S$-odd channel $\Phi_3$.

The second factor is $\Phi_3$, which by (H) tends to a finite number $L$
as $q \to 1$ through values $q \neq 1$; its value at $q = 1$, if it has
one, plays no role. Along this punctured approach both factors have
limits, and a product of two functions with limits has as limit the
product of the limits, so $h_{\mathrm{A}}^2 \Phi_3 \to 0 \cdot L = 0$. $\square$

Hypothesis (H) cannot be dropped: if $\Phi_3$ were unbounded near
$q = 1$, the product $0 \cdot \infty$ would be undetermined. Whether (H)
holds is a property of the alternating character values $\chi^{\mathrm{alt}}_i$
entering $\Phi_3 = \sum_i \log\lvert\chi^{\mathrm{sym}}_i / \chi^{\mathrm{alt}}_i\rvert$:
it holds when each $\chi^{\mathrm{alt}}_i$ stays bounded away from $0$
near $q = 1$.
