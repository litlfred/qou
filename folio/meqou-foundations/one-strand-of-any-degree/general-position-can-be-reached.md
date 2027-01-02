*Let $R$ be a local ring whose residue field is infinite, for example an infinite field, let $k \ge 2$, and take a closed link diagram. Let $g_u \in \mathrm{GL}_k(R)$ be matrices for the regions, with rows $\xi$, $\eta$ and columns $x$, $y$ at each crossing, as in [the theorem on representations](#thm:solutions-from-representations). Then the following are equivalent:*

- *there are matrices $h, h' \in \mathrm{GL}_k(R)$ such that the matrices $h\,g_u\,h'$ are in general position;*
- *at every crossing each of $\xi$, $\eta$, $x$ and $y$ has an entry that is a unit. Over a field: none of them is zero.*

*For such $h$ and $h'$ the quotients $\Delta_c/\Delta_{c-1}$ of the leading minors of $h\,g_u\,h'$ are the charges of a point with good tiles at $q = 1$ of [the diagram with strands of degree $k$](#thm:link-diagram-of-degree-k), and this point solves the equation of every shift that keeps the colours.*

Here $h\,g_u\,h'$ has the rows $\xi\,h'$, $\eta\,h'$ and the columns $h'^{-1}x$, $h'^{-1}y$.

**For a link.** Let $K$ be an infinite field. Then the second condition says that no factor $1 + x\,\xi$ is $1$. So every representation of the link group in $\mathrm{GL}_k(K)$ that sends each meridian to a pseudo-reflection other than $1$ gives a solution, for every diagram of the link. Together with [the theorem on all solutions](#thm:all-solutions-come-from-representations) this gives a full answer for a connected diagram on the sphere with at least one crossing: the solutions with good tiles come from these representations, and each of these representations occurs. The step from a representation to the matrices $g_u$ is by hand.

**There is always a solution.** Every link has such a representation: send all meridians to one and the same matrix $1 + x\,\xi$ with $x$ and $\xi$ not zero. So over $K$ the equations of every link diagram have a solution with good tiles, in every degree, and the product of the states of a strand can be $1$ or any other number that is not zero. These solutions see nothing of the knot. The ones from other representations, for example [for the figure-eight knot](#prop:figure-eight-in-degree-three) and [for the trefoil](#prop:trefoil-in-degree-three), do.

**Why the residue field is infinite.** General position asks that finitely many polynomials are units at one common point. Over a local ring this is a question about the residue field, and a small field can have too few points. Over the field with two elements no tile is good, since $z$ and $1 - z$ cannot both be different from $0$.

**What was known.** For $k = 2$ over the complex numbers this is due to Cho \cite{cho2014-existence} for boundary-parabolic representations, apart from a trivial exception for the diagram, and to Yoon for the others that lift to $\mathrm{SL}_2(\mathbb{C})$ \cite{yoon2018-potential}. The condition that no meridian is trivial is already there. We have not found the statement for $k \ge 3$ in the literature.
