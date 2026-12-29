Swapping the two strands of a loop costs one turn of time when they are joined at the top and gives it back when they are joined at the bottom. The two turns cancel, because $f$ commutes with time. Write $T = T_B$ and $\beta = \beta_{B,B}$.

*The rules pass to $B$.* Exchanging the factors of $\int ab$ costs one turn of time, and time may be moved from one factor to the other ([item 6](#prop:strands-determine-aether)). The braiding and $T$ are natural, so $j$ moves through them, and the two rules give
$$
  k \circ \beta \circ (T \otimes \mathrm{id}) = k, \qquad k \circ (T \otimes \mathrm{id}) = k \circ (\mathrm{id} \otimes T). \tag{1}
$$

*The coevaluation.* The pairing $k \circ \beta$ is perfect, with coevaluation $\beta^{-1} \circ c$: slide the strands of the snake through the crossing. By (1), $k \circ \beta = k \circ (T^{-1} \otimes \mathrm{id}) = k \circ (\mathrm{id} \otimes T^{-1})$. For this pairing $(T \otimes \mathrm{id}) \circ c$ is also a coevaluation, since the turn and its inverse cancel inside each snake. A perfect pairing has only one coevaluation, so
$$
  \beta^{-1} \circ c \;=\; (T \otimes \mathrm{id}) \circ c, \qquad\text{that is,}\qquad \beta \circ c \;=\; (\mathrm{id} \otimes T^{-1}) \circ c. \tag{2}
$$
The second form follows by applying $\beta$ to the first, which gives $c = (\mathrm{id} \otimes T) \circ \beta \circ c$.

*The loop.* Use (1), naturality of the braiding, and (2) in turn:
$$
\begin{aligned}
  k \circ (f \otimes \mathrm{id}) \circ c
  &= k \circ \beta \circ (Tf \otimes \mathrm{id}) \circ c
   = k \circ (\mathrm{id} \otimes Tf) \circ \beta \circ c \\
  &= k \circ (\mathrm{id} \otimes T f\, T^{-1}) \circ c
   = k \circ (\mathrm{id} \otimes f) \circ c .
\end{aligned}
$$
The last step is naturality of $T$: $T f = f\, T$. $\square$
