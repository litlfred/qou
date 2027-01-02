Everything follows from one relation. Write $\beta$ for the crossing of a strand $Y$ with itself, with factors $c$ and $-tc$. Then
$$
  \beta^2 = (c - tc)\,\beta + t c^2 . \qquad (*)
$$
For a Hecke strand, $c = -rq^{-1}$ and $-tc = rq$ with $t = q^2$, and $(*)$ is the quadratic relation of $r\,g$ written out. It contains $t$ and $c$ but no root of $t$, and it does not ask that $Y \otimes Y$ split into two parts.

**Item 1.** A braided functor carries the crossing of $Y$ to the crossing of $F(Y)$, up to the isomorphism $F(Y) \otimes F(Y) \cong F(Y \otimes Y)$, which does not affect a polynomial relation. Applying $F$ to $(*)$ turns each scalar $s$ into $\varphi(s)$. The result is $(*)$ for $F(Y)$ with $\varphi(t)$ and $\varphi(c)$. If all $t_i$ are equal, so are all $\varphi(t_i)$.

**Item 2.** We have $\varphi(t_i) = \varphi(t_j)$ exactly when $\varphi(t_i - t_j) = 0$. The kernel is an ideal, so it contains all these differences exactly when it contains the ideal that they generate.

**Item 3.** Let $L$ cross itself by the scalar $l$ and go around $Y$ by the scalar $m$, so $\beta_{L,Y}\,\beta_{Y,L} = m$. Crossing $Y \otimes L$ with $Y \otimes L$ takes four crossings: $L$ with $Y$, $Y$ with $Y$, $L$ with $L$, and $Y$ with $L$. Let $e$ be the isomorphism $(Y \otimes L) \otimes (Y \otimes L) \cong (Y \otimes Y) \otimes (L \otimes L)$ that uses only the first. The crossing of $L$ with $L$ gives $l$. The last one is $m$ times the inverse of the first, so it undoes $e$ and leaves $m$. Hence the crossing of $Y \otimes L$ is
$$
  l\,m \; e^{-1}\, (\beta \otimes \mathrm{id})\, e .
$$
Conjugation does not change $(*)$, and multiplying $\beta$ by $lm$ replaces $c$ by $lmc$ and leaves $t$ alone.

**Item 4.** The point is that a crossing knows $q$ only up to a unit $u$ with $u^2 = 1$. For such $u$ we have $u^{-1} = u$, so the pairs $(r, q)$ and $(ur, uq)$ have the same $rq$ and the same $rq^{-1}$, and belong to the same crossing with the same $c$. The quantum integers stay units, because $[j]_{uq} = u^{j-1}[j]_q$. Now fix one strand $Y_o$ and put $u_i = q_o q_i^{-1}$. If the strands are coherent, then $u_i^2 = t_o t_i^{-1} = 1$, so $q_i$ may be replaced by $u_i q_i = q_o$, with $r_i' = u_i r_i$. This holds for every $i$.

Conversely, let $(r, q)$ and $(r', q')$ belong to the same crossing with the same $c$. Then $rq^{-1} = r'q'^{-1}$. Subtracting the two quadratic relations gives $(rq - r'q')(\beta - c) = 0$. By assumption this forces $rq = r'q'$. Dividing the two equalities gives $q^2 = q'^2$. So if one $q$ serves for every $Y_i$, then $q_i^2 = q^2$ for every $i$.

**Item 5.** Multiply $(*)$ by $\beta^{-2}$ and divide by $tc^2$. This gives $(*)$ for $\beta^{-1}$ with $c^{-1}$ and $t^{-1}$. And $t^{-1} = t$ says $t^2 = 1$. $\square$
