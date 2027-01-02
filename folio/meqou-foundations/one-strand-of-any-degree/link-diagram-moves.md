**Another diagram of the same link.** A solution of the region equations carries over under the three Reidemeister moves, if the new values and differences are units. In the first move the curl has one region $b$ on both of its sides, and the new region has the value $2w_b - w_l$. In the second move the regions at the two ends of the new one have equal values, as they are one region before the move, and the new shapes come in pairs: two are equal, with opposite signs, and the others are $z$ and $1/z$. Lean proves the equation of the new region, those of the two sides, and that of the two ends together. If the ends are two different regions after the move, the equation of one end fixes the value of the new region, and then the other end follows. The third move is proved for three crossings of sign $+1$, which is enough together with all moves of the first two kinds \cite{polyak2010}. Over the complex numbers the change of the saddle point under these moves is known \cite{cho-murakami2015}. [The Bloch class is kept too](#prop:bloch-class-under-the-moves). The equations do not depend on the direction in which the diagram is read: a quarter turn changes the sign of the crossing and keeps its factors.

**Two independent strands.** If [every process of two strands splits into a process of each](#prop:strands-split), and each strand alone has only phases, their double crossing is a phase. There is no tile, so there is no shape and no volume. Hyperbolic volume needs strands that exchange quanta.

**What is not proved here.**

- The region equations for strands of degree $k \ge 3$. There the crossing is a product of $k(k-1)/2$ factors, [each with phases and five tiles](#prop:one-quantum-gives-five-tiles); this is cited and not proved in Lean. The charges between the factors are summed too.
- A model in which several kinds of quanta are exchanged in one factor.
- The other solutions of the equations. For each link above one solution is given for each root of its equation, and no statement is made about the rest.
- A colour with a highest state. The sum then has extra terms at that state.

For alternating links there is another way from the diagram to a sum of this kind, through the stable coefficients of the coloured Jones polynomial \cite{garoufalidis-le2011-nahm}.
