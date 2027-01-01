*Let $X$ be a compact Riemann surface and $H$ a finite group of biholomorphic maps of $X$. The orbits of $H$ are the points of a compact Riemann surface $X/H$, and the projection $q : X \to X/H$ is holomorphic.*

*(i) The pullback $\eta \mapsto q^*\eta$ is a linear bijection from the holomorphic differentials of $X/H$ onto the holomorphic differentials $\omega$ of $X$ with $h^*\omega = \omega$ for all $h \in H$. So the invariant differentials have dimension $g(X/H)$.*

*Now let $X$ be a surface of [Bring's curve](#rem:brings-curve), on which $S_5$ permutes the five homogeneous generators.*

*(ii) For every subgroup $H$ of $S_5$, with $\operatorname{fix}(\pi)$ the number of symbols that $\pi$ fixes,*
$$
  |H| \cdot g(X/H) \;=\; \sum_{\pi \in H} \operatorname{sgn}(\pi)\,\bigl(\operatorname{fix}(\pi) - 1\bigr).
$$

*(iii) Let $\mathrm{Alt}(i) \cong A_4$ be the group of the even permutations that fix the symbol $i$. The quotient $X/\mathrm{Alt}(i)$ has genus $1$. In the notation of [the holomorphic differentials](#prop:bring-holomorphic-differentials), one of its differentials pulls back to $\omega_a$ with $a = 5e_i - (1, \dots, 1)$. This $\omega_a$ is not $0$, and it vanishes exactly at the points of $X$ with $x_i = 0$.*

Part (i) is the case of the trivial character in the formula of Chevalley and Weil [@chevalley-weil1934]. In (ii) the summand is the character of the $4$-dimensional representation of $S_5$ on the holomorphic differentials, so the right side is $|H|$ times the dimension of the invariants.

**The genera.** Every subgroup of $S_5$ is conjugate to exactly one of $19$ subgroups, and (ii) gives the genus of each quotient:

| genus of $X/H$ | $H$, up to conjugation |
|---|---|
| $4$ | the trivial group |
| $2$ | $\langle(01)(23)\rangle$ and $C_3$ |
| $1$ | $\langle(01)\rangle$, $C_4$, $C_6$, the normal subgroup $V_4$ of $A_4$, the group $\langle (012), (01)(34)\rangle \cong S_3$, and $A_4$ |
| $0$ | the other ten |

These are the genera of the orbifolds in [the orbifold signatures](#prop:bring-orbifold-signatures), where they are counted on a map with $S_5$ as its group of automorphisms. Here they are those of the Riemann surface of the curve.
