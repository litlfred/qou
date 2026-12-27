*Part 1* (`diag_const`, `offdiag_zero`, `eq_smul_trace`). $E_{ij}E_{ji} = E_{ii}$ and $E_{ji}E_{ij} = E_{jj}$, so traciality gives $\tau(E_{ii}) = \tau(E_{jj})$. For $i \ne j$, $E_{ij} = E_{ii}E_{ij}$ while $E_{ij}E_{ii} = 0$, so $\tau(E_{ij}) = 0$. Expanding $A = \sum A_{ij}E_{ij}$ by linearity leaves $\sum_i A_{ii}\,\tau(E_{i_0 i_0})$.

*Part 2* (`tracial_state_eq`). By part 1, $1 = \tau(1) = c\cdot\# n = c\,u$, so $c = u^{-1}$.

*Part 3* (`perState_difference`). Apply part 2 to $\tau_n$ and $\tau_p$ and use linearity in the scalar $k$.
