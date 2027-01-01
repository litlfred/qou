The method is that of the [figure-eight knot](#thm:figure-eight-complement), and we use the pillowcase $P$, its slopes and its folds from the proof there. The new point is in step 1: the layers between the two ends give four tetrahedra, and three of them, around a common edge, are replaced by two.

**Step 1: the complement is three tetrahedra.** As before, $S^3$ is $P \times [0, 1]$ with the curves and edges of a slope $r_0$ collapsed at one end and those of a slope $r_1$ at the other, and the knot is the union of the four lines over the corners of $P$. The diagram of $5_2$ has three crossings of the left and the middle strand, then two of the middle and the right strand, and a fourth strand closes it up. After the twists are undone, the slopes are
$$
  r_0 = \tfrac10, \qquad r_1 = \cfrac{1}{3 + \cfrac12} = \tfrac27 .
$$

*The folds.* Collapsing the slope $r$ at an end and removing the strands is the same as folding the end along $s$, where $r$ and $s$ are the slopes of the two diagonals of a parallelogram of area $1$. The slope $\frac10$ is the diagonal opposite to $\frac12$ in the parallelogram with sides of the slopes $\frac01$ and $\frac11$. The slope $\frac27$ is the diagonal opposite to $\frac01$ in the one with sides of the slopes $\frac13$ and $\frac14$. So the first end is folded along $\frac12$ and carries the triangulation of $P$ by the edges of the slopes $\frac01, \frac12, \frac11$, and the second end is folded along $\frac01$ and carries the one by $\frac01, \frac13, \frac14$.

*Two layers.* We go from the first triangulation to the second in two steps:
$$
  \{\tfrac01, \tfrac12, \tfrac11\} \;\to\; \{\tfrac01, \tfrac12, \tfrac13\} \;\to\; \{\tfrac01, \tfrac13, \tfrac14\} .
$$
Each step replaces one diagonal of a parallelogram by the other, in both parallelograms that $P$ is cut into. As for the figure-eight knot, we lay a tetrahedron on each parallelogram. Its two lower faces meet in the old diagonal and its two upper faces in the new one. This gives a lower layer of two tetrahedra $A$, $B$ and an upper layer of two tetrahedra $C$, $D$. They fill $P' \times [0, 1]$, if the intervals over the edges that stay are collapsed layer by layer. Neither fold joins two such intervals, so this does not change the folded space.

Each of the four tetrahedra has one vertex over each corner of $P$. We write $00, 11, 10, 01$ for the corners and for these vertices. Two corners differ by $(1,0)$, $(0,1)$ or $(1,1)$ modulo $2$, and an edge of the slope $a/b$ joins two corners that differ by $(b, a)$ modulo $2$. So the lower diagonals are the edges $00$–$11$ of $A$ and $10$–$01$ of $B$, of the slope $\frac11$, and the edges $00$–$01$ of $C$ and $10$–$11$ of $D$, of the slope $\frac12$. The lower faces of a tetrahedron contain its lower diagonal, and the upper faces contain the opposite edge. Every triangle of a triangulation of $P$ has its vertices at three different corners, and each corner is left out by exactly one triangle. The face pairings follow:

- *Between the layers* an upper face of $A$ or $B$ is glued to the lower face of $C$ or $D$ over the same triangle: $(00,10,01)$ of $A$ is glued to $C$, $(11,10,01)$ of $A$ to $D$, $(00,11,01)$ of $B$ to $C$ and $(00,11,10)$ of $B$ to $D$, each time with the same names of the vertices.
- *The first fold*, along $\frac12$, fixes the edges $00$–$01$ and $10$–$11$ and exchanges the other two corners. It glues $(00,01,11)$ of $A$ to $(00,01,10)$ of $B$, and $(10,11,00)$ of $A$ to $(10,11,01)$ of $B$.
- *The second fold*, along $\frac01$, fixes the edges $00$–$10$ and $01$–$11$. It glues $(00,10,11)$ of $C$ to $(00,10,01)$ of $D$, and $(01,11,10)$ of $C$ to $(01,11,00)$ of $D$.

*Three tetrahedra become two.* Turn around the edge $00$–$01$ of $C$, of the slope $\frac12$. Above it lies $C$. Through the lower face $(00,01,10)$ of $C$ we come to $A$, through the face $(00,01,11)$ of $A$ to $B$ by the first fold, and through the face $(00,01,11)$ of $B$ back to $C$. So exactly the three different tetrahedra $A$, $B$, $C$ meet at this edge. Together they form a double pyramid with the apexes $00$ and $01$ over a triangle with the vertices
$$
  E_0 = 10_A = 10_C, \qquad E_1 = 11_A = 10_B, \qquad E_2 = 11_B = 11_C .
$$
Cut the double pyramid along this triangle instead. Then the complement of $K$ is glued from three tetrahedra, and we name their vertices $0, 1, 2, 3$ in this order:
$$
  T_0 = (E_1, E_2, E_0, 01), \qquad T_1 = D = (10, 00, 11, 01), \qquad T_2 = (E_1, E_0, E_2, 00) .
$$
The six outer faces of the double pyramid are glued to each other and to $D$ by the pairings above that we have not used yet:

| pairing | becomes |
|---|---|
| second fold, $(10, 11, 01)$ of $C$ and $(00, 11, 01)$ of $D$ | $(2,1,3)$ of $T_0$ and $(1,2,3)$ of $T_1$ |
| layers, $(10, 11, 01)$ of $A$ and $(10,11,01)$ of $D$ | $(2,0,3)$ of $T_0$ and $(0,2,3)$ of $T_1$ |
| first fold, $(10, 11, 00)$ of $A$ and $(10,11,01)$ of $B$ | $(1,0,3)$ of $T_2$ and $(0,1,3)$ of $T_0$ |
| second fold, $(00,10,11)$ of $C$ and $(00,10,01)$ of $D$ | $(3,1,2)$ of $T_2$ and $(1,0,3)$ of $T_1$ |
| layers, $(00, 11, 10)$ of $B$ and $(00,11,10)$ of $D$ | $(3,2,0)$ of $T_2$ and $(1,2,0)$ of $T_1$ |

With the new triangle, which is $(0,1,2)$ of $T_0$ and $(0,2,1)$ of $T_2$, these are the six rows of the table. So $S^3 \setminus K$ is homeomorphic to $X$.

The Lean proof finds the three tetrahedra in another way. It puts an ideal octahedron at each crossing, cut into four tetrahedra, and collapses the edges at one segment of the diagram. Of the twenty tetrahedra five are left. Two of these undo each other: they are glued along two faces, and without them their other faces can be glued directly. The remaining three are again flips from one diagonal to the other, but now one at a time, between two folded ends.

**Step 2: the hyperbolic structure.** Give all three tetrahedra the shape $y$. The products of the shape parameters around the three edges of $X$ are $1$ because $y^2 = (1-y)^3$, and the [gluing criterion](#prop:gluing-criterion), item 5, gives the complete hyperbolic structure with finite volume. By [the volume formula](#thm:ideal-tetrahedron-volume) a tetrahedron of the shape $y$ has the volume $D(y)$, the sum of the values of $\Lambda$ at its three dihedral angles. So the volumes add up to $3\,D(y)$, which is the definition of $\mathrm{V}_{5_2}$.

**Step 3: Riley's group.** The three tetrahedra can be placed in $\mathbb{H}^3$ with their ideal vertices at $\infty$ and at points of $\mathbb{Z}[u]$, where $u = 1 - y$, such that the face pairings of the table are words in Riley's two matrices and generate $\Gamma$. This is item 4 of [the triangulations of $\mathbb{H}^3/\Gamma$](#prop:five-two-four-ideal-tetrahedra): $T_0$, $T_1$, $T_2$ are its three tetrahedra, in the same order. By Poincaré's theorem the images of the three tetrahedra under $\Gamma$ tile $\mathbb{H}^3$. Mapping a point of $\mathbb{H}^3$ to the point of $T_0$, $T_1$ or $T_2$ in its orbit is a quotient map onto the glued space, which is $X$ and by step 1 the complement of $K$. The three tetrahedra form a fundamental domain of $\Gamma$, so the volume of the quotient is $3\,D(y)$. ∎
