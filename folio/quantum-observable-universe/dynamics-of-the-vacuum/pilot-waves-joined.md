Let $P \colon X \to X$ and $Q, Q' \colon Y \to Y$ be processes in an additive ribbon category with biadditive tensor product. Let $\omega$ be the [pilot wave](#def:pilot-wave) of a process, let $T_{X,Y} = \beta_{Y,X} \circ \beta_{X,Y}$ be the meeting, and let $\mathrm{cap}_Y \colon Y \otimes Y^{*} \to \mathbf{1}$ be the cap of the [pairing](#def:categorical-pairing).

1. **End to end.** A cup joined to a cap with no turn is a plain strand that carries the process, and two pilot waves joined in this way carry the composite:
   $$
     (\mathrm{id}_Y \otimes \mathrm{ev}_Y) \circ (\omega(Q) \otimes \mathrm{id}_Y) = Q , \qquad
     (\mathrm{id}_Y \otimes \mathrm{ev}_Y \otimes \mathrm{id}_{Y^{*}}) \circ (\omega(Q') \otimes \omega(Q)) = \omega(Q' \circ Q) .
   $$
2. **Side by side.** If the pilot wave of $Q$ is closed beside $P$ without a meeting, $P$ is left alone and a number appears: $(\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ (P \otimes \omega(Q)) = \operatorname{tr}(Q) \cdot P$.
3. **After one meeting.** Closing the pilot wave of $Q$ gives the pairing on $X$, and closing the pilot wave of $P$ gives the pairing on $Y$:
$$
\begin{aligned}
  \langle P \mid Q \rangle &= (\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ \bigl( (P \otimes \mathrm{id}_Y) \circ T_{X,Y} \otimes \mathrm{id}_{Y^{*}} \bigr) \circ (\mathrm{id}_X \otimes \omega(Q)) , \\
  \langle Q \mid P \rangle &= (\mathrm{id}_Y \otimes \mathrm{cap}_X) \circ \bigl( (Q \otimes \mathrm{id}_X) \circ T_{Y,X} \otimes \mathrm{id}_{X^{*}} \bigr) \circ (\mathrm{id}_Y \otimes \omega(P)) .
\end{aligned}
$$
4. **Both closed.** $\operatorname{tr} \langle Q \mid P \rangle = \operatorname{tr} \langle P \mid Q \rangle$.
