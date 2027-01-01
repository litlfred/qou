**Scope.** Everything is proved from the refinement balance, which the proposition takes as a hypothesis. Whether a given atom satisfies the balance is not decided here.

The idea is that the balance is a linear equation in the single unknown $\rho_K - \rho_K^{\mathrm{LO}}$, with coefficient $t := |\mathrm{tr}_M(\mathcal{B}_K)|$. The three conclusions are the three cases of solving $t\,x = S$: divide when $t \neq 0$, set $S = 0$ to get the trivial solution, and read off the constraint $S = 0$ when $t = 0$. The work lies in keeping the balance division-free. A quotient form would hide the case $t = 0$ inside a division that does not exist.

Write
$$
S \;:=\; \sum_{\lambda \in \Lambda} y_\lambda(q)\,\chi^\lambda(\mathcal{B}_K)\,\Delta_\lambda(K)
$$
for the Wedderburn correction sum. Its weights $y_\lambda\chi^\lambda(\mathcal{B}_K)$ are the per-block Markov-trace contributions supplied by the [closed form of the Wenzl weights](#meqou-foundations:prop:wenzl-markov-trace-weights). Nothing below uses their particular values, only the fact that $S$ is a finite sum over the fixed list $\Lambda$. The hypothesis reads $(\rho_K - \rho_K^{\mathrm{LO}})\,t = S$, and $t \ge 0$ because it is an absolute value.

**Quotient form.** Suppose $t > 0$. Then $t$ is invertible in $\mathbb{R}$, and multiplying the balance by $t^{-1}$ gives $\rho_K - \rho_K^{\mathrm{LO}} = S/t$. Adding $\rho_K^{\mathrm{LO}}$ to both sides gives the displayed decomposition. Because $t \ge 0$, the condition $t > 0$ is the same as $t \neq 0$.

**Collapse at leading order.** Suppose $\Delta_\lambda(K) = 0$ for every $\lambda \in \Lambda$. Then every summand of $S$ has a zero factor, so $S = 0$. This follows by induction along the list $\Lambda$: the empty sum is $0$, and adding a zero summand keeps it $0$. With $t > 0$ the quotient form becomes $\rho_K - \rho_K^{\mathrm{LO}} = 0/t = 0$, that is, $\rho_K = \rho_K^{\mathrm{LO}}$. In words, the leading-order constituent density is exactly the truncation of the refinement at which every Wedderburn block binds nothing.

**Degenerate anchor.** Suppose $t = 0$. Then the left side of the balance is $(\rho_K - \rho_K^{\mathrm{LO}})\cdot 0 = 0$, so the balance says $S = 0$. It says nothing else: every value of $\rho_K$ satisfies $(\rho_K - \rho_K^{\mathrm{LO}})\cdot 0 = 0$. So at a zero of the Markov trace the hypothesis constrains the corrections and leaves the density free. This is why the balance must be stated before dividing.

**Why $\Lambda$ is fixed with the atom.** Suppose instead that the identity $\rho_K - \rho_K^{\mathrm{LO}} = S_\Lambda/t$ were required for every list $\Lambda$ and every choice of data. Take $t = 1$, $\rho_K = \rho_K^{\mathrm{LO}} = 0$, and all weights and corrections equal to $1$. The empty list gives $0 = 0$, but the one-element list gives $0 = 1$. So the universally quantified form has no models, and anything derived from it would be vacuous. With $\Lambda$ and the corrections fixed as part of the atom's data, the balance is a single satisfiable equation, and the conclusions above have content. ∎
