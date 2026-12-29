Two maps out of $A$ are equal as soon as they agree on every strand. So each item is a computation with strands $X$ and $Y$, and the only tools are naturality and the crossing. The interesting item is the last one: naturality lets the two strands change places, and the aether seen on one of them then goes once around the other. One turn of time undoes that.

**Reading maps on strands.** Take $B = \emptystrand$ in the definition of a universal frame. Natural families $X \to D \otimes X$ are the same as maps $g \colon A \to D$, through $(g \otimes \mathrm{id}_X) \circ \delta_X$. In particular $g = g'$ if $(g \otimes \mathrm{id}_X) \circ \delta_X = (g' \otimes \mathrm{id}_X) \circ \delta_X$ for all $X$.

*Item 1.* The family $\delta'$ is natural, so it is given by one map $i \colon A \to A'$, and $\delta$ by one map $j \colon A' \to A$. The composite $j \circ i$ gives the family $\delta$, as does $\mathrm{id}_A$. So $j \circ i = \mathrm{id}_A$, and in the same way $i \circ j = \mathrm{id}_{A'}$.

*Item 2.* The families $(\mathrm{id}_A \otimes \delta_X) \circ \delta_X$ and $\mathrm{id}_X$ are natural, and $\Delta$ and $\varepsilon$ are their maps. Both sides of the coassociative law, read on $X$, are the triple look $X \to A \otimes A \otimes A \otimes X$. Both counit laws, read on $X$, are $\delta_X$. So the laws hold.

*Item 3.* For every object $D$, families $\varphi_{X,Y} \colon X \otimes Y \to D \otimes X \otimes Y$ that are natural in $X$ and $Y$ are the same as maps $m \colon A \otimes A \to D$, through
$$
  \varphi_{X,Y} = (m \otimes \mathrm{id}_{X \otimes Y}) \circ (\mathrm{id}_A \otimes \beta_{X,A} \otimes \mathrm{id}_Y) \circ (\delta_X \otimes \delta_Y) .
$$
To see this, fix $X$. The family $\varphi_{X,Y}$ is natural in $Y$, so by universality with $B = X$ it comes from one map $k_X \colon X \otimes A \to D \otimes X$. These maps are natural in $X$, again because a map is known from its strands. Put the crossing $\beta_{X,A}^{-1}$ in front of $k_X$. The result $k_X \circ \beta_{X,A}^{-1} \colon A \otimes X \to D \otimes X$ is natural in $X$, so by universality with $B = A$ it comes from one map $g \colon A \otimes A \to D$. Then $m = g \circ \beta_{A,A}$: pulling $\delta_X$ through $\beta_{X,A}$ makes the two copies of $A$ cross. Each step can be reversed, so $m$ has the stated property and is the only map that does. The product $\mu$ is the case $D = A$, $\varphi_{X,Y} = \delta_{X \otimes Y}$. The unit is the map $\delta_{\emptystrand} \colon \emptystrand \to A \otimes \emptystrand = A$.

*Item 4.* Let $T$ be a time operator and $M_{A,X} = \beta_{X,A} \circ \beta_{A,X}$. Naturality of $T$ on the map $\delta_X$ says $T_{A \otimes X} \circ \delta_X = \delta_X \circ T_X$. By the rule for a pair the left side is $M_{A,X} \circ (T_A \otimes T_X) \circ \delta_X$, and naturality of $\delta$ on the map $T_X$ says $\delta_X \circ T_X = (\mathrm{id}_A \otimes T_X) \circ \delta_X$. Cancel $T_X$, which commutes with the rest:
$$
  (T_A^{-1} \otimes \mathrm{id}_X) \circ \delta_X \;=\; M_{A,X} \circ \delta_X .
$$
The right side does not mention $T$. So $T_A^{-1}$, and with it $T_A$, is fixed by the braiding: one turn of the aether's time undoes one full circle of the aether around the strand it came from.

