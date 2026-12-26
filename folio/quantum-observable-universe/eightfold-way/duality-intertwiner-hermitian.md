*Let $R$ be a commutative ring, $\sigma$ a ring endomorphism of $R$, and write $\sigma(M)$ for $\sigma$ applied entrywise and $A^{\dagger} = \sigma(A^{\mathsf T})$.*

1. *If $A\,\sigma(M) = M^{*} A$, where $M^{*}$ satisfies $M^{\mathsf T} M^{*} = 1$, then $M^{\mathsf T} A\, \sigma(M) = A$. So the form $H(v, w) = v^{\mathsf T} A\, \sigma(w)$ is invariant under $v, w \mapsto Mv, Mw$.*
2. *Suppose further that $\sigma$ is an involution, $A^{\dagger} = c A$ and $\sigma(c)\, c = 1$. Then for every $x \in R$, with $d = x + c\,\sigma(x)$, the matrix $dA$ satisfies $(dA)^{\dagger} = dA$.*

A self-duality datum $A\,\sigma(M)\,A^{-1} = (M^{\mathsf T})^{-1}$ for a representation, written without $A^{-1}$, is the hypothesis of item 1, so it gives an invariant $\sigma$-sesquilinear form. Item 2 is the constructive Hilbert 90 argument for a norm-one scalar: it produces the rescaling explicitly instead of asserting one exists.

> **Scope.** Nothing here needs $\sigma$ to be complex conjugation or $R$ to be a field. Item 2 does not claim $d \neq 0$; a nondegenerate Hermitian representative needs a choice of $x$ with $d \neq 0$, and the scalar relation $A^{\dagger} = cA$ (by Schur, for an irreducible representation) and $\sigma(c)c = 1$ enter as hypotheses. The signature of the Hermitian form, which is what singles out complex conjugation, needs an embedding into $\mathbb{C}$ and is not proved. Nor is it proved that $\sigma$ must be conjugation.
