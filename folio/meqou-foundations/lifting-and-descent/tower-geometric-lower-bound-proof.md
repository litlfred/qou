The idea is to bound $w_{\mathrm{std}}(k)$ from below by Cauchy–Schwarz, using two facts about the skew counts $g_\lambda = f^{\lambda/(2,1)}$. Their correlation with $f^\lambda$ is known exactly, and their total is at most the number of involutions $I(k)$. Since $I(k)$ grows only like $\sqrt{2^k k!}$ while $\sum_\lambda (f^\lambda)^2 = k!$, the ratio forces $w_{\mathrm{std}}(k)^2 \ge k!/(81\cdot 2^k)$, which is super-exponential. The geometric bound is the last step, trading the factorial for a power of $4$.

Throughout, $k$ is fixed, sums run over $\lambda \vdash k$, $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$, and
$$
  w_{\mathrm{std}}(k) = \frac{1}{k!}\sum_{\lambda} (f^\lambda)^2\, g_\lambda .
$$
The skew count $g_\lambda$ is the number of standard fillings of $\lambda/(2,1)$ when $(2,1) \subseteq \lambda$, and $0$ otherwise.

*Vanishing below $3$.* A diagram with fewer than three cells cannot contain the three cells of $(2,1)$. So for $k < 3$ every $g_\lambda$ is $0$, and $w_{\mathrm{std}}(k) = 0$.

*Step 1: the correlation $\sum_\lambda f^\lambda g_\lambda = k!/3$ for $k \ge 3$.* In Young's lattice, write $U$ for the operator sending a diagram to the sum of the diagrams obtained by adding one cell, and $D$ for removing one cell. Then $DU - UD = I$: for two different diagrams, adding a cell of one kind and removing another can be done in either order, and a diagram has one more cell that can be added than cells that can be removed. So $D U^{m+1}\varnothing = (m+1)\,U^m\varnothing$. Since $U^m\varnothing = \sum_{\mu \vdash m} f^\mu \mu$, comparing coefficients of $\mu$ gives the up-operator identity
$$
  \sum_{\rho \succ \mu} f^\rho = (m+1)\, f^\mu \qquad (\mu \vdash m),
$$
where $\rho \succ \mu$ means that $\rho$ covers $\mu$ in Young's lattice ($\rho$ is $\mu$ with one cell added); this is the calculus of differential posets and dual graded graphs \cite{stanley1988-differential-posets, fomin1994}. Now set $\alpha(\mu) = \sum_{\lambda \vdash k} f^\lambda f^{\lambda/\mu}$. In a standard filling of $\lambda/\mu$, the smallest entry sits in a cell that can be added to $\mu$. This is the skew branching rule $f^{\lambda/\mu} = \sum_{\rho \succ \mu} f^{\lambda/\rho}$, and it gives $\alpha(\mu) = \sum_{\rho \succ \mu} \alpha(\rho)$. Since $\alpha(\lambda) = f^\lambda$ when $|\lambda| = k$, downward induction on $|\mu|$ with the up-operator identity gives $\alpha(\mu) = \frac{k!}{|\mu|!} f^\mu$. At $\mu = (2,1)$, where $f^{(2,1)} = 2$, this is $\alpha((2,1)) = \frac{k!}{6}\cdot 2 = \frac{k!}{3}$.

*Step 2: the total $\sum_\lambda g_\lambda \le I(k)$.* Given a standard filling of $\lambda/(2,1)$, add $3$ to every entry and fill the cells of $(2,1)$ with $1, 2$ in the first row and $3$ in the second. The result is a standard tableau of shape $\lambda$, because every shifted entry exceeds $3$. Distinct fillings give distinct tableaux. So $g_\lambda \le f^\lambda$, and summing gives $\sum_\lambda g_\lambda \le \sum_\lambda f^\lambda$. This last sum is the number $I(k)$ of involutions of $S_k$. To see it, let $J(m) = \sum_{\lambda \vdash m} f^\lambda$, the sum of the coefficients of $U^m \varnothing$. Every diagram has one more addable than removable cell, so for any combination $x$ of diagrams the coefficients of $Ux$ add up to those of $x$ plus those of $Dx$. For $x = U^{m+1}\varnothing$, where $Dx = (m+1)\,U^m\varnothing$, this reads $J(m+2) = J(m+1) + (m+1)\,J(m)$. The involutions satisfy the same recursion, by whether $m+2$ is fixed or paired with one of the other $m+1$ points, and $J(0) = J(1) = 1 = I(0) = I(1)$.

*Step 3: Cauchy–Schwarz.* Since $g_\lambda \ge 0$, Cauchy–Schwarz with weights $g_\lambda$ gives $\bigl(\sum f^\lambda g_\lambda\bigr)^2 \le \bigl(\sum (f^\lambda)^2 g_\lambda\bigr)\bigl(\sum g_\lambda\bigr)$. By Steps 1 and 2 this reads $(k!/3)^2 \le k!\, w_{\mathrm{std}}(k)\, I(k)$, that is
$$
  w_{\mathrm{std}}(k) \ge \frac{k!}{9\, I(k)} .
$$

*Step 4: $I(k)^2 \le 2^k k!$.* The involution numbers satisfy $I(0) = I(1) = 1$ and $I(n+2) = I(n+1) + (n+1)\,I(n)$, as seen in Step 2. The bound holds for $n = 0, 1$. For the inductive step, use $(a+b)^2 \le 2a^2 + 2b^2$ and the hypotheses:
$$
  I(n+2)^2 \le 2\cdot 2^{n+1}(n+1)! + 2(n+1)^2\, 2^n n! = 2^{n+1}(n+1)!\,(n+3) \le 2^{n+2}(n+2)! .
$$
The last inequality is $n + 3 \le 2(n+2)$.

*Step 5: the square bound.* Squaring Step 3, which is allowed because both sides are positive, and inserting Step 4 gives
$$
  w_{\mathrm{std}}(k)^2 \ge \frac{(k!)^2}{81\, I(k)^2} \ge \frac{k!}{81\cdot 2^k} \qquad (k \ge 3).
$$

*Step 6: the geometric form.* For $k \ge 3$, $9\cdot 4^k \le 100\cdot k!$. At $k = 3$ this is $576 \le 600$. Passing from $k$ to $k+1$ multiplies the left side by $4$ and the right side by $k + 1 \ge 4$. Hence $k!/(81\cdot 2^k) \ge 9\cdot 4^k/(8100\cdot 2^k) = 2^k/900$, and Step 5 gives $w_{\mathrm{std}}(k)^2 \ge \bigl(\tfrac{1}{30}(\sqrt 2)^k\bigr)^2$. Both quantities are non-negative, so $w_{\mathrm{std}}(k) \ge \tfrac{1}{30}(\sqrt 2)^k$ for $k \ge 3$. The same argument gives $\tfrac{1}{30} r^k \le w_{\mathrm{std}}(k)$ for any $0 \le r$ with $r^2 \le 2$, such as the rational ratio $r = 7/5$. ∎
