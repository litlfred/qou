Everything follows from two facts: $T$ slides through every process, and the time of a pair is the times of its parts together with one meeting.

*Item 1.* In $T_Z \circ Q \circ P - Q \circ P$ the turn can be left at the end, or moved by naturality between $Q$ and $P$. Taking the common factor out on one side or the other gives the two expressions.

*Item 2.* The unit has no time, $T_{\emptystrand} = \mathrm{id}$. If $x$ starts or ends at $\emptystrand$, move the turn to that end, where it disappears. Then $d_T(x) = x - x$.

*Item 3.* By balancing, one turn of $P \otimes Q$ is $M_{X',Y'} \circ (T_{X'}P \otimes T_{Y'}Q)$. Write $M_{X',Y'} = \mathrm{id} + (M_{X',Y'} - \mathrm{id})$, which splits off the last term. In what is left, put $T_{X'}P = P + d_T(P)$ and $T_{Y'}Q = Q + d_T(Q)$ and expand. The term $P \otimes Q$ cancels and three terms remain. The quadratic term is there because a turn is a finite step and not an infinitesimal one.

*Item 4.* The right side of the rule telescopes. For $a = b = \mathrm{id}_A$ it is $\mu \circ (T_A \otimes T_A) - \mu$, and the left side is $T_A \circ \mu - \mu$. So the rule for the identities says that $T_A$ respects the product. By naturality and balancing $T_A \circ \mu = \mu \circ T_{A \otimes A} = \mu \circ M_{A,A} \circ (T_A \otimes T_A)$, and $T_A \otimes T_A$ is invertible, so this happens exactly when $\mu \circ M_{A,A} = \mu$. The rule for general $a$ and $b$ is the rule for the identities composed with $a \otimes b$, by item 1. If $\mu \circ \beta_{A,A} = \mu$, applying this twice gives $\mu \circ M_{A,A} = \mu$: half a turn around each other is already invisible, so a full turn is.

*Item 5.* The two terms of $\mathrm{d}a$ have the same product $a$, so $\mu \circ \mathrm{d} = 0$. Turning the first factor changes $a \otimes 1$ into $T(a) \otimes 1$ and leaves $1 \otimes a$ alone, because the unit has no time. Multiplying gives $T(a) - a$. $\square$
