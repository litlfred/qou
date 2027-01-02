Let $Q \colon Y \to Y$ be a process in a ribbon category, with [pilot wave](#def:pilot-wave) $\omega(Q)$, let $\theta$ be the [twist](#def:categorical-time) and let $T_{X,Y} = \beta_{Y,X} \circ \beta_{X,Y}$ be the meeting.

1. **Two triangles.** The cup gives a triangle for emission and the cap gives its mirror image for absorption:
   $$
     (Q \otimes \mathrm{id}) \circ \mathrm{cup}_Y = \omega(Q) = (\mathrm{id} \otimes Q^{*}) \circ \mathrm{cup}_Y , \qquad
     \mathrm{ev}_Y \circ (Q^{*} \otimes \mathrm{id}) = \mathrm{ev}_Y \circ (\mathrm{id} \otimes Q) .
   $$
2. **Turns.** A turn of the wave is a turn of the conjugate wave, and the pair as a whole does not turn:
   $$
     (\theta_Y \otimes \mathrm{id}) \circ \omega(Q) = (\mathrm{id} \otimes \theta_{Y^{*}}) \circ \omega(Q) , \qquad
     \theta_{Y \otimes Y^{*}} \circ \omega(Q) = \omega(Q) .
   $$
3. **An observer around both strands sees nothing.** For every object $X$, $T_{X, Y \otimes Y^{*}} \circ (\mathrm{id}_X \otimes \omega(Q)) = \mathrm{id}_X \otimes \omega(Q)$.
4. **An observer around the conjugate strand sees the meeting reversed.** Let $X$ cross the strand $Y$ and stand between the two strands, by $\kappa_X = (\beta_{X,Y} \otimes \mathrm{id}_{Y^{*}}) \circ (\mathrm{id}_X \otimes \omega(Q)) \colon X \to Y \otimes X \otimes Y^{*}$. Then
   $$
     (\mathrm{id}_Y \otimes T_{X, Y^{*}}) \circ \kappa_X = (T_{Y,X}^{-1} \otimes \mathrm{id}_{Y^{*}}) \circ \kappa_X .
   $$

The emission triangle of item 1 is

```tex
\[
\begin{tikzcd}[column sep=small]
  & \mathbf{1} \arrow[dl, "\mathrm{cup}_Y"'] \arrow[dr, "\omega(Q)"] & \\
  Y \otimes Y^{*} \arrow[rr, shift left, "Q \otimes \mathrm{id}"] \arrow[rr, shift right, "\mathrm{id} \otimes Q^{*}"'] & & Y \otimes Y^{*}
\end{tikzcd}
\]
```

with the event at the top and the two observers' accounts along the bottom.
