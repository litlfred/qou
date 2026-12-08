**Proposition.** Let $\operatorname{cl}(n)$ be the number of sites in the first $n$ tetrahedral fold layers, where layer $n$ holds $2n(n+1)$ sites. Then:

1. $3\operatorname{cl}(n) = 2n(n+1)(n+2)$, so the closures are $4, 16, 40, 80, 140$ for $n = 1,\dots,5$.
2. Take $n(n+1)$ states per species in layer $n$ and a spacing $\omega$ between layers, so that the level spacing at the layer is $d_n = \omega/(n(n+1))$. Then $\operatorname{cl}(n)\, d_n = \tfrac{2}{3}(n+2)\,\omega$ for $n \ge 1$. At fixed $\omega$ this grows like $n$, that is like $A^{1/3}$. If $\omega\,(n+2)$ is a constant $c$, then $\operatorname{cl}(n)\, d_n = \tfrac{2}{3}c$ is constant.
3. For any $E$ on a commutative ring, the symmetric second difference $E(k+T) + E(k-T) - 2E(k)$ is $0$ for an affine $E$, $2cT^2$ for $E = c x^2$, and the constant $2$ for the classical Casimir $T(T+1)$ in step $1$.
4. The flavour weight $K = q^{H}$, $w(t) = x^{2t}$, satisfies $w(t+1)\,w(t-1) = w(t)^2$: its logarithm has zero second difference along an isobar.
5. For a unit $y$, the step-one second difference of the pure power $y^T$ is $y^{T+1} + y^{T-1} - 2y^T = y^{T-1}(y-1)^2$. Consecutive values differ by the factor $y$, so for $y > 1$ in an ordered field it is positive and grows strictly with $T$. For the $q$-Casimir $x^m + x^{-m}$: if $x^{2l} = 1$, its values at $m$ and $2l - m$ agree, and it is unchanged under $x \mapsto x^{-1}$.

Parts 2 to 5 are statements over a generic field or ring; no measured number enters. The spacing statements in part 2 are conditional on the two named readings $\omega$ fixed (`UniformLayerSpacing`) and $\omega\,(n+2)$ fixed (`FermiGasSpacing`), which have no instance.
