The statement is linear-programming duality for the electron-assignment problem, read at its optimum. The dual arises by pricing each constraint row of the primal, weak duality says every admissible price certifies a lower bound on the total $\Phi_1$, strong duality closes the gap at the optimum, and complementary slackness then forces the optimum to fill sites up to the dual level.

**The primal program.** As in the statement, the model takes real occupations $x_s \ge 0$ of the sites $s$ and minimises the total cost $\sum_s \Phi_1^{(s)} x_s$ subject to two kinds of linear constraints: one electron-count row $\sum_s x_s = Z$, and for each shell $n$ a penalty row $\sum_s G_{n,s}\, x_s = 0$.

**Where the dual comes from.** Attach a multiplier $y_0$ to the count row and a multiplier $y_n$ to each penalty row. Suppose the multipliers satisfy, at every site,
$$
  y_0 + \sum_n G_{n,s}\, y_n \;\le\; \Phi_1^{(s)} .
$$
Then for every feasible occupation $x \ge 0$,
$$
  \sum_s \Phi_1^{(s)} x_s \;\ge\; \sum_s \Bigl(y_0 + \sum_n G_{n,s} y_n\Bigr) x_s
  \;=\; y_0 \sum_s x_s + \sum_n y_n \sum_s G_{n,s} x_s \;=\; Z\, y_0 ,
$$
because $x_s \ge 0$ preserves each site inequality, the count row gives $\sum_s x_s = Z$, and every penalty row has right-hand side $0$. So each admissible $y$ certifies the lower bound $Z y_0$ on the total $\Phi_1$. The best such certificate is the program $\max Z y_0$ under the site inequalities, which is the dual displayed in the statement. The penalty multipliers constrain the dual without entering its objective, precisely because their rows have zero right-hand side.

**Strong duality.** The site set is finite, so the primal is a finite linear program. When it has an optimum $x^*$, [linear-programming strong duality](#meqou-foundations:thm:lp-duality-ordered-ring) provides a dual optimum $y^*$ with no gap:
$$
  \sum_s \Phi_1^{(s)} x^*_s \;=\; Z\, y_0^* .
$$
Complementary slackness explains what the optimum looks like. Substitute the primal equalities into the dual objective and exchange the two finite sums:
$$
  \sum_s \Bigl(\Phi_1^{(s)} - y_0^* - \sum_n G_{n,s}\, y_n^*\Bigr) x^*_s \;=\; \sum_s \Phi_1^{(s)} x^*_s - Z\, y_0^* \;=\; 0 .
$$
Each summand is a product of two nonnegative numbers, the reduced cost (dual feasibility) and the occupation ($x^* \ge 0$), so a sum of them that vanishes has every summand zero. Hence a site with $x^*_s > 0$ satisfies its inequality with equality, $\Phi_1^{(s)} = y_0^* + \sum_n G_{n,s} y_n^*$, and a site whose cost lies strictly above its penalised level stays empty. The level at site $s$ is $y_0^* + \sum_n G_{n,s}\, y_n^*$: the count multiplier $y_0^*$ shifts it uniformly, the penalty multipliers adjust it site by site, and the optimum fills sites only up to it. Whether this fill order is the aufbau order and obeys Hund's rule depends on the particular values of $\Phi_1^{(s)}$ and $G_{n,s}$, which this proposition does not fix. $\qquad\blacksquare$
