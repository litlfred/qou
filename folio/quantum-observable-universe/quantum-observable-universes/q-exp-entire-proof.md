The series converges everywhere because the denominators grow faster than any geometric sequence: $[n]_q!$ is a product of $q$-integers, each at least a power of $q$, so the terms shrink like $|x|^n q^{-n(n-1)/2}$. The ratio test turns this into a proof.

*Lower bound on $q$-integers.* For $q > 1$ every term of the balanced expansion $[n+1]_q = q^{n} + q^{n-2} + \cdots + q^{-n}$ is positive, so dropping all terms but the first gives $[n+1]_q \geq q^{n}$. In particular every $[k]_q$ is positive, and so is $[n]_q!$, which means every term of the series is defined.

*Ratio of consecutive terms.* For $x \neq 0$ the ratio of the $(n+1)$-st term to the $n$-th is
$$
  \frac{|x|^{n+1}/[n+1]_q!}{|x|^{n}/[n]_q!} = \frac{|x|}{[n+1]_q} \leq |x|\,q^{-n}.
$$
Since $q > 1$, $q^{-n} \to 0$, so for each fixed $x$ the ratio is below $\tfrac12$ from some index $N$ on. Beyond $N$ the terms are dominated by a geometric series of ratio $\tfrac12$, so the series converges absolutely. As $x$ was arbitrary, the power series has infinite radius of convergence and $\exp_q$ is entire. At $x = 0$ the series is the constant $1$.

The hypothesis $q > 1$ is used only in the lower bound; at $q = 1$ the series is the ordinary exponential, where $[n]_q! = n!$ and the same test applies with ratio $|x|/(n+1)$. The Lean declaration `QOU.QExp.qExpTerm_summable` proves the summability by this ratio argument. $\square$
