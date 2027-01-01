The braiding of [the colour-singlet proposition](#prop:colour-singlet-flavour-generator) is checked there on two and three strands. On any number of strands the Hecke algebra acts on $V^{\otimes(n+1)}$ through the braiding, and that action commutes with the quantum group, so it preserves the colour singlets.

## Statement

*Let $R$ be a commutative ring, $q \in R$ a unit, $d \ge 1$ and $n \ge 0$, and let $V = \bigoplus_{x=0}^{d-1} R\,e_x$ be the free $R$-module of rank $d$ on generators $e_0, \dots, e_{d-1}$. On $V \otimes V$ let $\check R(e_x \otimes e_x) = q\, e_x \otimes e_x$ and, for $x \ne y$, $\check R(e_x \otimes e_y) = e_y \otimes e_x + [x < y]\,(q - q^{-1})\, e_x \otimes e_y$, and let $\check R_k$ act on the factors $k, k+1$ of $V^{\otimes(n+1)}$. By Jimbo's theorem these define an action of $H_{n+1}(q)$ on $V^{\otimes(n+1)}$ with $\sigma_k \mapsto \check R_k$. For adjacent colours $b$ and $a = b + 1$ let $E = e_{ab}$ (so $E e_b = e_a$), $F = e_{ba}$ and $K = q^{e_{aa} - e_{bb}}$ act on $V$, and let*
$$
\Delta^{(n)}E = \sum_{m=0}^{n} 1^{\otimes m} \otimes E \otimes K^{\otimes(n-m)},
\qquad
\Delta^{(n)}F = \sum_{m=0}^{n} (K^{-1})^{\otimes m} \otimes F \otimes 1^{\otimes(n-m)}
$$
*be their $(n+1)$-fold coproducts for $\Delta E = E \otimes K + 1 \otimes E$, $\Delta F = F \otimes 1 + K^{-1} \otimes F$. Then every element of $H_{n+1}(q)$ commutes on $V^{\otimes(n+1)}$ with $\Delta^{(n)}E$, with $\Delta^{(n)}F$, and with every group-like operator $h^{\otimes(n+1)}$, $h$ diagonal (in particular $\Delta^{(n)}K$ and the $\Delta^{(n)}L_x$). Hence the joint kernel of all the $\Delta^{(n)}E$ and $\Delta^{(n)}F$, the $U_q(\mathfrak{sl}_d)$-invariants of $V^{\otimes(n+1)}$, is stable under $H_{n+1}(q)$.*

Listing the colours in the opposite order, $x \mapsto d - 1 - x$, turns $\check R$ into the braiding of [the colour-singlet proposition](#prop:colour-singlet-flavour-generator), with $q - q^{-1}$ on the pairs $x > y$, and turns $E$, $F$, $K$ into Jimbo's $E_i = e_{i,i+1}$, $F_i = e_{i+1,i}$, $K_i = q^{e_{ii} - e_{i+1,i+1}}$ with the same coproducts. For $d = 3$ and three strands, read through this relabelling, the joint kernel is the singlet line of [the invariants proposition](#prop:colour-singlet-invariants).
