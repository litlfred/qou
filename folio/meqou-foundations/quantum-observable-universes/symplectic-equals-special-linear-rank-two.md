*Let $R$ be a commutative ring and $\omega(u, v) = u_1v_2 - u_2v_1$ on $R^2$. Let $A$ be a $2 \times 2$ matrix over $R$.*

1. *$\omega(Au, v) + \omega(u, Av) = \operatorname{tr}(A)\,\omega(u, v)$ and $\omega(Au, Av) = \det(A)\,\omega(u, v)$ for all $u, v$.*
2. *Hence $A$ preserves $\omega$ infinitesimally exactly when $\operatorname{tr}A = 0$, and preserves $\omega$ exactly when $\det A = 1$. That is, $\mathfrak{sp}_2(R) = \mathfrak{sl}_2(R)$ and $\mathrm{Sp}_2(R) = \mathrm{SL}_2(R)$.*
3. *Suppose $2x = 0$ only for $x = 0$ in $R$. A traceless $A$ commutes with $H = \mathrm{diag}(1, -1)$ if and only if $A = a_{11}H$.*

A skew pairing on a rank-two fibre and a volume form are therefore the same datum, and an automorphism that preserves one preserves the other. This is the reason why [the emergence theorem](#thm:su2-emergence) can use the determinant. In rank $2n$ with $n > 1$ the symplectic condition is stronger than determinant one. Item 3 says that the diagonal traceless matrices are their own centraliser, so the Lie algebra has rank one with no hypothesis on $R$ except on $2$.

> **Scope.** These are statements about matrices. To conclude that a gauge group obtained by Tannaka duality has rank one, one needs in addition that it embeds in $\mathrm{SL}_2$, that its rank equals the rank of its Lie algebra, and that this rank is positive, for instance because the group is connected, reductive and nontrivial. The Lean class `TannakianConnectedReductiveRankOnePremise` lists the numerical form of these three inputs for two natural numbers, the two ranks. From them it follows that both ranks are $1$. The class mentions no group, and it is a premise without an instance.
