The Time axiom splits every turn into single turns and meetings. So the claim is really about meetings: going around a group of strands is going around its members one after the other. The single turns are then counted on both sides.

*Meetings of a group.* By the hexagon identities $Z$ passes $X \otimes Y$ by passing $Y$ and then $X$ on the way out, and $X$ and then $Y$ on the way back. The braiding $\beta_{Y,Z}$ of the way out is $\beta_{Z,Y}^{-1} \circ M_{Y,Z}$, so the round trip is

$$
  M_{X \otimes Y, Z} \;=\; M'_{XZ} \circ (\mathrm{id}_X \otimes M_{Y,Z}), \qquad
  M'_{XZ} \;=\; (\mathrm{id}_X \otimes \beta_{Z,Y}) \circ (M_{X,Z} \otimes \mathrm{id}_Y) \circ (\mathrm{id}_X \otimes \beta_{Z,Y})^{-1}.
$$

*Single turns may be moved freely.* The braiding is natural, so a product $a \otimes b \otimes c$ of processes on the three strands commutes with $\mathrm{id}_X \otimes M_{Y,Z}$ and with $M_{X \otimes Y, Z}$. By the formula above it then commutes with $M'_{XZ}$ too. Carrying $Z$ past $Y$ and back does not change a turn of $X$ or of $Z$, again by naturality. Hence

$$
  \mathrm{id}_X \otimes T_{Y \otimes Z} = (\mathrm{id}_X \otimes M_{Y,Z}) \circ (\mathrm{id}_X \otimes T_Y \otimes T_Z), \qquad
  T'_{XZ} = M'_{XZ} \circ (T_X \otimes \mathrm{id}_Y \otimes T_Z).
$$

*Item 1.* Multiply these two and collect the single turns: $T'_{XZ} \circ (\mathrm{id}_X \otimes T_{Y \otimes Z}) = M_{X \otimes Y, Z} \circ (T_X \otimes T_Y \otimes T_Z^{2})$. Composing with $T_{X \otimes Y} \otimes \mathrm{id}_Z$ gives $M_{X \otimes Y, Z} \circ (T_{X \otimes Y} \otimes T_Z)$ together with one more turn of each strand. The first part is $T_{X \otimes Y \otimes Z}$ by the Time axiom for the pair $X \otimes Y$ and $Z$, and the rest is $T_X \otimes T_Y \otimes T_Z$. Each strand lies in two of the three pairs and turns twice on the right; $T_{X \otimes Y \otimes Z}$ accounts for one of these turns.

*Item 2.* Since $\beta_{Z,Y}^{-1} \circ M_{Y,Z} = \beta_{Y,Z}$, the two ways of carrying $Z$ differ by a meeting of $Y$ and $Z$: $(\mathrm{id}_X \otimes M_{Y,Z}) \circ T''_{XZ} = T'_{XZ} \circ (\mathrm{id}_X \otimes M_{Y,Z})$. The single turns of $Y$ and $Z$ commute with $T'_{XZ}$, so $M_{Y,Z}$ may be replaced by $T_{Y \otimes Z}$ here. This turns the right side of item 1 into that of item 2.

*Item 3.* Write $P_n = X_1 \otimes \cdots \otimes X_n$. The first half of item 1 works for a group $P$ in place of $X$, and for any process $a$ on $P$ and $c$ on $Z$ in place of the turns $T_X$ and $T_Z$:

$$
  \bigl(M'_{PZ} \circ (a \otimes \mathrm{id}_Y \otimes c)\bigr) \circ (\mathrm{id}_P \otimes T_{Y \otimes Z}) \;=\; M_{P \otimes Y, Z} \circ (a \otimes T_Y \otimes c\,T_Z).
$$

Carrying $Z$ past one more strand respects composition, so a product of carried turns is the carried product. Starting from the Time axiom for one strand and $Z$, induction on $n$ gives

$$
  T_{1Z} \circ T_{2Z} \circ \cdots \circ T_{nZ} \;=\; M_{P_n, Z} \circ (T_{X_1} \otimes \cdots \otimes T_{X_n} \otimes T_Z^{\,n}).
$$

With $Z = X_{n+1}$ this is the last block of the product over all pairs of $n + 1$ strands. The blocks before it are the product over the pairs of the first $n$ strands, which by induction is $T_{P_n}$ times $n - 2$ turns of each of them; for $n = 2$ there is one pair and nothing to prove. All these turns act on the group and on $Z$ separately, so they move past $M_{P_n, Z}$. The meeting $M_{P_n, Z}$ joins $T_{P_n}$ and one turn of $Z$ into $T_{P_n \otimes Z}$, and what is left is $n - 1$ turns of every strand. This is the claim for $n + 1$. The count agrees with the picture: a strand lies in $n - 1$ pairs of an $n$-strand product, and one of its turns belongs to the turn of the whole. Every $T_{X_i}$ is an isomorphism, so the relation can be solved for $T_{P_n}$.
