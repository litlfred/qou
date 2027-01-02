Let $\mathbf{C}$ be a ribbon category, let $I = (Y, \varphi, n)$ and $J$ be [intentions](#def:observation) in $\mathbf{C}$, and let $P \colon X \to X$ be a process.

1. An observation is an [interaction](#def:categorical-interaction) cut between its cup and its cap: $\mathcal{O}_I(P) = \langle P \mid \varphi \rangle_n$.
2. The empty intention changes nothing: for $I = (\emptystrand, \mathrm{id}, n)$, $\mathcal{O}_I(P) = P$.
3. With no meeting, the reading is a product: for $I = (Y, \varphi, 0)$, $\operatorname{tr} \mathcal{O}_I(P) = \operatorname{tr}(P)\, \operatorname{tr}(\varphi)$.
4. Conjugating $\varphi$ by an isomorphism $Y' \to Y$ leaves the observation unchanged. Conjugating $P$ by an isomorphism $X' \to X$ leaves the reading unchanged.
5. Two observations of the same whole agree in either order: $\mathcal{O}_I(\mathcal{O}_J(P)) = \mathcal{O}_J(\mathcal{O}_I(P))$.
6. An observation of a whole commutes with an observation at any part of it, and observations at two parts with no common strand commute.

So the order of two observations can matter only when they are made at parts that overlap and neither contains the other.
