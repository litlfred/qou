*Let $R$ be a commutative ring with $q q^{-1} = 1$, and let*
$$
\sigma_1 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad \sigma_2 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}
$$
*be the two-dimensional representation of $H_3(q)$ on the hook $(2, 1)$. Put $\Pi_L = \sigma_1 + q^{-1}$ and $\Pi_R = q - \sigma_1$, $[3]_q = q^2 + 1 + q^{-2}$, and define $[k]_{q^2}$ by $[0]_{q^2} = 0$, $[k+1]_{q^2} = q^{-2}[k]_{q^2} + q^{2k}$, so that $(q^2 - q^{-2})[k]_{q^2} = q^{2k} - q^{-2k}$. Let $Y_{2k} = [3]_q\,(q - q^{-1})\,[k]_{q^2}$.*

1. *(Sandwich.) For every $k \ge 0$, $\Pi_L\,\sigma_2^{2k}\,\Pi_R = \begin{pmatrix} 0 & Y_{2k} \\ 0 & 0 \end{pmatrix}$.*
2. *(Closed forms.) $(q + q^{-1})Y_{2k} = [3]_q\,(q^{2k} - q^{-2k}) = [3]_q\,(q^k + q^{-k})(q^k - q^{-k})$, $Y_8 = [3]_q(q - q^{-1})(q^2 + q^{-2})(q^4 + q^{-4})$, and exchanging $q$ and $q^{-1}$ negates $Y_{2k}$.*
3. *(Defect identity.) With $g = -q^4[3]_q$ and $\bar g = -q^{-4}[3]_q$: $g\bar g = [3]_q^2$ and $g^2 - \bar g^2 = (q + q^{-1})[3]_q\,Y_8$. At $q = 1$, $g = -3$ and every $Y_{2k}$ vanishes.*
4. *(Hierarchy.) Over a strictly ordered commutative ring with $1 < q$: $0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8$, $9 < [3]_q^2$ and $0 < g^2 - \bar g^2$.*

So the chirality sandwich $\Pi_L\,\sigma_2^{2k}\,\Pi_R$, which connects the two eigenlines of $\sigma_1$ through an even power of the neighbouring crossing, is one Laurent polynomial that is odd under the bar involution, vanishes classically and, for real $q > 1$, is nonzero for $k \ge 1$ and increasing in $k$ (stated in Lean through $k = 4$; in general it follows from `qSqInt_strict_mono`). Reading it as the chiral Yukawa amplitude of free factor F15 (the Higgs rung at $k = 4$), and $g$ as the $q$-deformed Georgi–Jarlskog coefficient of F11, is the corpus's interpretation; part 3 shows that the bar-breaking defect of that coefficient is the $k = 4$ sandwich up to $(q + q^{-1})[3]_q$. Nothing here fixes either free factor.
