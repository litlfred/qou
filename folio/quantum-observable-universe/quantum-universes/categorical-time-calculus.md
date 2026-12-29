Let $\mathbf{C}$ be a balanced braided monoidal category, with [clock](#def:categorical-time) $\theta^{n}$ and meeting time $T$. For all integers $n$ and all objects $X, Y, Z$:

1. every morphism $f \colon X \to Y$ commutes with the clock, $f \circ \theta_X^{n} = \theta_Y^{n} \circ f$;
2. the vacuum has no time: $\theta_{\mathbf{1}}^{n} = \mathrm{id}_{\mathbf{1}}$ and $T_{X, \mathbf{1}} = \mathrm{id}$;
3. the time of a pair is the time of the meetings and of the two parts,

$$
  \theta_{X \otimes Y}^{n} \;=\; T_{X,Y}^{n} \circ (\theta_X^{n} \otimes \theta_Y^{n});
$$

4. the total meeting time of three objects does not depend on which two meet first: up to the associator,

$$
  (T_{X,Y} \otimes \mathrm{id}_Z) \circ T_{X \otimes Y, Z} \;=\; (\mathrm{id}_X \otimes T_{Y,Z}) \circ T_{X, Y \otimes Z};
$$

5. a meeting takes no time, $T_{X,Y} = \mathrm{id}$, if and only if $\beta_{X,Y} = \beta_{Y,X}^{-1}$;
6. if $\theta'$ is a second balancing twist for the same braiding, then $\gamma = \theta^{-1}\theta'$ satisfies $\gamma_{X \otimes Y} = \gamma_X \otimes \gamma_Y$;
7. the inverse twist is a balancing twist for the reversed braiding $\bar\beta_{X,Y} = \beta_{Y,X}^{-1}$.

By item 6 the clock is determined by the braiding only up to a monoidal automorphism of the identity functor, while the meeting time involves no choice. By item 7 the clock run backwards is again a clock, so nothing in the balanced structure prefers a direction of time.
