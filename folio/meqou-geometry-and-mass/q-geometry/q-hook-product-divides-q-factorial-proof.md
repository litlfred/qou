*From (b) to (a).* Let $\Phi_d$ be the cyclotomic polynomial. Then $\{k\}_X = \prod\Phi_d(X)$, with one factor for each divisor $d \ge 2$ of $k$. So the exponent of $\Phi_d$ in $\{1\}_X\cdots\{n\}_X$ is the number of multiples of $d$ among $1, \dots, n$, which is $\lfloor n/d\rfloor$. Its exponent in the product over the boxes is the number of hook lengths divisible by $d$. By (b) the second number is not larger than the first, for every $d \ge 2$.

*Proof of (b).* Use the beads of an abacus. Let $\lambda$ have at most $L$ rows and put $\beta_i = \lambda_i + L - i$ for $i = 1, \dots, L$. These are $L$ different numbers. Let $B$ be their set. Then
$$
  \sum_{\beta\in B}\beta = n + \binom L2 .
$$
The hook lengths in row $i$ are the numbers $\beta_i - g$ with $0 \le g < \beta_i$ and $g \notin B$. So the number of hook lengths divisible by $d$ is the number $w(B)$ of pairs $(\beta, g)$ with
$$
  \beta \in B, \quad g \notin B, \quad 0 \le g < \beta, \quad d \mid \beta - g .
$$

We show that $d\,w(B) + \binom L2 \le \sum_{\beta\in B}\beta$ for every set $B$ of $L$ natural numbers, by induction on the sum. If there is a $\beta \in B$ with $\beta \ge d$ and $\beta - d \notin B$, replace $\beta$ by $\beta - d$. The sum becomes smaller by $d$, and $w$ becomes smaller by $1$: the moved bead loses the gap at $\beta - d$, and a bead above $\beta$ in the same class modulo $d$ loses this gap and gains the gap at $\beta$. So the inequality for the new set gives it for $B$. If there is no such $\beta$, every class modulo $d$ is filled from below without gaps, so $w(B) = 0$. The sum of $L$ different natural numbers is at least $0 + 1 + \dots + (L - 1) = \binom L2$.

With the sum for $\lambda$ we get $d\,w(B) \le n$. $\square$
