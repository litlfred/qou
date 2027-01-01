Let $\mathbf{C}$ be a balanced braided monoidal category, with [clock](#def:categorical-time) $T^{n}$ and meeting time $M$. For all integers $n$ and all objects $X, Y, Z$:

1. every morphism $f \colon X \to Y$ commutes with the clock, $f \circ T_X^{n} = T_Y^{n} \circ f$;
2. the vacuum has no time: $T_{\emptystrand}^{n} = \mathrm{id}_{\emptystrand}$ and $M_{X, \emptystrand} = \mathrm{id}$;
3. the time of a pair is the time of the meetings and of the two parts,

$$
  T_{X \otimes Y}^{n} \;=\; M_{X,Y}^{n} \circ (T_X^{n} \otimes T_Y^{n});
$$

4. the total meeting time of three objects does not depend on which two meet first: up to the associator,

$$
  (M_{X,Y} \otimes \mathrm{id}_Z) \circ M_{X \otimes Y, Z} \;=\; (\mathrm{id}_X \otimes M_{Y,Z}) \circ M_{X, Y \otimes Z};
$$

5. a meeting takes no time, $M_{X,Y} = \mathrm{id}$, if and only if $\beta_{X,Y} = \beta_{Y,X}^{-1}$;
6. if $T'$ is a second time operator for the same braiding, then $\gamma = T^{-1}T'$ satisfies $\gamma_{X \otimes Y} = \gamma_X \otimes \gamma_Y$;
7. the inverse time operator is a time operator for the reversed braiding $\bar\beta_{X,Y} = \beta_{Y,X}^{-1}$.

By item 6 the clock is determined by the braiding only up to a monoidal automorphism of the identity functor, while the meeting time involves no choice. By item 7 the clock run backwards is again a clock, so nothing in the balanced structure prefers a direction of time.
