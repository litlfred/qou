**Scope.** The norm bound on the level-$n$ operators is a hypothesis of the statement and is used as such; nothing else is assumed.

**Idea.** A trace on a $d_q$-dimensional space is a sum of $d_q$ eigenvalues, and no eigenvalue of an operator can be larger in modulus than its operator norm. So a trace is controlled by dimension times norm. The residual $\Delta^{(n)}$ is a difference of two such traces, and the hypothesis bounds both norms by the same level-$0$ quantity, so the bound on $\Delta^{(n)}$ does not see the level $n$ at all.

**Step 1 — a trace is bounded by dimension times norm.** Let $x$ be an operator on the $d_q$-dimensional Hilbert space $W$. By Schur triangularisation there is an orthonormal basis of $W$ in which $x$ is upper triangular, with its eigenvalues $\lambda_1, \ldots, \lambda_{d_q}$ (with multiplicity) on the diagonal, so $\mathrm{Tr}_W(x) = \sum_i \lambda_i$. For an eigenvalue $\lambda$ with unit eigenvector $\psi$, $|\lambda| = \|x\psi\| \le \|x\|_{\mathrm{op}}$. Hence
$$
  |\mathrm{Tr}_W(x)| \;\le\; \sum_{i=1}^{d_q} |\lambda_i| \;\le\; d_q\,\|x\|_{\mathrm{op}} .
$$
Equivalently, without eigenvalues: in any orthonormal basis $e_1, \ldots, e_{d_q}$ of $W$, $\mathrm{Tr}_W(x) = \sum_i \langle e_i, x e_i\rangle$ and $|\langle e_i, x e_i\rangle| \le \|x e_i\| \le \|x\|_{\mathrm{op}}$. This is the form checked in Lean.

**Step 2 — the residual.** Step 1 applies to each of the two level-$n$ masses, and the hypothesis bounds the two norms that appear. By the triangle inequality,
$$
  |\Delta^{(n)}(\varrho)|
  \;\le\; \bigl|\mathrm{Tr}_W\bigl(x^{(n)}_{\mathrm{free}}\bigr)\bigr| + \bigl|\mathrm{Tr}_W\bigl(x^{(n)}_{\mathrm{atom}}\bigr)\bigr|
  \;\le\; d_q\,\bigl\|x^{(n)}_{\mathrm{free}}\bigr\|_{\mathrm{op}} + d_q\,\bigl\|x^{(n)}_{\mathrm{atom}}\bigr\|_{\mathrm{op}}
  \;\le\; 2\,d_q\,\|\rho(\beta)\|_{\mathrm{op}} .
$$
The right-hand side involves only the level-$0$ data $d_q$ and $\|\rho(\beta)\|_{\mathrm{op}}$, so it is the same for every $n \ge 1$, and it is $\Delta_{\max}(\varrho)$. This is the uniform bound that the [jet-tower convergence](#prop:jet-tower-convergence) takes as its hypothesis. ∎
