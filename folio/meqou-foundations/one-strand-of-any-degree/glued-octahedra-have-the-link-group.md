*Take a connected link diagram on the sphere in which every component passes above and below. Put an octahedron at each crossing, as in [the statement on the regions](#prop:regions-are-octahedron-edges), with one pole on each of the two strands. Each pole has four faces, one for each side of the two arcs at which its strand enters and leaves the crossing. Glue the two ends of every arc: the face on the left at one end to the face on the left at the other end, and the same on the right. The faces are glued pole to pole and with reversed orientation. So the vertex in the direction of the arc goes to the vertex in the direction of the arc if both passages are on the same level, and to the vertex beside the strand if they are not. Then the glued space without its vertices has the link group as its fundamental group.*

*In detail, let $G$ be any group. A homomorphism from the fundamental groupoid, with one base point in each octahedron, to $G$ is an element $g_{\alpha,s} \in G$ for each arc $\alpha$ and each side $s$ of it, such that*

- *(regions) the product of these elements and their inverses on a walk round each region is $1$;*
- *(strands) between two consecutive passages of a strand below other strands, the product of the elements on the left of its arcs is equal to the product on the right. The same holds between two consecutive passages above.*

*Up to the choice of the base points, these are the solutions $m$ of the Wirtinger relations up to conjugation. The solution $m$ gives*
$$
  g_{\alpha,s} = e(\alpha,s)\;e'(\alpha,s)^{-1} ,
$$
*where $e$ belongs to the corner at which the side $s$ of $\alpha$ begins and $e'$ to the corner at which it ends. The value of a corner is $1$ on the left of the upper strand of its crossing, and the element $m$ of the upper strand on the right.*

Lean proves the part that begins with "In detail", for systems with these generators and relations. That they present the fundamental groupoid is shown by hand in the proof.

The Wirtinger relations are $m' = m$ for the strand above, and $m' = m_o\, m\, m_o^{-1}$ at the sign $+1$ or $m' = m_o^{-1} m\, m_o$ at the sign $-1$ for the strand below, where $m$ and $m'$ are the elements before and after the crossing and $m_o$ is that of the strand above.

**Where the sphere enters.** Only two properties of the drawing are used, and Lean has them as hypotheses. First, the regions are connected through the arcs, because the diagram is connected. Second, if elements of $G$ on the arcs have product one round each crossing, they are quotients of elements on the regions. This is true because every closed curve on a sphere can be contracted. For a connected diagram [both follow from the number of the regions](#thm:sphere-condition-from-a-count).

**What remains cited.** That the glued space is the complement of the link and of two more points is known \cite{kim-kim-yoon2018}. The theorem proves the part of this that the fundamental group sees. A fundamental group does not determine a space in general, so the identification of the two spaces is still cited. [With the meridians and longitudes and general theorems on three-manifolds it follows, if the link is not split](#thm:sphere-condition-from-a-count).

**What was known.** The result follows from that identification. The edges are also known: they correspond to the regions, and to the pieces of the strands between two passages below and between two passages above \cite{kim-kim-yoon2018}. McPhail-Snyder describes the link group by a groupoid with one point in each region and two paths across each arc, one above it and one below. For colourings in $\mathrm{SL}_2(\mathbb{C})$ the representation of this groupoid agrees with the one that the faces of the octahedra generate \cite{mcphail-snyder2022,mcphail-snyder2025}. The same two paths are the main tool of the proof here. What the theorem adds is a direct algebraic proof, for every group and without shapes, that does not use the identification of the spaces.
