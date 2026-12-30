Let $R$ be a commutative ring and let $R[[p]]$ be the formal power series in one variable $p$, which stands for $q^{-1}$. The **cone sum** is

$$
  C(p) \;=\; \sum_{\gamma \in \mathbb{N}^2} p^{|\gamma|_1} \;=\; \Bigl(\sum_{a \ge 0} p^a\Bigr)\Bigl(\sum_{b \ge 0} p^b\Bigr) \in R[[p]],
$$

the sum over the invariant cone $\mathbb{N}^2 \subset H_1$ of the [connector's cat-map monodromy](#meqou-empirics:rem:hbar-square-cone-jackson), each class weighted by the horizontal coupling $p^{|\gamma|_1}$. Then:

1. *Counting.* The coefficient of $p^n$ in $C(p)$ is $n + 1$, the number of $\gamma \in \mathbb{N}^2$ with $|\gamma|_1 = n$.
2. *The cone sum is $\hbar_q^{-2}$.* $(1 - p)^2\, C(p) = 1$ in $R[[p]]$.
3. *The cone-sum Bloch mass.* Let $K$ be a commutative ring with a ring map $\varphi \colon R[[p]] \to K$ such that $\varphi(p) = q^{-1}$ for some $q \in K$, and let $E$, $\zeta$, $\iota$ and $m_e$ be as in the [pre-archimedean lepton relation](#prop:muon-lepton-relation-pre-archimedean). Then $\hbar_q = 1 - q^{-1}$ is a unit of $K$, and
$$
  \mu_{\mathrm{cone}} \;=\; \varphi\bigl(C(p)\bigr)\, m_e\, \iota\bigl(2[\zeta]\bigr)
$$
satisfies the pre-archimedean lepton relation $\hbar_q^2\, \mu_{\mathrm{cone}} = m_e\, \iota(2[\zeta])$.
4. *Such a ring exists.* $K = \mathbb{Z}[[p]][p^{-1}]$, formal Laurent series in $q^{-1}$, with $q = p^{-1}$ and $\varphi$ the inclusion, is a nonzero ring with $\varphi(p) = q^{-1}$.

The limit that turns the cone sum into $\hbar_q^{-2}$ is taken in powers of $q^{-1}$, not in the real numbers: the statement needs no archimedean step. So the relation holds for $\mu_{\mathrm{cone}}$ as a theorem. What the proposition does not prove is that the muon's mass is $\mu_{\mathrm{cone}}$, the Bloch class of its connector summed over the connector's cone; that identification is the hypothesis behind the [lepton relation](#meqou-empirics:conj:muon-lepton-relation).
