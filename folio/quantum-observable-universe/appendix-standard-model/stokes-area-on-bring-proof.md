The idea is that closed fields have no flux through any face, so the first two entries of every face holonomy vanish. What the surface leaves behind sits in the centre, where the order of the factors no longer matters.

*Item 1.* The product of the first two edges is $(a_{01} + a_{12},\, b_{01} + b_{12},\, a_{01} b_{12})$. Since $a$ and $b$ are closed, the edge $02$ carries $(a_{01} + a_{12},\, b_{01} + b_{12},\, 0)$. The two differ by the central factor $E_{13}(a_{01} b_{12})$.

*Item 2.* Item 1 gives the holonomy of each face. Central elements multiply by adding, and conjugation does not move them, so carrying the face $123$ to the vertex $0$ changes nothing. With $a_{02} = a_{01} + a_{12}$ and $b_{13} = b_{12} + b_{23}$ both sides are $E_{13}(a_{01} b_{12} + a_{01} b_{23} + a_{12} b_{23})$.

*Item 3.* The first two entries of $U_3(R)$ add under multiplication, so along any path they are the sums of $a$ and of $b$. Around a pentagon they vanish, and its holonomy is central.

Now go from the base point to a pentagon, around it, and back the same way. Written one after another in a suitable order, the $24$ loops made like this form a word in the $60$ edges. Cancel every edge that is followed by its reverse. What remains is the word that the product of the four commutators of $A_j$ and $B_j$ gives after the same cancelling. This is a finite check on the map. Since the reversed edge carries the inverse matrix, equal words have equal holonomies, in this group as in any other. It is the discrete form on Bring's map of Yekutieli's non-abelian Stokes theorem \cite{yekutieli2015}.

On the side of the pentagons the way there and back does nothing to a central element, the centres add, and every pentagon occurs once. On the side of the handles, the commutator of $(x, y, w)$ and $(x', y', w')$ is $E_{13}(x y' - x' y)$, and here $x, x'$ are the sums of $a$ along $A_j$ and $B_j$, and $y, y'$ those of $b$. $\square$
