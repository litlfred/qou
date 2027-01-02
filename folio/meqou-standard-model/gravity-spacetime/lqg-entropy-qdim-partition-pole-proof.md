The function $Z_1$ falls steadily from large values to small ones, so it takes the value $1$ exactly once. The geometric series does the rest.

*Item 1.* For $q > 1$ the weights $[2j+1]_q$ and the exponents $c_j$ are positive. The weights grow like a fixed power of $q^{j}$, while $c_j$ grows at least quadratically in $j$, so the sum converges for every $s > 0$, uniformly on each half-line $s \ge s_0 > 0$. Hence $Z_1$ is continuous. Each term decreases strictly in $s$, and so does $Z_1$.

For small $s$ the first term alone, $[2]_q\,e^{-s c_{1/2}}$, exceeds $1$, because $[2]_q > 2$. For large $s$ every term is small, and the comparison with a geometric series gives $Z_1(s) < 1$. By the intermediate value theorem $Z_1$ takes the value $1$, and by strict monotonicity only once.

*Item 2.* The series $\sum_n Z_1(s)^n$ is geometric with a non-negative ratio. For $s > s_\star$ the ratio is less than $Z_1(s_\star) = 1$, so the sum is $(1 - Z_1(s))^{-1}$. For $0 < s \le s_\star$ the ratio is at least $1$, and the series diverges.

*Item 3.* The product of the characters is $z \mapsto z^{w}$ with $w = w_1 + \dots + w_m$. If $w = 0$ this is trivial. If $w \ne 0$, the point $z = e^{i\pi/(2w)}$ of the circle is sent to $i \ne 1$. $\square$
