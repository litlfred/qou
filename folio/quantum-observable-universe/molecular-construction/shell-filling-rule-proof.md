The statement has two parts of different status. The first part defines the ground-state configuration as the $\Phi_1$-minimising assignment of the $Z$ electrons and identifies the dual of that minimisation; this is linear-programming duality established directly by linear-programming duality. The second part, that the minimiser reproduces the aufbau order, depends on the actual site costs $\Phi_1^{(s)}$ and penalties $G_{n,s}$, which are not computed here; the exact site-cost hypotheses are stated explicitly.

**The primal program.** Let $x_s \ge 0$ be the occupation of site $s$. The assignment problem minimises the total cost $\sum_s \Phi_1^{(s)} x_s$ subject to two kinds of linear constraints: one electron-count row $\sum_s x_s = Z$, and for each shell $n$ a penalty row $\sum_s G_{n,s}\, x_s = 0$. The occupations are further limited by the [shell capacity](#def:electron-shell-braid-capacity) $2n^2$ of [Shell capacity $2n^2$ as the self-square of the angular $q$-dimension](#prop:shell-capacity-self-square), which bounds how many electrons a level can take.

**Where the dual comes from.** Attach a multiplier $y_0$ to the count row and a multiplier $y_n$ to each penalty row; in the statement's notation $y_{n,s}$ is the multiplier of row $n$ as it enters the constraint of site $s$. Suppose the multipliers satisfy, at every site,
$$
  y_0 + \sum_n G_{n,s}\, y_n \;\le\; \Phi_1^{(s)} .
$$
Then for every feasible occupation $x \ge 0$,
$$
  \sum_s \Phi_1^{(s)} x_s \;\ge\; \sum_s \Bigl(y_0 + \sum_n G_{n,s} y_n\Bigr) x_s
  \;=\; y_0 \sum_s x_s + \sum_n y_n \sum_s G_{n,s} x_s \;=\; Z\, y_0 ,
$$
because $x_s \ge 0$ preserves each site inequality, the count row gives $\sum_s x_s = Z$, and every penalty row has right-hand side $0$. So each admissible $y$ certifies the lower bound $Z y_0$ on the total $\Phi_1$. The best such certificate is the program $\max Z y_0$ under the site inequalities, which is the dual displayed in the statement. The penalty multipliers constrain the dual without entering its objective, precisely because their rows have zero right-hand side.

**Strong duality.** The site set is finite, so the primal is a finite linear program. When it has an optimum $x^*$, linear-programming strong duality \cite{bertsimas1997} provides a dual optimum $y^*$ with no gap:
$$
  \sum_s \Phi_1^{(s)} x^*_s \;=\; Z\, y_0^* .
$$
Complementary slackness explains what the optimum looks like. A site with $x^*_s > 0$ satisfies its inequality with equality, $\Phi_1^{(s)} = y_0^* + \sum_n G_{n,s} y_n^*$, and a site whose penalised cost lies strictly above the level $y_0^*$ stays empty. The multiplier $y_0^*$ is the marginal $\Phi_1$ cost of one more electron, and the optimum fills sites from the cheapest penalised cost up to that level.

**What the aufbau reading assumes.** The fill-to-a-level structure is the shape of the aufbau principle. Two further claims turn it into the familiar rules: that every inner shell $n < n_{\mathrm{val}}$ is full before the valence shell is occupied, and that within the valence shell the optimum maximises the number of singly occupied sites (Hund's rule). Each is a comparison of particular values of $\Phi_1^{(s)}$ and $G_{n,s}$, and neither is derived here. In the model they enter as hypotheses on the occupation and on the valence configurations, and the order in which shells fill (the Madelung order) is an open derivation target. The statement's last sentence names exactly these two hypotheses, so the aufbau and Hund forms of the minimiser are assumed, not derived. $\qquad\blacksquare$
