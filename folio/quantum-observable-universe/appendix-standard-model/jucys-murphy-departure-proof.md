*Part 1* (`jm_step`). $T(1 + hX)T = T^2 + hTXT = 1 + hT + hTXT$, moving $h$ past $T$ by centrality.

*Part 2* (`jm_departure`) is induction on the list, with $X = 0$ for the empty list and part 1 at each step.

*Part 3* (`jm_leading_symbol`). For $i < m$, conjugating $(i, m)$ by $(m, m{+}1)$ gives $(i, m{+}1)$ (`conj_swap`). Summing over $i < m$ gives $s_m L_m s_m = \sum_{i < m} (i, m{+}1)$, and adding $s_m = (m, m{+}1)$ gives $L_{m+1}$. $\square$
