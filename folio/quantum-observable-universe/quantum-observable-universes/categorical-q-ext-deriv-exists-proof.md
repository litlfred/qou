Existence here is a matter of the operations an $R$-linear category provides: every ingredient of the formula is a morphism $X \to Y$ or a scalar of $R$, and the hom-set $\mathrm{Hom}(X, Y)$ is closed under composition with $\pi_V$, under multiplication by scalars, and under addition. So the formula names a morphism $X \to Y$, with no hypothesis on $d$ or $\pi_V$.

**The vertical term.** The morphisms $d \colon X \to Y$ and $\pi_V \colon Y \to Y$ compose, because the target of $d$ is the source of $\pi_V$, and the composite $\pi_V \circ d$ is again a morphism $X \to Y$.

**The two scalars.** Since $q$ is a unit, $q^{-1}$ and $1 - q^{-1}$ are elements of $R$. Linearity of $\mathbf{C}$ over $R$ makes $\mathrm{Hom}(X, Y)$ an $R$-module, so $q^{-1} d$ and $(1 - q^{-1})\,\pi_V \circ d$ are morphisms $X \to Y$.

**The sum.** Preadditivity makes $\mathrm{Hom}(X, Y)$ an abelian group, so the sum of these two morphisms is a morphism $X \to Y$; this is $d_q$.

**The de Rham instance.** Taking $X = \Omega^k(A)$, $Y = \Omega^{k+1}(A)$, $d$ the differential of the non-commutative de Rham complex and $\pi_V = \varTheta_A \wedge \iota_\xi$ the contact projection of the [categorical Reeb derivation](#def:categorical-reeb), the three steps apply verbatim for each $k$. $\square$
