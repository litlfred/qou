*Take a diagram with units $w$ as in [the theorem on the region equations](#thm:region-equations-of-a-link-diagram). At each crossing put an octahedron with the equator $A, B, C, D$ and the poles $E$, $F$. Cut it into five tetrahedra and give them the shapes of the five tiles:*

| Tetrahedron | $ACBE$ | $BDAF$ | $ACDB$ | $ACED$ | $BDFC$ |
|---|---|---|---|---|---|
| *Shape* | $1/u_1$ | $1/u_2$ | $1/u_3$ | $v_1$ | $v_2$ |

*A tetrahedron $0123$ of shape $z$ has the corner $z$ at the edges $01$ and $23$, $1/(1-z)$ at $02$ and $13$, and $1 - 1/z$ at $03$ and $12$. At a crossing of sign $-1$ take the inverses of all corners. Let the edge $AB$ belong to the region $b$, $BC$ to $r$, $CD$ to $t$ and $DA$ to $l$.*

*Then the region equations hold exactly when, for every region, the product of all corners at its edges is $1$. At the two edges $AC$ and $BD$ inside each octahedron the product is $1$ for all $w$.*

So one region is one edge, and its equation is the gluing equation of that edge. Over the complex numbers this is known \cite{cho2013-optimistic,yoon2018-potential,kim-kim-yoon2018}. Here it is proved over every commutative ring.

**The other edges give no condition.** The pole $E$ lies on the strand that passes between $b$ and $r$ and then between $l$ and $t$, and $F$ on the other strand. Give an arc with the region $a$ on its left and $a'$ on its right the two quantities $(w_a - w_{a'})/w_a$ and $(w_a - w_{a'})/w_{a'}$. The corners at the eight edges that end at the poles are quotients of these quantities, for the incoming and the outgoing arc, or the quotient $w_a/w_{a'}$ or its inverse. Follow a strand from one change between over and under to the next. The product along the way telescopes to $1$ for every choice of the $w$. Between two crossings that follow each other on the same level the other two edges meet, and their corners $w_a/w_{a'}$ and $w_{a'}/w_a$ cancel. So the equations of the regions are the only edge conditions. That the octahedra, glued along the diagram, give the complement of the link and of two more points, and that their edges are joined in this way, is topology. [That the glued space has the link group as fundamental group is proved](#thm:glued-octahedra-have-the-link-group), with the step from the space to generators and relations by hand, and the rest is cited.
