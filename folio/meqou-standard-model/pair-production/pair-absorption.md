Let $\mathbf{C}$ be a ribbon category, let $\mathrm{cap}_X$ be the cap that closes a strand on its right, and let $\operatorname{tr}$ be the [categorical trace](#meqou-foundations:def:categorical-trace) it defines. Let $P, Q, S \colon X \to X$. A process $S$ on the strand of the [pair produced](#def:categorical-pair-production) by $P$ and $Q$, followed by the cap, gives

$$
  \mathrm{cap}_X \circ (S \otimes \mathrm{id}_{X^{*}}) \circ \Pi(P, Q) \;=\; \operatorname{tr}(S \circ P \circ Q),
$$

and the trace does not depend on where the closed strand is cut:

$$
  \operatorname{tr}(S \circ P \circ Q) = \operatorname{tr}(Q \circ S \circ P) = \operatorname{tr}(P \circ Q \circ S) .
$$
