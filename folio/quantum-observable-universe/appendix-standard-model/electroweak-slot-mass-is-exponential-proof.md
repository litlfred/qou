*Part 1* (`a_ext`, `coeff_succ`, `coeff_zero`, `a_rec`, `twoP_rec`, `a_zero`, `a_one`). Write $2P_m(h) = a_m(h^2)$ with $a_m(x) = \sum_j \binom{m+j}{2j}x^j$; extra terms beyond $j = m$ vanish, so all three sums can run over one range. The coefficient of $x^{j+1}$ in $a_{m+2} + a_m - 2a_{m+1} - x\,a_{m+1}$ vanishes by two Pascal steps, and the constant term is $1 + 1 - 2 = 0$.

*Part 2* (`twoP_laurent`). Induction on $m$ with part 1: $h^2 + 2 = q^2 + q^{-2}$ at $h = q - q^{-1}$, and $Q_m = q^{2m+1} + q^{-(2m+1)}$ satisfies $Q_{m+2} = (q^2 + q^{-2})Q_{m+1} - Q_m$; the cases $m = 0, 1$ are direct.

*Part 3* (`slot_ratio_le`). By part 2, $M_{m+s} = q^{2s}q^{2m+1} + q^{-2s}q^{-(2m+1)}$. All terms are nonnegative and $q^{-2s} \le 1 \le q^{2s}$, so the first term is at most $q^{2s}M_m$ and the second at most $q^{-(2m+1)} \le M_m \le q^{2s}M_m$.
