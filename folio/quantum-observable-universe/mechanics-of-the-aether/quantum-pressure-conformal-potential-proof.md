*(a)* $\kappa_{AB}(a_Bf_B - a_Af_A) = \kappa_{AB}\,a_B(f_B - f_A) + \kappa_{AB}(a_B - a_A)f_A$. Sum over $B$ and multiply by $a_A^{-1}$. The first term gives $(\Delta_wf)_A$ and the second $a_A^{-1}(\Delta a)_A\,f_A = -Q_Af_A$. The last claim holds because $a_A$ is a unit.

*(b)* On one edge,
$$
  (a_Af_A - a_Bf_B)^2 - a_Aa_B(f_A - f_B)^2 = (a_A - a_B)(a_Af_A^2 - a_Bf_B^2) .
$$
Multiply by $\kappa_{AB}$ and sum over all ordered pairs. Exchanging $A$ and $B$ turns the term with $f_B^2$ into the term with $f_A^2$, since $\kappa$ is symmetric. So the sum is $2\sum_{A,B}\kappa_{AB}(a_A - a_B)\,a_Af_A^2 = 2\sum_A a_A\,(-(\Delta a)_A)\,f_A^2 = 2\sum_Aa_A^2Q_Af_A^2$. $\square$
