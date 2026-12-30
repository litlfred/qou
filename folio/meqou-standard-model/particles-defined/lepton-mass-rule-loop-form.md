Let $E_0$ be a commutative ring, for instance the [vacuum ring](#meqou-foundations:cor:vacuum-ring) $\mathrm{End}(\emptystrand)$, let $d \in E_0$ be the loop, the value $\cap \circ \cup$ of a closed circle, and let $q \in E_0$ be a unit root of $t^2 - d\,t + 1$, as in the [loop-lift proposition](#meqou-foundations:prop:loop-parameter-lift). Put $\hbar_q = 1 - q^{-1}$. Then:

1. *The step is the loop.* $\;q\,\hbar_q^2 = d - 2$.
2. *Units.* $\hbar_q$ is a unit exactly when $d - 2$ is a unit.
3. *The lepton relation in loop form.* With $E$, $\zeta$, $\iota$ and $m_e$ as in the [pre-archimedean lepton relation](#prop:muon-lepton-relation-pre-archimedean), and $q, d, m_e$ acting on $E$ through the structure map, an element $\mu \in E$ satisfies $\hbar_q^2\,\mu = m_e\,\iota(2[\zeta])$ if and only if
$$
  (d - 2)\,\mu \;=\; q\,m_e\,\iota\bigl(2[\zeta]\bigr).
$$
4. *The cone sum in loop form.* If a ring map $\varphi \colon R[[p]] \to E_0$ sends $p$ to $q^{-1}$, the [cone sum](#prop:muon-cone-bloch-mass) $C(p) = \sum_{\gamma \in \mathbb{N}^2} p^{|\gamma|_1}$ satisfies $(d - 2)\,\varphi(C) = q$.

In a category the statement reads with any cup $\cup \colon \emptystrand \to X \otimes Y$ and cap $\cap \colon X \otimes Y \to \emptystrand$: the scalar $\hbar_q^2$ is $q^{-1}\bigl(\cap\circ\cup - 2\bigr)$. At the classical point $q = 1$ the loop is $d = 2$, so $d - 2$ measures how far the loop has moved from its classical value, and $q$ records the chirality that the loop alone cannot see. The rule $\hbar_q^2\,m_x = m_e\,\iota(\beta_x)$ thus needs only the loop, the chirality $q$ and a Bloch class $\beta_x$; the regulator that turns $\iota(\beta_x)$ into a real volume is the only archimedean step, and it is not used here.
