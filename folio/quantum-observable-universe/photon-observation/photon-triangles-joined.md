Let $R \colon X \to X$ and $\gamma \colon Y \to Y$ be processes in an additive ribbon category with biadditive tensor product, $R$ of a particle or detector and $\gamma$ of a photon. Let $\omega$ be the [wave pair](#def:photon-wave-pair), and let $\mathrm{cap}_Y \colon Y \otimes Y^{*} \to \mathbf{1}$ be the cap of the [pairing](#def:categorical-pairing).

1. **End to end.** A cup joined to a cap with no turn is a plain strand that carries the photon, and two pairs joined in this way carry the composite:
   $$
     (\mathrm{id}_Y \otimes \mathrm{ev}_Y) \circ (\omega(\gamma) \otimes \mathrm{id}_Y) = \gamma , \qquad
     (\mathrm{id}_Y \otimes \mathrm{ev}_Y \otimes \mathrm{id}_{Y^{*}}) \circ (\omega(\gamma') \otimes \omega(\gamma)) = \omega(\gamma' \circ \gamma) .
   $$
2. **Side by side.** If the photon's pair is closed beside the particle without a meeting, the particle is left alone and a number appears: $(\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ (R \otimes \omega(\gamma)) = \operatorname{tr}(\gamma) \cdot R$.
3. **After one meeting.** Closing the photon's pair gives the sent photon, and closing the detector's pair gives the received photon:
$$
\begin{aligned}
  \langle R \mid \gamma \rangle &= (\mathrm{id}_X \otimes \mathrm{cap}_Y) \circ \bigl( (R \otimes \mathrm{id}_Y) \circ T_{X,Y} \otimes \mathrm{id}_{Y^{*}} \bigr) \circ (\mathrm{id}_X \otimes \omega(\gamma)) , \\
  \langle \gamma \mid R \rangle &= (\mathrm{id}_Y \otimes \mathrm{cap}_X) \circ \bigl( (\gamma \otimes \mathrm{id}_X) \circ T_{Y,X} \otimes \mathrm{id}_{X^{*}} \bigr) \circ (\mathrm{id}_Y \otimes \omega(R)) .
\end{aligned}
$$
4. **Both closed.** $\operatorname{tr} \langle \gamma \mid R \rangle = \operatorname{tr} \langle R \mid \gamma \rangle$.
