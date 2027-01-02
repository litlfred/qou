The probe is a loop around the whole bundle of strands. Whatever the strands do inside the loop can be slid along them past it.

*Item 1.* The braiding is natural: a process on $X$ can be done before or after $Y$ crosses $X$. A turn is two crossings, so it commutes with $\mathrm{id}_Y \otimes f_j$. Move the turns past the processes one at a time. What is left is all processes, then $n$ turns.

*Item 2.* By item 1 the diagram is $\mathrm{id}_Y \otimes i$, then $\mathrm{id}_Y \otimes h$, then $n$ turns around $X$, then $\mathrm{id}_Y \otimes p$. The turn is natural for $p$ too, so the way out can be taken first, and the turns then go around $B$. This leaves $\mathrm{id}_Y \otimes (p \circ h \circ i) = c \cdot \mathrm{id}_{Y \otimes B}$, then $n$ turns around $B$. Without the turns only the first factor is left. Both expressions are linear in $c$, so a weighted sum gives $\sum_k w_k c_k$ in both.

*Item 3.* Since $g$ commutes with $f_1$, the morphism $f_1 \circ i$ again satisfies $g \circ (f_1 \circ i) = a \cdot (f_1 \circ i)$. So the first reading gives a factor $a$, and the same argument applies to the next one. After $n$ readings the factor is $a^n$. $\square$
