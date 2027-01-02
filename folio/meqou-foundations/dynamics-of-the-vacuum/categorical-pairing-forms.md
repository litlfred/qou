Let $P \colon X \to X$ and $Q \colon Y \to Y$ be processes in an additive ribbon category, and let $T_{X,Y} = \beta_{Y,X} \circ \beta_{X,Y}$ be the [meeting](#def:categorical-time) of the two objects. The [pairing](#def:categorical-pairing) $\langle P \mid Q \rangle$ satisfies:

1. **One meeting.** It is the [interaction](#def:categorical-interaction) of $P$ with $Q$ over one meeting, $\langle P \mid Q \rangle = \langle P \mid Q \rangle_1$. In particular it does not depend on the biproduct on which $D_\beta$ is written.
2. **Partial trace, in either order.** With $\operatorname{ptr}_Y$ the closing of the strand $Y$ by $\mathrm{cup}_Y$ and $\mathrm{cap}_Y$,
   $$
     \langle P \mid Q \rangle = \operatorname{ptr}_Y\bigl( (\mathrm{id}_X \otimes Q) \circ (P \otimes \mathrm{id}_Y) \circ T_{X,Y} \bigr) = \operatorname{ptr}_Y\bigl( (P \otimes \mathrm{id}_Y) \circ (\mathrm{id}_X \otimes Q) \circ T_{X,Y} \bigr) .
   $$
3. **Operator on the particle.** $\langle P \mid Q \rangle = P \circ \langle \mathrm{id}_X \mid Q \rangle = \langle \mathrm{id}_X \mid Q \rangle \circ P$.
4. **Twist form.** The pair turns once and each particle turns back once:
   $$
     \langle P \mid Q \rangle = \operatorname{ptr}_Y\bigl( (P \circ \theta_X^{-1} \otimes Q \circ \theta_Y^{-1}) \circ \theta_{X \otimes Y} \bigr) .
   $$
5. **Reading.** $\operatorname{tr} \langle P \mid Q \rangle = \operatorname{tr}\bigl( (P \otimes Q) \circ T_{X,Y} \bigr) = \operatorname{tr} \langle Q \mid P \rangle$.
