Items 1 and 2 are the algebra of commutators and use nothing about $T$ except that it is a morphism. Items 3 and 4 use that $T$ is natural and invertible, and that a turn of a pair is a turn of each part and one meeting. The meeting is the only place where the braiding enters.

*Item 1.* Both sides are differences of products. On the right,
$$
  \bigl(T(ab) - a\,T(b)\bigr) + \bigl(a\,T(b) - ab\bigr) ,
$$
and the middle terms cancel. What is left is $T(ab) - ab = d_T(ab)$. The product $a\,T(b)$ is the state in which time has acted on the second factor only, and the rule passes through it.

*Item 2.* Associativity says that multiplying by $ab$ is multiplying by $b$ and then by $a$, $L_{ab} = L_a L_b$. So for every $c$
$$
  T(a(bc)) - a(b\,T(c)) \;=\; \bigl(T(a(bc)) - a\,T(bc)\bigr) + a\bigl(T(bc) - b\,T(c)\bigr) ,
$$
where $a\,T(bc)$ has been subtracted and added. The left side is $[T, L_{ab}](c)$, and the two brackets are $[T, L_a](bc)$ and $a\,[T, L_b](c)$. This is the usual argument that a commutator with a fixed operator is a derivation. It holds for the identity in place of $c$, and so as an equation of morphisms $X \otimes Y \otimes A \to A$.

*Item 3.* By naturality of $T$ the turn moves from the product to the pair, $T_A \circ \mu = \mu \circ T_{A \otimes A}$. By the [balancing law](#prop:categorical-time-calculus) $T_{A \otimes A} = M_{A,A} \circ (T_A \otimes T_A)$. Composing with $a \otimes b$ gives the formula.

*Item 4.* Expanding the difference, $d_T(a)\,T(b) = T(a)\,T(b) - a\,T(b)$. The term $a\,T(b)$ also stands in $[T, L_a](b)$, so the formula says exactly that $T(ab) = T(a)\,T(b)$. If $\mu \circ M_{A,A} = \mu$, this is item 3. Conversely, take $a = b = \mathrm{id}_A$. Then $T_A \circ \mu = \mu \circ (T_A \otimes T_A)$, while item 3 gives $T_A \circ \mu = \mu \circ M_{A,A} \circ (T_A \otimes T_A)$. Since $T_A \otimes T_A$ is invertible, $\mu \circ M_{A,A} = \mu$.

Putting the formula into item 1 gives $d_T(ab) = d_T(a)\,T(b) + a\,d_T(b)$. Both this and $d_T(a)\,b + T(a)\,d_T(b)$ telescope to $T(a)\,T(b) - ab$, so the turn may stand on either factor. $\square$
