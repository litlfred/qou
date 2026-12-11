*Let $R$ be a commutative ring, $A$ a commutative $R$-algebra with an automorphism $\sigma$, and $T = A[L^{\pm 1}; \sigma]$ the quantum torus with $L\,a = \sigma(a)\,L$. Then $(L a - a L)L^{-1} = \sigma(a) - a$ for $a \in A$, so the difference operator $a \mapsto \sigma(a) - a$ is the inner derivation by $L$, up to the unit $L^{-1}$. If $R$ is a domain, $A = R[M^{\pm 1}]$ and $\sigma(M) = uM$ with $u$ not a root of unity, then $Lf = fL$ if and only if $f$ is constant.*

**Proof.** $La\,L^{-1} = \sigma(a)$ by the defining relation. For $f = \sum_m f_m M^m$, $\sigma(f) = f$ means $f_m u^m = f_m$ for every $m$, and $u^m \ne 1$ for $m \ne 0$ forces $f_m = 0$. $\square$

This is the algebraic form of "zero derivative means constant" for difference equations. The shift $\sigma$ plays the part that $\exp(\hbar\,\partial)$ plays for differential equations, and the [transfer-matrix difference equation](#prop:transfer-matrix-difference-equation) is a finite-dimensional instance.
