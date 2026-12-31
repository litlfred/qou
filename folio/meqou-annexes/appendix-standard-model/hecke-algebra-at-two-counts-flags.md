*By [the Fano-plane flag-count proposition](#meqou-foundations:prop:three-strand-hecke-at-two-fano-flags), over any commutative ring $R$ with $t \in R$ and $P(t) = \sum_{w \in S_3} t^{\ell(w)}$:*

1. *$P(t) = 1 + 2t + 2t^2 + t^3 = (1 + t)(1 + t + t^2)$ and $t^3 (t - 1)^3\,P(t) = (t^3 - 1)(t^3 - t)(t^3 - t^2)$.*
2. *$T_1 = \begin{pmatrix} t & 0 \\ t & -1 \end{pmatrix}$ and $T_2 = \begin{pmatrix} -1 & 1 \\ 0 & t \end{pmatrix}$ satisfy $(T_i - t)(T_i + 1) = 0$ ($i = 1, 2$) and $T_1 T_2 T_1 = T_2 T_1 T_2$.*
3. *At $t = 2$: $1 + t + t^2 = 7$, $P(2) = 21$, $t^3(t - 1)^3 = 8$, and $(2^3 - 1)(2^3 - 2)(2^3 - 2^2) = 168$.*

By [Iwahori's theorem](#prop:hecke-algebra-of-flags) \cite{iwahori1964}, at prime-power $t$ the rank-$6$ Hecke algebra ([Hecke normal form](#meqou-foundations:def:hecke-normal-form)) acts on the $P(t)$ complete flags of $\mathbb{F}_t^3$, which at $t = 2$ are the $21$ flags of the Fano plane under $\mathrm{GL}_3(\mathbb{F}_2) \cong \mathrm{PSL}(2, 7)$ of order $168$. In the balanced normalisation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ ($T_i = q\sigma_i$, $t = q^2$), $t = 2$ is $q^2 = 2$ rather than a model anchor, and no passage from it to a colour symmetry is constructed (`GenericQToPrimePowerKleinBridgePremise` records only the integer counts at $t = 2$).
