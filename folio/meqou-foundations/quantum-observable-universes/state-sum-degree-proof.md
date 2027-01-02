The idea is that one state alone produces the top power. Every other state loses more in the crossing factors than it can gain in loops.

*Separate the framing.* Put $q = v^2$. Then $q - U = v\,(v - v^{-1}U)$ and $q^{-1} - U = -v^{-1}\,(v\,U - v^{-1})$. So $\mathrm{tr} = \pm v^{w} F$, where $F$ is a state sum in which each crossing gives $v$ for one of its two choices and $-v^{-1}$ for the other. Call the second choice a *change*. A state with $s$ changes and $L$ loops contributes $\pm v^{c - 2s}(v^2 + v^{-2})^{L}$, with top power $c - 2s + 2L$ and coefficient $\pm 1$.

*The bound.* The state without changes has $a$ loops. Each change adds at most one loop, so $L \le a + s$ and $c - 2s + 2L \le c + 2a$. Hence no power of $F$ is above $c + 2a$.

*Equality.* If the diagram is adequate, the first change lowers the number of loops, so $L \le a - 1 + (s - 1)$ for $s \ge 1$. Then $c - 2s + 2L \le c + 2a - 4$. Only the state without changes reaches the power $c + 2a$, and its coefficient is $1$. So the top term of $F$ cannot cancel.

*The mirror image.* Exchanging $v$ and $v^{-1}$ turns each change into no change, up to a sign for each crossing. So $\overline{F}$ is, up to sign, the state sum that starts from the opposite state, and its top power is at most $c + 2b$, with equality for an adequate diagram.

*Items 1 and 2.* In $\mathrm{tr} \cdot \overline{\mathrm{tr}}$ the factors $v^{w}$ and $v^{-w}$ cancel. The top powers of $F$ and $\overline{F}$ add to $2(c + a + b)$ in $v$, which is $c + a + b$ in $q$. The top coefficients are $\pm 1$, so their product is not zero.

*Item 3.* Put $a + b = c + 2k$ into item 2. The degree is $2c + 2k$, and for fixed $k$ it grows with $c$.

*Item 4.* The step on equality uses the first of the two states only. The top power of $v^{w}F$ is $w + c + 2a$ in $v$, which is half of this in $q$. $\square$
