Let $R$ be a commutative ring, and write $N_{\mathrm{inner}\text{-}p}(n) = \max(n - 2, 0)$ for the count of inner $(n - 1)p$ core shells beneath principal shell $n \in \mathbb{N}$, $E_{\mathrm{het}}(N_{\mathrm{light}}, N_{\mathrm{heavy}}) = N_{\mathrm{light}} N_{\mathrm{heavy}}$ for the heterotypic domain-pair edge count on the $(N_{\mathrm{light}} + N_{\mathrm{heavy}})$-vertex valence simplex $K_N$ with doubled total edge count $2 E(K_N) = N(N - 1)$, and $2 E_{\mathrm{Nil}}(\omega, C, D; N_{\mathrm{osc}}, \ell, \pm)$ for twice the Nilsson spin--orbit centroid energy of the harmonic-oscillator shell $(N_{\mathrm{osc}}, \ell, j = \ell \pm \tfrac{1}{2})$ \cite{nilsson1955} (spin--orbit shell model \cite{mayer1949}).

1. **Kutzelnigg inner-$p$-core gate and bar-odd skein-cube factorization.** The inner-$p$-core shell count vanishes at row $2$ ($N_{\mathrm{inner}\text{-}p}(2) = 0$) and satisfies $N_{\mathrm{inner}\text{-}p}(m + 3) = m + 1 \ge 1$ for every $m \in \mathbb{N}$, so the Kutzelnigg core-absence gate \cite{kutzelnigg1984} equals $1$ at $n = 2$ and $0$ for all $n \ge 3$. Moreover, for any invertible element $q \in R$ with $q\,q^{-1} = 1$, the bar-odd Hecke skein cube factors as
   $$
     (q - q^{-1})^3 = (q - 1)^3\,(1 + q^{-1})^3.
   $$
2. **Coulson orbital conservation, directionality, and the $3 : 4$ valence-simplex ratio.** On the four-domain tetrahedral simplex $K_4$ ($2 E(K_4) = 12$) and planar trigonal simplex $K_3$ ($2 E(K_3) = 6$), the heterotypic edge counts satisfy $E_{\mathrm{het}}(4, 0) = E_{\mathrm{het}}(0, 2) = 0$, $E_{\mathrm{het}}(3, 1) = 3$, $E_{\mathrm{het}}(2, 2) = 4$, and $E_{\mathrm{het}}(2, 1) = 2$, yielding the exact $3 : 4$ lone-pair asymmetry law
   $$
     4\,E_{\mathrm{het}}(3, 1) = 3\,E_{\mathrm{het}}(2, 2).
   $$
   Under cleared $s$-character conservation \cite{bent1961}, $3 s_{\mathrm{bond}} + s_{\mathrm{LP}} = 1$ with $4 s_{\mathrm{LP}} = 1 + 4\delta s$ implies $12 s_{\mathrm{bond}} = 3 - 4\delta s$; $2 s_{\mathrm{bond}} + 2 s_{\mathrm{LP}} = 1$ with $4 s_{\mathrm{LP}} = 1 + 4\delta s$ implies $4 s_{\mathrm{bond}} = 1 - 4\delta s$; and $s_{\mathrm{CC}} + 2 s_{\mathrm{CH}} = 1$ with $3 s_{\mathrm{CC}} = 1 + 6\delta s$ implies $6 s_{\mathrm{CH}} = 2 - 6\delta s$. For any pairs $(c_{\mathrm{num},i}, c_{\mathrm{den},i})$ satisfying the cleared Coulson directionality relation $(1 - s_i)\,c_{\mathrm{num},i} + s_i\,c_{\mathrm{den},i} = 0$ ($i = 1, 2$), the symmetric fixed points $4 s_1 = 1$, $3 s_1 = 1$, and $2 s_1 = 1$ force $3 c_{\mathrm{num},1} + c_{\mathrm{den},1} = 0$, $2 c_{\mathrm{num},1} + c_{\mathrm{den},1} = 0$, and $c_{\mathrm{num},1} + c_{\mathrm{den},1} = 0$ respectively, and in general
   $$
     (1 - s_1)(1 - s_2)\bigl(c_{\mathrm{num},2}\,c_{\mathrm{den},1} - c_{\mathrm{num},1}\,c_{\mathrm{den},2}\bigr)
     = (s_1 - s_2)\,c_{\mathrm{den},1}\,c_{\mathrm{den},2}.
   $$
   If $R$ is a strict linearly ordered commutative ring with $s_2 < s_1 < 1$ and $0 < c_{\mathrm{den},1}, c_{\mathrm{den},2}$, then $c_{\mathrm{num},1}\,c_{\mathrm{den},2} < c_{\mathrm{num},2}\,c_{\mathrm{den},1}$.
3. **Cleared BCS Kramers pair-condensation inequalities.** If $R$ is a strict linearly ordered commutative ring and $\delta_m, \Delta, P_m \in R$ satisfy $\Delta \neq 0$ together with the cleared Bardeen--Cooper--Schrieffer pair-condensation relation \cite{bardeen-cooper-schrieffer1957}
   $$
     4\bigl(\delta_m^2 + \Delta^2\bigr)P_m = \Delta^2,
   $$
   then $(-\delta_m)^2 + \Delta^2 = \delta_m^2 + \Delta^2$, $0 < P_m$, $4 P_m \le 1$, $\delta_m = 0 \implies 4 P_m = 1$, and $\delta_m \neq 0 \implies 4 P_m < 1$.
4. **Harmonic-oscillator cancellation and universal $9 : 11$ splitting ratio on actinide doublets.** Over any commutative ring $R$, the intra-shell centroid splittings of the $N_{\mathrm{osc}} = 5$ proton doublet $(2f_{7/2}, 1h_{9/2})$ and the $N_{\mathrm{osc}} = 6$ neutron doublet $(2g_{9/2}, 1i_{11/2})$,
   $$
     \Delta E_p^{(2)} = 2 E_{\mathrm{Nil}}(\omega, C, D; 5, 5, -) - 2 E_{\mathrm{Nil}}(\omega, C, D; 5, 3, +),
     \qquad
     \Delta E_n^{(2)} = 2 E_{\mathrm{Nil}}(\omega, C, D; 6, 6, -) - 2 E_{\mathrm{Nil}}(\omega, C, D; 6, 4, +),
   $$
   are independent of the oscillator frequency $\omega$ and satisfy
   $$
     \Delta E_p^{(2)} = 18(C - 2D),
     \qquad
     \Delta E_n^{(2)} = 22(C - 2D),
     \qquad
     11\,\Delta E_p^{(2)} = 9\,\Delta E_n^{(2)}.
   $$
