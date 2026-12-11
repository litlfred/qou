**Scope.** This proof shows that the two-row share of $\mathrm{tr}_M(\beta_{{}^4\mathrm{He}})$ is exactly $1$, and so in particular at least $0.80$. It holds at every $q$ with $Q = q^2$ not a root of unity at which the trace is nonzero. The argument rests on Wenzl's identification of the Markov weights with principal specialisations of Schur functions \cite{wenzl1988}, which is cited and not proved here. It does not prove that $\mathrm{tr}_M(\beta_{{}^4\mathrm{He}})$ is nonzero at the aether deformation parameter. That fact, and the ordering of the individual blocks $c_\lambda$ inside the stratum, come only from the numerical evaluation recorded with the statement. If the trace vanished, the ratio would be undefined.

The idea is that nothing about $^4\mathrm{He}$ or its braid word is used. The trace is a weighted sum $\sum_\lambda y_\lambda\,\chi^\lambda_q(\beta)$, and at the canonical Markov parameter every weight $y_\lambda$ with three or more rows is exactly zero. The characters $\chi^\lambda_q(\beta)$ can be anything. Each block outside $\Lambda^2(12)$ is $0 \cdot \chi^\lambda_q(\beta) = 0$, so the trace is the sum over the stratum alone. The proof only has to say why those weights vanish.

**Step 1: the weights as Schur specialisations.** By [the Wenzl bridge](#prop:y-lambda-closed-form-wenzl-bridge), $y_\lambda$ is proportional to $s_\lambda(1, Q, \dots, Q^{r-1})$, with a common normalising denominator. Here $Q = q^2$ and the level $r$ solves $q z = Q^r(1-Q)/(1-Q^r)$. For the canonical parameter $z = q^3/(q^2+1)$, take $r = 2$. Then
$$
\frac{Q^2(1-Q)}{1-Q^2} = \frac{Q^2}{1+Q} = \frac{q^4}{1+q^2} = q\cdot\frac{q^3}{q^2+1},
$$
so the canonical trace sits at level $2$, the $\mathrm{SU}(2)$ level.

**Step 2: vanishing exactly off the stratum.** Write the specialisation in hook–content form:
$$
s_\lambda(1, Q, \dots, Q^{r-1}) = Q^{n(\lambda)}\prod_{x\in\lambda}\frac{1 - Q^{\,r + c(x)}}{1 - Q^{\,h(x)}} ,
$$
where $c(x)$ is the content and $h(x) \ge 1$ the hook length of the box $x$. Because $Q$ is not a root of unity, no denominator vanishes, and a numerator factor vanishes exactly when $c(x) = -r$. If $\lambda$ has at least $r+1$ rows, the first box of row $r+1$ has content $-r$, so $s_\lambda$ is $0$. If $\lambda$ has at most $r$ rows, every content is at least $-(r-1)$, so every factor is nonzero. With $r = 2$, $y_\lambda = 0$ exactly when $\ell(\lambda) \ge 3$, that is, exactly when $\lambda \notin \Lambda^2(12)$ ([two-row stratum](#def:two-row-stratum)). At $n = 3$ this is the statement that the canonical trace kills the antisymmetriser $(1^3)$, which [the three-strand computation](#prop:convention-d-kills-antisymmetriser) derives directly from the Markov conditions without using Wenzl's theorem.

**Step 3: the share.** Split the trace by stratum:
$$
\mathrm{tr}_M(\beta) = \sum_{\lambda\in\Lambda^2(12)} y_\lambda\chi^\lambda_q(\beta) + \sum_{\ell(\lambda)\ge3} y_\lambda\chi^\lambda_q(\beta).
$$
By Step 2 the second sum is a sum of zeros. So the first sum equals $\mathrm{tr}_M(\beta)$, and when $\mathrm{tr}_M(\beta) \neq 0$ the ratio in the statement is $1 \ge 0.80$. The stratum is not trivially everything: $70$ of the $77$ partitions of $12$ have three or more rows and are discarded, while the seven two-row partitions all have nonzero weight by Step 2.

The equality is exact, so the cancellation inside the stratum, with $(11,1)$ and $(8,4)$ entering with the opposite sign, cannot change the ratio. ∎
