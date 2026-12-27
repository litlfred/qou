*Let $R$ be a commutative ring with $q q^{-1} = 1$, put $[3]_q = q^2 + 1 + q^{-2}$, $g = -q^4[3]_q$ and $\bar g = -q^{-4}[3]_q$. Let $U_q(\mathfrak{gl}_5)$ act on the exterior powers $\Lambda^k(5)$ by the standard minuscule action in the subset basis (the Lean file encodes the action; it does not verify the relations) (subsets of $\{0, \dots, 4\}$) and on $\Lambda^k(5) \otimes \Lambda^\ell(5)$ by*
$$
\Delta(E_i) = E_i \otimes K_i + 1 \otimes E_i, \qquad \Delta(F_i) = F_i \otimes 1 + K_i^{-1} \otimes F_i, \qquad \Delta(K_i) = K_i \otimes K_i \qquad (0 \le i \le 3).
$$
*Consider the four channels $V = 10 \otimes \bar 5$, $V^{\mathrm{op}} = \bar 5 \otimes 10$, $C = \bar{10} \otimes 5$ and $C^{\mathrm{op}} = 5 \otimes \bar{10}$, each containing a $5$- or $\bar 5$-type and a $45$- or $\bar{45}$-type summand.*

1. *(Highest weights and descent.) In each channel the explicit vectors of the Lean statement for the two summands are killed by every $E_i$, and explicit $F$-words carry them into the weight space $W$ of that channel (in $C$ and $C^{\mathrm{op}}$ only the $45$-type vector needs one; the $5$-type highest-weight vector already lies in $W$) that holds the lepton vector $v_3$ and three colour vectors $v_0, v_1, v_2$.*
2. *(Double ratio.) Let $Y_{45}, Y_5$ be linear functionals on the channel that vanish on the two colour-raising images $E_0u_0$ and $E_1u_1$ of the Lean statement, with $Y_{45}$ killing the $5$-type vector in $W$ and $Y_5$ killing the $45$-type vector in $W$. Then for each colour $a \in \{0, 1, 2\}$*
$$
Y_{45}(v_3)\,Y_5(v_a) = g_{\mathrm{ch}}\,Y_{45}(v_a)\,Y_5(v_3), \qquad g_V = g_{C^{\mathrm{op}}} = g, \quad g_{V^{\mathrm{op}}} = g_C = \bar g.
$$
3. *(Norms.) Over a strictly ordered commutative ring with $1 < q$: $g\bar g = [3]_q^2$, $g^2 - [3]_q^2 = (q^8 - 1)[3]_q^2 > 0$ and $g^2 - \bar g^2 = (q^8 - q^{-8})[3]_q^2 > 0$.*
4. *(Bar adjoint.) If $\overline{(\cdot)}$ is a ring endomorphism with $\bar q = q^{-1}$ and $\overline{q^{-1}} = q$, then, over a strictly ordered commutative ring with $1 < q$, $h = q - q^{-1}$ satisfies $\bar h h = -h^2 < 0$; and the coproduct satisfies $\Delta(F_i)\Delta(K_i) = F_iK_i \otimes K_i + 1 \otimes F_iK_i$ on every basis pair.*

Identifying the coupling $g^{C}$ of the conjugate block with the double ratio of channel $C$ or $C^{\mathrm{op}}$, this derives for every $q$ the couplings that the two readings of [Premise B](#conj:bar-even-vertex-conjugate-mass) assign: the fixed-leg dual $C$ gives $\bar g$ and the rigid dual $C^{\mathrm{op}}$ gives $g$, without the four-point computation. It does not select between them, and Premise B stays an open premise. Part 3 restates why B, which asks for a bar-even mass, picks $C$; part 4 records that the bar-transpose is not a positive adjoint for real $q > 1$, which we read as: the positive compact real form does not supply that choice.
