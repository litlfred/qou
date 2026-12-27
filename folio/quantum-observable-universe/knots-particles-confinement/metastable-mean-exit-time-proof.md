Hitting probabilities and mean hitting times solve first-step equations, uniquely by the maximum principle. With $L = 1 - P$, reversibility is Green's identity $\sum_y \mu f\,(Lg) = \sum_y \mu\, g\,(Lf)$.

Let $h(y)$ be the probability, from $y$, of reaching $x$ before $J$. Then $Lh = 0$ off $\{x\} \cup J$, $(Lh)(x) = e$, $Lw = 1$ off $J$, and $w = h = 0$ on $J$. Green's identity with $f = w$, $g = h$ gives
$$
  \mu(x)\, e\, w(x) = \textstyle\sum_{y} \mu(y)\, h(y) ,
$$
so it suffices to compare $h$ with the indicator of $A(x)$. Two estimates, for $y \in A(m)$, $y \ne m$:

* *$y$ reaches $m$ easily.* The probability of first meeting $M$ at $m$ is the largest of $|M|$ probabilities summing to $1$, so at least $1/|M|$. If $y \notin M$, $M$ is met before a return to $y$ with probability at least $b$; if $y \in M$, a return to $y$ already counts as a failure, so $1/|M| \ge b/|M|$ suffices. So $y$ reaches $m$ before returning and before the rest of $M$ with probability $p \ge b/|M|$.
* *$y$ rarely goes the other way.* For $K \subseteq \Gamma$, $\mu(y)\, p\, \mathbb{P}^y[K \text{ before } m] \le \mu(m)\, e_K(m)$, by the maximum principle and Green's identity exchanging $y$ and $m$.

Inside $A(x)$, take $m = x$, $K = J$: $b\,\mu(y)(1 - h(y)) \le |M|\,\mu(x)\,e \le |M|\,\alpha\,\mu(x)$. Summing, $b \sum_{A(x)} \mu(1 - h) \le |M|\,|\Gamma|\,\alpha\,\mu(x)$.

Outside $A(x)$, choose $m \ne x$ with $y \in A(m)$. By the maximum principle $h(y) \le \mathbb{P}^y[x \text{ before } m] + h(m)$. With $K = \{x\}$ and $\mu(m)\, e_{\{x\}}(m) = \mu(x)\, e_{\{m\}}(x)$, the first term gives $b\,\mu(y)\,\mathbb{P}^y[x \text{ before } m] \le |M|\,\alpha\,\mu(x)$. For the second, $h(m) = 0$ if $m \in J$; otherwise Green's identity gives $\mu(m)\, e_J(m)\, h(m) \le \mu(x)\, e \le \delta\,\mu(x)\, e_J(m)$, so $\mu(m) h(m) \le \delta\,\mu(x)$. Since $\mu(A(m)) \le c\,\mu(m)$ and there are fewer than $|M|$ points $m$, $b \sum_{y \notin A(x)} \mu h \le |M|(|\Gamma|\alpha + b c \delta)\mu(x)$.

Finally $\sum_y \mu h - \mu(A(x))$ is the sum of $\mu h$ outside $A(x)$ minus that of $\mu(1 - h)$ inside; both are non-negative and bounded as above.
