A state count modelled on the horizon count of loop quantum gravity has an algebraic form, in which the entropy density is the pole of a partition function.

Let $q > 1$. A puncture of the horizon carries a non-trivial representation $V_j$ of $\mathrm{SU}_q(2)$, of spin $j \in \{\tfrac12, 1, \tfrac32, \dots\}$. Put
$$
  Z_1(s) = \sum_{j} [2j+1]_q\, e^{-s\,c_j}, \qquad c_j = [j]_q\,[j+1]_q ,
$$
where $[x]_q = (q^{x} - q^{-x})/(q - q^{-1})$ and $c_j$ is the value of the quantum Casimir on $V_j$.

1. There is exactly one $s_\star > 0$ with $Z_1(s_\star) = 1$.
2. The generating function $\sum_{n \ge 0} Z_1(s)^n$ of states with $n$ punctures converges to $(1 - Z_1(s))^{-1}$ for $s > s_\star$, and diverges for $0 < s \le s_\star$.
3. For integers $w_1, \dots, w_m$, the action of the circle on $m$ punctures by $z \mapsto z^{w_1} \cdots z^{w_m}$ is trivial if and only if $w_1 + \dots + w_m = 0$.

**Reading (not part of the statement).** Item 2 reads $s_\star$ as the entropy per unit of Casimir weight. Item 3 is the $U(1)$ Gauss constraint of a closed horizon: the closed link evaluates to a morphism $\emptystrand \to \emptystrand$. Matching to the law $S = A/4\ell_p^2$ then *defines* a parameter $\gamma(q) = s_\star(q)/2\pi$. Fixing the Barbero--Immirzi parameter by this match is the procedure of \cite[\S1]{domagala-lewandowski-2004}.

**Scope.** The sum is modelled on the state count of \cite{domagala-lewandowski-2004}, solved in \cite{meissner2004}, with two differences. A puncture of spin $j$ is counted here with the weight $[2j+1]_q$, which tends to $2j+1$ as $q \to 1$, while the cited count has the weight $2$ for every spin. The exponent here is the Casimir value, which tends to $j(j+1)$, while in loop quantum gravity the area of a puncture is proportional to $\sqrt{j(j+1)}$. So the limit of $\gamma(q)$ as $q \to 1$ is not the value of the cited papers, and nothing here derives the Barbero--Immirzi parameter or the entropy of a black hole.
