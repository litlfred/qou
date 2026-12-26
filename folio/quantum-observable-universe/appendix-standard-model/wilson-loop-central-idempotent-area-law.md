*Let $Z$ be a commutative algebra over a commutative ring $R$ with a complete family of orthogonal idempotents $e_\lambda$, one per channel $\lambda$ of a finite set ($e_\lambda e_\mu = \delta_{\lambda\mu}e_\lambda$, $\sum_\lambda e_\lambda = 1$). For weights $c_\lambda \in R$ put $w = \sum_\lambda c_\lambda e_\lambda$, the plaquette weight. Call an additive map $\omega : Z \to R$ a Wilson functional for the channel $\sigma$ with value $d$ if it is $R$-linear, $\omega(e_\sigma) = d$ and $\omega(e_\lambda) = 0$ for $\lambda \ne \sigma$. Then*

1. *$w^A = \sum_\lambda c_\lambda^{\,A} e_\lambda$, so $w^{A_1 + A_2} = w^{A_1}w^{A_2}$: gluing two discs multiplies their amplitudes;*
2. *$\omega(w^A) = d\,c_\sigma^{\,A}$, with no perimeter factor; it agrees with the plaquette tiling of [the plaquette area law](#prop:plaquette-loop-area-law), and the Creutz relation $W(n{+}1, n{+}1)\,W(n, n) = c_\sigma\,W(n{+}1, n)\,W(n, n{+}1)$ holds exactly;*
3. *if $c_\sigma = 1$ the loop has no area law, and if $d = 0$ it vanishes;*
4. *over an ordered ring, with $c_\lambda = s^{k_\lambda}$, $0 < s < 1$, $d > 0$ and $k_\sigma \ne 0$, the loop is positive and strictly decreases with every added plaquette.*

*For SU(3), with twist exponent $k(a, b) = 2(a^2 + ab + b^2 + 3a + 3b)$ on the highest weight $(a, b)$: $k = 8$ for the fundamental and the antifundamental, $18$ for the adjoint, $36$ for $(3,0)$ and $(0,3)$; $k = 0$ only for the singlet; $(s^8)^{18} = (s^{18})^8$, the Casimir ratio $9/4$; and $3 \mid k(a, b)$ exactly when $a \equiv b \pmod 3$.*

In [the plaquette area law](#prop:plaquette-loop-area-law) the sewing rule, one factor per plaquette with no cross-channel overlap, was put in by hand. Here it is a theorem: gluing along an internal link is the product in the centre of a semisimple plaquette algebra [@migdal1975; @witten1991], and orthogonality kills the cross channels.

> **Scope.** The plaquette algebra is assumed semisimple with the given idempotents; the channel weights are inputs. The model with one idempotent per point of a finite set shows the hypotheses are satisfiable.
