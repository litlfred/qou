The idea is a race between two growth rates. Under a linear rule $k(A) = A$, the [tower lower bound](#prop:tower-geometric-lower-bound) places the weight above the geometric sequence $c\,r^{A}$, and extensive binding places it below the straight line $M\cdot A$. A geometric sequence with ratio $r > 1$ eventually overtakes every straight line, so the two bounds cannot both hold for all $A$. Everything after this is making "eventually overtakes" explicit, and then reading off what the same squeeze says about other level rules.

Throughout, $r = \sqrt 2$ and $c = 1/30$, so $r > 1$ and $c > 0$. The tower bound, which is proved, says $c\,r^{k} \le w(k)$ for every $k \ge 3$. Only the facts $r > 1$, $c > 0$ and the threshold $k \ge 3$ are used. The specific values of $r$ and $c$ play no role.

**Step 1: the two bounds squeeze together.** Suppose $w(A) \le M\cdot A$ for every $A \ge 1$. For $A \ge 3$ both the tower bound and extensivity apply at the same index, and chaining them gives
$$
c\,r^{A} \;\le\; w(A) \;\le\; M\cdot A \qquad (A \ge 3). \tag{1}
$$

**Step 2: a geometric sequence beats every line.** It suffices to find one $A \ge 3$ at which (1) fails. Write $r = 1 + d$ with $d > 0$, and put $K = |M|/c \ge 0$. Bernoulli's inequality gives $r^{n} \ge 1 + nd > nd$ for every $n \ge 1$. Squaring, $r^{2n} > n^{2}d^{2}$. Choose an integer $n \ge 2$ with $n > 2K/d^{2}$, which exists because $\mathbb{R}$ is Archimedean, and set $A = 2n \ge 4$. Then $n d^{2} > 2K$, so $n^{2}d^{2} > 2Kn = KA$. Combining the two inequalities,
$$
c\,r^{A} \;>\; c\,n^{2}d^{2} \;>\; cKA \;=\; |M|\,A \;\ge\; M\cdot A,
$$
which contradicts (1) at this $A$. So extensive binding is incompatible with the tower bound. In other words, the hypothesis "$w(A) \le M\cdot A$ for all $A \ge 1$" leads to a contradiction, as claimed. The Archimedean property is genuinely used: over a non-Archimedean ordered field a ratio $r = 1 + d$ with $d$ infinitesimal never overtakes the line $2A$ at any natural number $A$.

**Step 3: the bond-count rule, a fortiori.** Let $k(A) = A(A-1)/2$, and suppose instead that $w(k(A)) \le M\cdot A$ for all $A \ge 3$. For $A \ge 3$, $k(A) \ge A \ge 3$. So the tower bound applies at $k(A)$, and since $r > 1$ the power $r^{k}$ increases with $k$. This gives $c\,r^{A} \le c\,r^{k(A)} \le w(k(A)) \le M\cdot A$, which is (1) again, and Step 2 refutes it. The same argument excludes any rule with $k(A) \ge A$ from some point on. No monotonicity of $w$ itself is needed. Monotonicity is used only for the geometric minorant $c\,r^{k}$.

**Step 4: what survives is logarithmic.** Let $k(A)$ be any level rule with $k(A) \ge 3$, and suppose the binding at the selected level is extensive, $w(k(A)) \le M\cdot A$. The same chaining gives $c\,r^{k(A)} \le M\cdot A$. Then $M > 0$, because the left side is positive. Dividing by $c$ and applying the increasing function $\log_r$ gives
$$
k(A) \;\le\; \log_r\!\Bigl(\frac{M}{c}\,A\Bigr) \;=\; \log_r A + \log_r\frac{M}{c}.
$$
So a selected level consistent with extensive binding grows at most logarithmically in $A$. Linear and bond-count rules, which grow faster than every logarithm, are exactly the ones Steps 2 and 3 exclude.

The restriction of extensivity to $A \ge 1$ does no work in the contradiction. Steps 2 and 3 only use $A \ge 3$, where the tower bound applies, and $w(0) = 0$ is never evaluated. ∎
