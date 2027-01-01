The proof rests on one fact: closing the strand loses nothing. If $g \colon Y \otimes X \to Y \otimes X$ is any morphism, then closing $Y$ with $Y^*$ and opening the pair again with the coevaluation returns $g$, by a snake identity. So $T_{Y,X}$ and $a_X$ determine each other.

*Item 1.* The braiding is natural, so $T_{Y,X'} \circ (\mathrm{id}_Y \otimes f) = (\mathrm{id}_Y \otimes f) \circ T_{Y,X}$. Closing $Y$ does not touch $X$, so the action $a$ is natural in $X$ too. The phase operator and the force are $a_X$ restricted along $v$ and along $\iota$, and these restrictions do not involve $X$.

*Item 2.* Insert $\mathrm{id} = \iota \circ \pi + v \circ \mathrm{ev}_Y$ on the pair $Y^* \otimes Y$ in front of $a_X$. The first summand gives the force and the second the phase operator.

*Items 3 and 4.* Suppose $T_{Y,X} = \mathrm{id}_Y \otimes \chi$. Closing $Y$ gives $a_X = \chi \circ (\mathrm{ev}_Y \otimes \mathrm{id}_X)$. Restricting along $\iota$ gives $F^Y_X = 0$, because $\mathrm{ev}_Y \circ \iota = 0$, and restricting along $v$ gives $\varphi^Y_X = \chi$, because $\mathrm{ev}_Y \circ v = \mathrm{id}$. Conversely, if $F^Y_X = 0$, item 2 says $a_X = \varphi^Y_X \circ (\mathrm{ev}_Y \otimes \mathrm{id}_X)$. This is also what closing $\mathrm{id}_Y \otimes \varphi^Y_X$ gives, and since closing loses nothing, $T_{Y,X} = \mathrm{id}_Y \otimes \varphi^Y_X$.

*Item 5.* The double braiding with $\emptystrand$ is the identity, which is the phase $\mathrm{id}$, so item 4 gives the first claim. For the second, the hexagon axioms write $T_{Y, X \otimes X'}$ as $Y$ going around $X$ and then around $X'$. If both are phases, the first phase slides past the second factor, so $T_{Y,X\otimes X'} = \mathrm{id}_Y \otimes (\varphi^Y_X \otimes \varphi^Y_{X'})$, and item 4 applies again.

*Item 6.* If $G_Y = 0$, then $\iota \circ \pi = 0$, so $v \circ \mathrm{ev}_Y = \mathrm{id}$, and $v$ is an inverse of $\mathrm{ev}_Y$. If $\mathrm{ev}_Y$ is an isomorphism, then $\mathrm{ev}_Y \circ \iota = 0$ gives $\iota = 0$, hence $\mathrm{id}_{G_Y} = \pi \circ \iota = 0$. $\square$
