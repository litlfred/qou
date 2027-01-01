*Volume 1 core:* The ring-theoretic and geometric statement below is proved in full particle-free generality in [the affine strict monotonicity and scale-invariant intercept proposition](#meqou-geometry-and-mass:prop:affine-scale-invariance-no-go); this block records its Standard Model specialisation.

*Let $R$ be a strictly ordered commutative ring and $b, L_1, L_2, a_1, a_2 \in R$ with $b > 0$, $L_1 < L_2$ and $a_2 - a_1 = b\,(L_2 - L_1)$. Then:*

1. *$a_1 < a_2$, so no $c \in R$ satisfies both $a_1 = c$ and $a_2 = c$.*
2. *$b L_1 - a_1 = b L_2 - a_2$.*

This is the one-loop running of a coupling: $a_i$ is a fixed multiple of $1/\alpha_s$ at the scale with logarithm $L_i$, and $b$ is a positive multiple of $33 - 2n$, which is positive for $n \leq 6$ quark flavours. A trace ratio evaluated at one value of $q$ carries no scale. By item 1 it can equal $1/\alpha_s$ at one scale at most, and the scale must then be stated as part of the claim. By item 2 the combination $bL - a$ does not depend on the scale. It is $b$ times the logarithm of the scale $\Lambda$ at which the one-loop $1/\alpha_s$ vanishes, so $\Lambda$ is a quantity that a scale-free computation can aim at, once a unit of mass is given. [The strong-coupling section](#prose:sm-params-strong-coupling) proceeds in this way.

A free power of $q$ makes such a comparison weaker still. For $y > 0$ and $q > 1$ invertible, $q^{-1}y < y < qy$, so a family $q^p y$ with $p$ chosen afterwards can be moved toward a target in either direction (`three_strand_wedderburn_unity_and_free_exponent_antifit`).

> **Scope.** The running law is a hypothesis. The proposition does not compute $\Lambda$ or $\alpha_s$. No value of $\Lambda$ is derived. The corresponding premise class in the Lean development holds one unspecified number and a flag, and has no instance.
