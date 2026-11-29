**Proof sketch.** The argument proves the ratio identity for braids of equal writhe, and for all braids when $J$ denotes $C(n,q)\,\mathrm{tr}_M$ itself; for the Jones polynomial and braids of different writhe the writhe factors $(-q^{-3/2})^{-w(\beta_k)}$ do not cancel, so the stated identity holds only after multiplying by $(-q^{-3/2})^{w(\beta_1) - w(\beta_2)}$. The common factor $C(n,q)$ is non-zero for $q > 0$, since $-q^{1/2} - q^{-1/2} < 0$.

The Jones polynomial of a braid closure $\hat\beta$ on
$n$ strands is $J(\hat\beta, q) = C(n, q) \cdot \mathrm{tr}_M(\beta)$
where $C(n, q) = (-q^{1/2} - q^{-1/2})^{n-1} \cdot (-q^{-3/2})^{-w(\beta)}$
depends on the strand count $n$, the :refterm[aether parameter]{#aether-parameter} $q$, and the
writhe $w(\beta)$ — but the factor $(-q^{-3/2})^{-w}$ also cancels in
ratios of braids with the same writhe. For braids with different
writhes, the writhe correction is a known power of $q$ that must be
applied separately; it does not enter the Gram matrix or the LP data, which are built from $\mathrm{tr}_M$ alone.

The ratio $J_1/J_2 = C \cdot \mathrm{tr}_1 / (C \cdot \mathrm{tr}_2)
= \mathrm{tr}_1 / \mathrm{tr}_2$ is immediate from cancellation of
the common factor $C$. $\square$
