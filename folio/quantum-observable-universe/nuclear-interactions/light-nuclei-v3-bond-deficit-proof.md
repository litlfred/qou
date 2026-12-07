*Item 1.* In the permutation basis $\{T_w : w \in S_N\}$ of $H_N(q)$ ([Quantum Observable Universe](#def:quantum-observable-universe), [categorical mass identity](#def:mass-identity)), right multiplication by $\sigma_i$ sends $T_w$ to $T_{w s_i}$ if $w(i) < w(i + 1)$ and to $h T_w + T_{w s_i}$ if $w(i) > w(i + 1)$, while the recursive Ocneanu--Markov peel $\mathrm{tr}_N$ strips the top letter via [Markov stabilisation](#prop:markov-stabilisation-needs-a-fresh-generator) ($\mathrm{tr}_{m+1}(T_w) = \mathrm{tr}_m(T_{w|_{m}})$ if $w(m) = m$, and $z\,\mathrm{tr}_m(T_{w'} T_c)$ otherwise). Collecting like permutation terms after each affine letter $\sigma_i + b$ ($b \in \{0, -h\}$) preserves the unmerged expansion over arbitrary commutative rings $R$. Expanding the $6$-letter word $V_0^3 = (\sigma_0(\sigma_1 - h))^3$ in $H_3$ ($6$ basis permutations) and the $12$-letter word $V_1^3 V_0^3 = (\sigma_1(\sigma_2 - h))^3(\sigma_0(\sigma_1 - h))^3$ in $H_4$ ($24$ basis permutations) yields $t_3(z, h) = 1 - h^4 - h^5 z + h^4 z^2 = 1 + h^4(z^2 - h z - 1)$ and $t_4(z, h) = 1 - 2h^4 - 2h^5 z - h^6 + h^4(2 + h^2)z^2 - h^7 z = 1 + h^4(2 + h^2)(z^2 - h z - 1)$; subtracting gives $-h^4(1 + h^2)(z^2 - h z - 1)$.

*Item 2.* Given $g_1 := q\cdot q^{-1} - 1 = 0$, $g_2 := z(q^2 + 1) - q^3 = 0$, and $g_3 := h - (q - q^{-1}) = 0$ in $R$, the explicit polynomial identity

```tex
\[
\begin{aligned}
(h^2 + 4)(z^2 - h z - 1) + (3 + h^2) &= \bigl(h^2 q^2 q^{-1} z - h^2 q q^{-1} z^2 + h^2 q z - h^2 z^2 + h q^2 (q^{-1})^2 z - h q (q^{-1})^2 z^2 + h q q^{-1} z \\
&\qquad - 2h q^{-1} z^2 + 2h z + q^2 (q^{-1})^2 + 2q^2 q^{-1} z - q(q^{-1})^2 z - 2q q^{-1} z^2 + q q^{-1} \\
&\qquad + 2q z - 2q^{-1} z - 4z^2 + 1\bigr)\,g_1 \\
&\quad + (q^{-1})^2(h^2 z + h q^{-1} z + q^{-1} + 2z)\,g_2 + z(-h^2 - h(q^{-1})^2 z + h q^{-1} - (q^{-1})^2 - 2q^{-1} z - 2)\,g_3
\end{aligned}
\]
```

proves $(h^2 + 4)(z^2 - h z - 1) = -(3 + h^2)$ without division. Multiplying the generic-$(z, h)$ identities of Item 1 by $h^2 + 4$ gives $(h^2 + 4) t_3 = (h^2 + 4) - h^4(3 + h^2) = 4 + h^2 - 3h^4 - h^6$ and $(h^2 + 4) t_4 = (h^2 + 4) - h^4(2 + h^2)(3 + h^2) = 4 + h^2 - 6h^4 - 5h^6 - h^8$. Over a field $F$ where $h^2 + 4 = (q^2 + 1)^2 / q^2 \ne 0$ and $4 + h^2 - 3h^4 - h^6 \ne 0$, cancelling $h^2 + 4$ in $1 - t_4 / t_3 = (t_3 - t_4) / t_3$ gives $h^4(1 + h^2)(3 + h^2) / (4 + h^2 - 3h^4 - h^6)$, and clearing $4(4 + h^2 - 3h^4 - h^6)$ establishes the $h^6$ remainder.

*Item 3.* On $q_L := \frac{110997}{100000} \le q \le \frac{110998}{100000} =: q_U$ in a strict ordered field $K$, inversion monotonicity gives $q_L - q_L^{-1} \le h \le q_U - q_U^{-1}$, whence $\frac{20904}{100000} < h < \frac{20907}{100000}$ and $x_L := \bigl(\frac{20904}{100000}\bigr)^2 < x := h^2 < \bigl(\frac{20907}{100000}\bigr)^2 =: x_U$. Monotone termwise bounding of $N(x) := x^2(1 + x)(3 + x)$, $D_{\mathrm{free}}(x) := 4 + x - 3x^2 - x^3$, and $D_{\mathrm{bond}}(x) := 4 + x - 6x^2 - 5x^3 - x^4$ on $[x_L, x_U]$ yields $D_{\mathrm{free}}(x) > 0$, $D_{\mathrm{bond}}(x) > 0$, $\frac{1501}{1000000} < N(x_L)/D_{\mathrm{free}}(x_U) \le 1 - r_2 \le N(x_U)/D_{\mathrm{free}}(x_L) < \frac{1504}{1000000}$, and $\frac{1503}{1000000} < N(x_L)/D_{\mathrm{bond}}(x_U) \le (1 - r_2)/r_2 \le N(x_U)/D_{\mathrm{bond}}(x_L) < \frac{1507}{1000000} < \frac{21}{10000}$. Multiplying $L(1 / r_2) \le (1 - r_2) / r_2$ ([logarithmic binding functional](#prop:binding-functional-is-the-log)) by $E > 0$ gives $E\,L(1 / r_2) < \frac{21}{10000}\,E$.
