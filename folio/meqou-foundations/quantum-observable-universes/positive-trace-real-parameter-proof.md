The idea is to test positivity on one projector for each number of strands. Its trace is a quantum integer divided by a power of $\delta$. These numbers can all be positive only if $\delta^2 \geq 4$, and then $q$ is real.

**The test elements.** Write $[k] = q^{k-1} + q^{k-3} + \cdots + q^{1-k}$ and
$$
  t_k = \frac{[k+1]}{\delta^{k}} .
$$
All $t_k$ are real. From $[k+2] = \delta\,[k+1] - [k]$ we get $t_0 = t_1 = 1$ and
$$
  t_{k+1} = t_k - \delta^{-2}\, t_{k-1} .
$$
As long as $[1], \dots, [k]$ are units, there is a Jones–Wenzl projector $p_k$ on $k$ strands. It is idempotent, all $e_i$ annihilate it, and it is $1$ plus a combination of nonempty products of the $e_i$. In particular $p_k \neq 0$. Since $p_k^*$ also is $1$ plus such a combination, $p_k^* p_k = p_k$. The recursion for the projectors and the Markov property give $\mathrm{tr}(p_k) = t_k$. So
$$
  \mathrm{tr}(p_k^* p_k) = t_k .
$$

**Two cases.** Let $\mathrm{tr}$ be positive. Suppose first that some $t_k$ is not positive, and take the first such $k$. Then $k \geq 2$, and $[1], \dots, [k]$ are units because $t_0, \dots, t_{k-1}$ are positive. So $p_k$ exists, and positivity gives $t_k \geq 0$, hence $t_k = 0$. Therefore $[k+1] = 0$ and $\mathrm{tr}(p_k^* p_k) = 0$ with $p_k \neq 0$. From $(q - q^{-1})[k+1] = q^{k+1} - q^{-k-1}$ we get $q^{2(k+1)} = 1$. This is the second case of item 1, with $k + 1$ in place of $k$.

**If all $t_k$ are positive, then $\delta^2 \geq 4$.** Suppose instead that $\eta = 4\delta^{-2} - 1 > 0$. We show that the ratio of neighbours falls by a fixed amount in each step:
$$
  4\,t_{k+1} \leq (4 - k\eta)\, t_k .
$$
For $k = 0$ this is an equality. Assume it for $k$ and put $e = 4 - k\eta$. Then $e > 0$, because $t_k$ and $t_{k+1}$ are positive. The recursion gives $4\,t_{k+2} = 4\,t_{k+1} - (1 + \eta)\,t_k$, so the claim for $k + 1$ is $(4 - e + \eta)\,t_{k+1} \leq (1 + \eta)\,t_k$. By the assumption it is enough that $(4 - e + \eta)\,e \leq 4(1 + \eta)$. This holds because $(4 - e)\,e \leq 4$ and $e \leq 4$. Now choose $k$ with $k\eta \geq 4$, which exists because $F$ is Archimedean. Then $t_{k+1} \leq 0$, a contradiction.

**If $\delta^2 \geq 4$, then $q$ is real.** Put $u = q - q^{-1}$. Then $u^2 = \delta^2 - 4$ is real and $\geq 0$. From $\bar u^2 = u^2$ we get $\bar u = u$ or $\bar u = -u$, since $K$ has no zero divisors. In the second case $-u^2 = \bar u u \geq 0$, so $u^2 = 0$ and $u = 0$. In both cases $u$ is real, and so is $2q = \delta + u$. Hence $q$ is real. This proves item 1. If $\mathrm{tr}$ is strictly positive, the second case of item 1 cannot occur, so $q$ is real.

**The converse.** Let $q$ be real. We need one strictly positive trace. The algebra $\mathrm{TL}_n(q)$ acts on the free module with basis the sequences $\tau \in \{0, 1\}^n$. The generator $e_i$ acts on the places $i$ and $i + 1$. It is zero on the pairs $00$ and $11$, and on the pairs $01$, $10$ it has the matrix
$$
  \begin{pmatrix} q & -1 \\ -1 & q^{-1} \end{pmatrix} .
$$
Give the sequence $\tau$ the weight $w(\tau)$ that is the product over its places of $q$ for each $0$ and $q^{-1}$ for each $1$. Then $\mathrm{tr}(x) = \delta^{-n} \sum_\tau w(\tau)\, x_{\tau\tau}$ is a normalised trace with the Markov property, where $x_{\sigma\tau}$ are the matrix entries of $x$.

The matrices of the generators are symmetric with real entries. So the matrix of $x^*$ is the conjugate transpose of the matrix of $x$, and
$$
  \mathrm{tr}(x^* x) = \sum_{\tau} \delta^{-n} w(\tau) \sum_{\sigma} \overline{x_{\sigma\tau}}\, x_{\sigma\tau} .
$$
The number $\delta^{-n} w(\tau)$ is a product of factors $\delta^{-1} q = q^2/(q^2 + 1)$ and $\delta^{-1} q^{-1} = 1/(q^2 + 1)$. Both are positive for real $q$ of either sign. So the trace is positive.

It remains to exclude $\mathrm{tr}(x^* x) = 0$ for $x \neq 0$. By the Cauchy–Schwarz inequality, also named after Bunyakovsky, who proved it for integrals in 1859 \cite{bunyakovsky1859}, such an $x$ satisfies $\mathrm{tr}(x y) = 0$ for all $y$. The trace form has no such $x \neq 0$ if all quantum integers $[k]$ are units. To see that they are, note that $\delta^2 - 4 = (q - q^{-1})^2 \geq 0$. If $t_k \leq 2\,t_{k+1}$ and $t_k > 0$, then
$$
  t_{k+2} = t_{k+1} - \delta^{-2}\, t_k \geq t_{k+1} - \tfrac14\, t_k \geq \tfrac12\, t_{k+1} .
$$
So by induction each $t_{k+1}$ is at least half of $t_k$. All $t_k$ are positive, hence units, and so are all $[k]$. This proves item 2. $\square$
