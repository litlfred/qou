*Let $K$ be a commutative ring and $q \in K$ a unit, let $V = K^3$ with basis $e_0, e_1, e_2$, and write a tensor $w \in V^{\otimes 3}$ by its coordinates $w_{abc}$ in the basis $e_a \otimes e_b \otimes e_c$. Let $T$ be the linear map of $V^{\otimes 3}$ whose coordinates are given by the following table.*

| $(a,b,c)$ | $(T w)_{abc}$ | $(a,b,c)$ | $(T w)_{abc}$ | $(a,b,c)$ | $(T w)_{abc}$ |
|---|---|---|---|---|---|
| $(0,0,0)$ | $w_{111}$ | $(1,0,0)$ | $-q \, w_{011} + (1 - q^{2}) \, w_{101} + (q - q^{3}) \, w_{110}$ | $(2,0,0)$ | $w_{211}$ |
| $(0,0,1)$ | $-q \, w_{110}$ | $(1,0,1)$ | $q^{2} \, w_{010} + (q^{3} - q) \, w_{100}$ | $(2,0,1)$ | $-q \, w_{210}$ |
| $(0,0,2)$ | $w_{112}$ | $(1,0,2)$ | $-q \, w_{012} + (1 - q^{2}) \, w_{102}$ | $(2,0,2)$ | $w_{212}$ |
| $(0,1,0)$ | $-q \, w_{101} + (1 - q^{2}) \, w_{110}$ | $(1,1,0)$ | $q^{2} \, w_{001} + (q^{3} - q) \, w_{010} + (q^{4} - q^{2}) \, w_{100}$ | $(2,1,0)$ | $-q \, w_{201} + (1 - q^{2}) \, w_{210}$ |
| $(0,1,1)$ | $q^{2} \, w_{100}$ | $(1,1,1)$ | $-q^{3} \, w_{000}$ | $(2,1,1)$ | $q^{2} \, w_{200}$ |
| $(0,1,2)$ | $-q \, w_{102}$ | $(1,1,2)$ | $q^{2} \, w_{002}$ | $(2,1,2)$ | $-q \, w_{202}$ |
| $(0,2,0)$ | $w_{121}$ | $(1,2,0)$ | $-q \, w_{021} + (1 - q^{2}) \, w_{120}$ | $(2,2,0)$ | $w_{221}$ |
| $(0,2,1)$ | $-q \, w_{120}$ | $(1,2,1)$ | $q^{2} \, w_{020}$ | $(2,2,1)$ | $-q \, w_{220}$ |
| $(0,2,2)$ | $w_{122}$ | $(1,2,2)$ | $-q \, w_{022}$ | $(2,2,2)$ | $w_{222}$ |

*Then:*

1. *$T$ commutes with both Jimbo braidings $\check R_{12}$ and $\check R_{23}$;*
2. *$T\,\varepsilon_q = \varepsilon_q$;*
3. *$T$ is a scalar multiple of the bare colour relabelling $s$ only if $q^2 = 1$.*

*The map $T$ is the action of Lusztig's quantum Weyl element exchanging colours $0$ and $1$; that identification is proved in [the Lusztig identification](#prop:quantum-weyl-colour-swap-is-lusztig), with the divided powers of Lusztig's integral form over $\mathbb{Z}[q, q^{-1}]$ specialised to $K$.*
