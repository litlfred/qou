Let $\gamma \colon Y \to Y$ be a photon in a ribbon category, with [wave pair](#def:photon-wave-pair) $\omega(\gamma)$, let $\theta$ be the [twist](#def:categorical-time) and let $T_{X,Y} = \beta_{Y,X} \circ \beta_{X,Y}$ be the meeting.

1. **Two triangles.** The cup gives a triangle for emission and the cap gives its mirror image for absorption:
   $$
     (\gamma \otimes \mathrm{id}) \circ \mathrm{cup}_Y = \omega(\gamma) = (\mathrm{id} \otimes \gamma^{*}) \circ \mathrm{cup}_Y , \qquad
     \mathrm{ev}_Y \circ (\gamma^{*} \otimes \mathrm{id}) = \mathrm{ev}_Y \circ (\mathrm{id} \otimes \gamma) .
   $$
2. **Turns.** A turn of the wave is a turn of the conjugate wave, and the pair as a whole does not turn:
   $$
     (\theta_Y \otimes \mathrm{id}) \circ \omega(\gamma) = (\mathrm{id} \otimes \theta_{Y^{*}}) \circ \omega(\gamma) , \qquad
     \theta_{Y \otimes Y^{*}} \circ \omega(\gamma) = \omega(\gamma) .
   $$
3. **An observer around both strands sees nothing.** For every object $X$, $T_{X, Y \otimes Y^{*}} \circ (\mathrm{id}_X \otimes \omega(\gamma)) = \mathrm{id}_X \otimes \omega(\gamma)$.
4. **An observer around the conjugate strand sees the meeting reversed.** Let $X$ cross the strand $Y$ and stand between the two strands, by $\kappa_X = (\beta_{X,Y} \otimes \mathrm{id}_{Y^{*}}) \circ (\mathrm{id}_X \otimes \omega(\gamma)) \colon X \to Y \otimes X \otimes Y^{*}$. Then
   $$
     (\mathrm{id}_Y \otimes T_{X, Y^{*}}) \circ \kappa_X = (T_{Y,X}^{-1} \otimes \mathrm{id}_{Y^{*}}) \circ \kappa_X .
   $$

The emission triangle of item 1 is

```tex
\[
\begin{tikzcd}[column sep=small]
  & \mathbf{1} \arrow[dl, "\mathrm{cup}_Y"'] \arrow[dr, "\omega(\gamma)"] & \\
  Y \otimes Y^{*} \arrow[rr, shift left, "\gamma \otimes \mathrm{id}"] \arrow[rr, shift right, "\mathrm{id} \otimes \gamma^{*}"'] & & Y \otimes Y^{*}
\end{tikzcd}
\]
```

with the event at the top and the two observers' accounts along the bottom.
