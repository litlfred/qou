The idea is that a meeting can be slid along any map, and that nothing can go round the unit object.

*Item 1.* The :refterm[meeting time]{#meeting-time} is natural in both objects. So the map $p \colon X \to \mathbf{1}$ can be moved to the other side of the meetings, and $(p \otimes Q) \circ T_{X,Y}^{n} = T_{\mathbf{1},Y}^{n} \circ (p \otimes Q)$. After the move it is the unit object that goes round $Y$. Braiding with the unit object is the identity, so $T_{\mathbf{1},Y} = \mathrm{id}$ and all its powers are the identity. What is left is $p \otimes Q$, and composing with $i \otimes \mathrm{id}_Y$ gives $P \otimes Q$.

*Item 2.* The reading is the trace of the flow $(P \otimes Q) \circ T_{X,Y}^{n}$. By item 1 this is the trace of $P \otimes Q$, which is the reading with no meeting. With no meeting the reading is the product of the two separate readings, by item 4 of [the calculus of interactions](#prop:categorical-interaction-calculus). $\square$