*Item 5.* Naturality of $\delta$ on the map $c^f_X$ gives $\delta_X \circ c^f_X = (\mathrm{id}_A \otimes c^f_X) \circ \delta_X$, and by item 2 this is $(g \otimes \mathrm{id}_X) \circ \delta_X$ for $g = (\mathrm{id}_A \otimes f) \circ \Delta$. On the other side $\eta \otimes c^f_X$ is the family of $\eta \circ f$. The families agree for all $X$ exactly when the maps do.

*Item 6.* Look at a pair $X \otimes Y$ and evaluate with $f$. Write $a$ for the aether seen on $X$ and $b$ for the aether seen on $Y$. By item 3,
$$
  c^f_{X \otimes Y} \;=\; f(ab), \qquad \text{where } b \text{ has crossed the strand } X \text{ by } \beta_{X,A}. \tag{1}
$$
Now exchange the strands. Naturality of $c^f$ on the crossing $\beta_{Y,X}^{-1} \colon X \otimes Y \to Y \otimes X$ says $c^f_{X \otimes Y} = \beta_{Y,X} \circ c^f_{Y \otimes X} \circ \beta_{Y,X}^{-1}$. Apply (1) to $Y \otimes X$ and pull $\beta_{Y,X}^{-1}$ through the two frames. Then $a$ crosses $Y$ by $\beta_{Y,A}^{-1}$ and back by $\beta_{Y,A}$, which cancel, and $b$ crosses $X$ once:
$$
  c^f_{X \otimes Y} \;=\; f(ba), \qquad \text{where } b \text{ has crossed the strand } X \text{ by } \beta_{A,X}^{-1}. \tag{2}
$$
In (1) and (2) the aether $b$ passes $X$ on different sides. The two ways differ by the full circle $M_{A,X}$ of $b$ around $X$. To see what the circle does, consider the action $\mathrm{act}_X \colon A \otimes X \to X$ that takes $b$ and the strand $X$ to $f(ba)$, with $a$ seen on $X$. It is natural in $X$, so it commutes with $T_X$. By naturality of $T$ on the map $\mathrm{act}_X$, together with the rule for a pair, $T_X \circ \mathrm{act}_X = \mathrm{act}_X \circ M_{A,X} \circ (T_A \otimes T_X)$. Cancelling $T_X$ gives
$$
  \mathrm{act}_X \circ M_{A,X} \circ (T_A \otimes \mathrm{id}_X) \;=\; \mathrm{act}_X . \tag{3}
$$
So the circle of $b$ around $X$, followed by the action, is one turn back in the time of $b$. Now read the map $f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A)$ on the pair $X \otimes Y$, as in item 3 with $D = \emptystrand$. By naturality it is $f \circ \mu \circ (T_A \otimes \mathrm{id}_A) \circ \beta_{A,A}$, so its $g$ is $f \circ \mu \circ (T_A \otimes \mathrm{id}_A)$. The aether $b$ crosses $X$ by $\beta_{X,A} = M_{A,X} \circ \beta_{A,X}^{-1}$, turns once by $T_A$, and acts by $\mathrm{act}_X$. By (3) the circle and the turn cancel. What is left is $\mathrm{act}_X$ after $\beta_{A,X}^{-1}$, which is (2), and (2) equals (1), the reading of $f \circ \mu$. Two maps $A \otimes A \to \emptystrand$ with the same readings are equal, so
$$
  f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A) \;=\; f \circ \mu .
$$
*The last paragraph.* A frame is natural by definition, and item 2 says that $\delta$ is a coassociative, counital coaction of $A$. By naturality of the braiding $f \circ \mu \circ \beta_{A,A} \circ (T_A \otimes \mathrm{id}_A) = f \circ \mu \circ (\mathrm{id}_A \otimes T_A) \circ \beta_{A,A}$. If a turn can be moved across $f \circ \mu$, this is $f \circ \mu \circ (T_A \otimes \mathrm{id}_A) \circ \beta_{A,A} = f \circ \mu \circ \beta_{A,A} \circ (\mathrm{id}_A \otimes T_A)$, which is $f \circ \mu$ by item 6. $\square$
