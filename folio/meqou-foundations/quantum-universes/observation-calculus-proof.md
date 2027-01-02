An observation differs from an interaction only in where the process $P$ is drawn: before the cup, or on the particle strand between the cup and the cap. Once these are seen to be the same diagram, everything follows from the [calculus of interactions](#prop:categorical-interaction-calculus). Its main point is that the action $\varphi_X^{(n)} = \langle \mathrm{id}_X \mid \varphi \rangle_n$ of a probe is natural in $X$, so it passes through every process on $X$.

*Item 1.* The cup touches only the probe strand, so $P$ slides up past it. The meetings are natural, so $P$ slides past $M_{X,Y}^{n}$ as well and lands beside $\varphi$. The diagram is now that of $\langle P \mid \varphi \rangle_n$. By item 1 of the calculus of interactions,

$$
  \mathcal{O}_I(P) = \varphi_X^{(n)} \circ P ,
$$

and this form is used below.

*Item 2.* Nothing can be wound round the vacuum: $M_{X, \emptystrand} = \mathrm{id}$. The cup and the cap of $\emptystrand$ are identities too, so no strand is left and $\varphi_X^{(n)} = \mathrm{id}_X$.

*Item 3.* This is item 4 of the calculus of interactions, read through item 1.

*Item 4.* For $\varphi$, this is item 3 of the calculus of interactions: the isomorphism travels round the closed probe strand and cancels its inverse. For $P$, let $e \colon X' \to X$ be an isomorphism. By naturality $\varphi_{X'}^{(n)} \circ e^{-1} \circ P \circ e = e^{-1} \circ (\varphi_X^{(n)} \circ P) \circ e$, and the trace is cyclic, so the reading does not change.

*Item 5.* Let $\psi$ be the process of $J$ and $m$ its number of meetings. The two sides are $\varphi_X^{(n)} \circ \psi_X^{(m)} \circ P$ and $\psi_X^{(m)} \circ \varphi_X^{(n)} \circ P$. They agree because $\varphi_X^{(n)}$ passes through every process on $X$, and $\psi_X^{(m)}$ is one.

*Item 6.* Let $X = A \otimes X' \otimes B$. The observation at $X'$ acts by $\mathrm{id}_A \otimes \psi_{X'}^{(m)} \otimes \mathrm{id}_B$. This is a process on $X$, so $\varphi_X^{(n)}$ passes through it for the same reason. If two parts have no common strand, the two actions sit side by side in a tensor product, and the interchange law lets either be drawn first. $\square$
