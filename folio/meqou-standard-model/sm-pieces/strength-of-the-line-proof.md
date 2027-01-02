The idea is to compare three numbers that all depend on the line in a different way: the two self-crossings and the full turn. Write $M = \mu^{m^2}$.

**The three conditions.** $L^{\otimes y}$ crosses itself by $\mu^{y^2}$, and a strand that carries it has its scale multiplied by this number. So $V_y$ has the scale $v M^{e^2}$ and $W_x$ has the scale $w M^{d^2}$. In a full turn of $V_y$ around $W_x$ only the two lines count, and they give $\mu^{2xy} = M^{-2de}$.

A strand has only one scale. If it crosses itself with the scales $s$ and $s'$, both quadratic relations hold for the same crossing. Their difference is a relation between the crossing and the identity. These two are linearly independent, so the sums of the two factors agree, $s(q - q^{-1}) = s'(q - q^{-1})$. Since $q^2 - 1$ is not a zero divisor, $s = s'$. In the same way a full turn is only one number. So being bound with the scale $s$ means
$$
  s = v M^{e^2}, \qquad s = w M^{d^2}, \qquad s^2 = M^{-2de} .
$$

**The Standard Model over a field.** If the self-crossing of $V$ is a number, or if $q^2 = 1$, then by the quadratic relation a full turn of $V$ around itself is a number. Then the force of $V$ on itself is zero, and [this cannot be](#meqou-foundations:prop:elementary-strand-force), because $V$ is elementary and has a volume form and a carrier. The same holds for $W$. Different numbers act differently on $V_y \otimes W_x$, because it is not zero. Tensoring with a line, which can be undone by its dual, changes none of this. So the three conditions of the proposition hold.

**Item 1.** Put $z = s M^{de}$. The third condition says $z^2 = 1$. The first one gives $z = v M^{e^2 + de}$, and since $v^d = q^{-1}$,
$$
  z^d q = M^{de(d+e)} .
$$
The second one gives in the same way $z^e q = M^{de(d+e)}$. The square of either equation is $q^2 = M^{2de(d+e)}$, because $z^2 = 1$. This is the statement on $\mu$. For $s$, use $s = z M^{-de}$. Then $s^{d+e} q = z^{e}\,(z^d q)\, M^{-de(d+e)} = z^e$, and its square is $1$.

Now let $d + e$ be odd. The two equations give $z^d = z^e$, so $z^{d+e} = z^{2e} = 1$. Together with $z^2 = 1$ this forces $z = 1$, and the squares can be left out.

**Item 2** is item 1 for $d = 2$ and $e = 3$, where $d + e = 5$ is odd and $de(d+e) = 30$.

**Item 3.** By [the proposition on matter crossings](#prop:matter-without-roots), $V_y$ and $W_x$ have one scale exactly when $\kappa^5 = q$ for $\kappa = w v^{-1} M$, and the scale is then $s = \kappa^{-1}$. The full turn of the two is $(q\,\kappa^{-6})^2$ there. With $\kappa^5 = q$ this is $\kappa^{-2} = s^2$. So the condition on unlike strands holds as well.

**Item 4.** The [explicit universes of the Standard Model](#rem:standard-model-strands-suffice) are built from a unit for the strands and a unit for the line, and the two can be chosen independently. Take $q = \sigma^6$, so that $v = \sigma^{-3}$ and $w = \sigma^{-2}$, and let $L$ cross itself by $\mu$. The axioms ask of $\mu$ only that it is not a root of unity, since $L$ has to be elementary. The quotient of the scales of $W_x$ and $V_y$ is $\sigma^{-2} M^{4} \sigma^{3} M^{-9} = \sigma M^{-5}$. So they agree exactly when $\sigma = M^5 = \mu^{5m^2}$, and by item 3 the strands are then bound to $L$. In S1 the charges are not given, and by [the relation between them](#prop:sm-charge) they are $-2n$ and $3n$ for some $n \neq 0$. If $\sigma \neq \mu^{5n^2}$ for every $n$, then none of them gives one scale. In these universes the strands cross by the standard crossing, which is not a number, and $q^2 \neq 1$. So a strand has only one scale there, and $V$ and $W$ are not bound to $L$. For $\sigma = 2$ and $\mu = 3$ this is so, because $3^{5n^2}$ is odd.

**Item 5.** Let $s_V$ and $s_W$ be the scales of $V_y$ and $W_x$, and let $T$ be their full turn. All three are positive. The crossing of $W_x^{*}$ with itself is the transpose of that of $W_x$, so it has the same two factors. In the crossing of two connecting strands carry $V_y W_x^{*} V_y W_x^{*}$ to $V_y V_y W_x^{*} W_x^{*}$. The crossing becomes that of $V_y$ with $V_y$ together with that of $W_x^{*}$ with $W_x^{*}$, times the two crossings of a $V_y$ with a $W_x^{*}$. Both of these go the same way round, so they are a full turn of $V_y$ around $W_x^{*}$, which is the number $T^{-1}$. On a mixed state the factors of the strands are $s_V q$ and $-s_W q^{-1}$, or $-s_V q^{-1}$ and $s_W q$. In both cases the whole crossing is the number
$$
  -\, s_V\, s_W\, T^{-1} .
$$
Mixed states exist, because both degrees are at least two. If the strands are bound to $L$, then $s_V = s_W = s$ and $T = s^2$, and this is $-1$.

Conversely let $s_V s_W = T$. In terms of $M$ this is $v w M^{(d+e)^2} = 1$. Take the power $de$ and use $v^d = w^e = q^{-1}$. This gives $\bigl(M^{de(d+e)}\bigr)^{d+e} = q^{d+e}$. A positive number has only one positive root of each degree, so $M^{de(d+e)} = q$. For the same reason $v^d = q^{-1}$ gives $v = M^{-e(d+e)}$, and in the same way $w = M^{-d(d+e)}$. So $s_V = v M^{e^2} = M^{-de}$ and $s_W = w M^{d^2} = M^{-de}$, and $T = M^{-2de}$ is the square of this number. $\square$
