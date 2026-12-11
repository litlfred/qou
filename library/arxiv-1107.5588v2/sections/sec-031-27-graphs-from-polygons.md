---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-031-27-graphs-from-polygons
section_title: "Graphs from polygons"
section_number: 2.7
pages: 22-25
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Here is the main result of this section.
22
Theorem 2.5. i) For any Newton polygon N there exists a minimal admissible graph G
on a torus associated with N. It produces a minimal bipartite torus graph Γ associated
with N.
ii) Any two minimal bipartite graphs on a torus associated wi th N are related by a
sequence of spider moves and shrinking / expanding of 2-valent vertices.
This result is illustrated in an example in Figure 11.
→ → →
Figure 11: Procedure for going from a convex integer polygon to a b ipartite torus graph:
1. A convex integer polygon. 2. The corresponding geodesics on a t orus. 3. Isotoping
the geodesics to a triple-crossing diagram having speciﬁed order of intersection with the
boundary of the square. 4. The resulting bipartite graph.
Proof. Let us glue a torus T from a rectangle R by identifying opposite edges. Consider
a ﬁnite collection of oriented simple loops αi on T, whose homology classes correspond
to the primitive edge vectors of N, read counterclockwise around ∂N . We choose the
loops so that the total number of intersections of any loop with an e dge of R is minimal:
this can be accomplished by starting with Euclidean geodesics (but we will isotope these
around preserving the number of intersections with R).
Since ∂N is a closed path the total homology class ∑
i[αi] represented by these loops
is zero. So the total intersection number of these loops with any ed ge of the rectangle
R is zero. Therefore we can isotope the loops, by moving them one thr ough the other,
so that the intersection points of the loops with an edge of R alternate in orientation:
outgoing loops interlaced with ingoing loops. During this isotopy we do n ot add any more
crossings of loops with ∂R, and furthermore we do not exchange two outgoing or two
ingoing loops, that is, the order of outgoing paths and the order of ingoing paths does not
change. We can do this simultaneously for all edges of R, so that the crossings of the loops
with ∂R alternate around the entire boundary of R. Note that we have not introduced
any new crossings of ”outgoing” paths or crossings of ”ingoing” pa ths, only crossings of
one outgoing and one ingoing path. Then we can apply the part 1) of T heorem 2.3, and
isotope the paths αi into a minimal triple point diagram while ﬁxing the boundary points
on ∂R.
Note that each path αi intersects the boundary with a consistent orientation (consis-
tent with being a straight geodesic). Thus no path αi can self-intersect: a ”monogon” on
T is homotopically trivial and so must either lie entirely in the interior of R (disallowed
23
by minimality of the triple point diagram) or intersect one of the sides o f R with both
orientations (disallowed by construction). Furthermore in T2 there are no parallel bigons:
such a bigon cannot lie in the interior of R by minimality of the triple point diagram,
and if it crosses the boundary, its vertices correspond to crossin gs of two outgoing or two
ingoing paths which are not present in the original geodesic path diag ram (in other words,
along any isotopy back to a straight geodesic diagram there must oc cur at some point an
uncrossing of two outgoing paths, a contradiction).
a b c c b a
Figure 12: Permuting the boundary intersections.
The components of the intersection of a loop with the interior of R will be called
strands. Thanks to the part 2) of Theorem 2.3, any two minimal trip le point diagrams
whose strands intersect ∂R in the same order are related by 2 ↔ 2 moves. We claim that
by isotoping the loops on the torus T any two minimal triple point diagrams for the same
polygonN are related by 2↔ 2 moves. Consider the set of strands intersecting an edge E
ofR. Some of these strands may be part of the same loop, or part of iso topic loops. The
relative order of intersection of these subsets of strands with ∂R is ﬁxed. However the
strands which are parts of diﬀerent non-isotopic geodesics do not have a unique relative
order along ∂R. We need to show that by isotopy and 2 ↔ 2 moves we can permute the
order of intersection of these sets of strands with E.
Let a,c be consecutive “ingoing” strands on ∂R which by the alternating property
necessarily are separated by a single “outgoing” strand b, so that a,b,c are three consecu-
tive intersections of strands with ∂R. Suppose that the strands ending at a,c cross inside
the rectangle R. We show that using 2 ↔ 2 moves and isotopy on T we can rearrange
these strands so that they intersect ∂R consecutively in the reverse order c,b,a without
changing the order of the other intersections. In other words, w e can arbitrarily permute
the “ingoing” strands by doing a sequence of these transpositions {a,c}→{ c,a} as long
as they intersect in R, and similarly for the “outgoing” strands. To accomplish this trans-
position, [Thur04] shows that we can use 2 ↔ 2 moves so that the triple point diagram
inside R has the three strands at a,b,c meeting just adjacent to the boundary (that is,
before meeting any other strands). Then one can simply isotope th is triple crossing across
the boundary which has the eﬀect of switching the intersections or der of the strands to
c,b,a as desired. See Figure 12.
Now given a triple point diagram one can construct the minimal bipartit e graph as
above. Observe that there are two diﬀerent 2 ↔ 2 move diagrams: the one is obtained
from the other by reversing the strand orientations. Resolving th eir triple intersection
24
points in the standard (counterclockwise) way, we get two element ary moves of bipartite
graphs: the spider move on Figure 13 and the move on Figure 14 which amounts to
shrinking the edge with a 2-valent (white) vertex, and expanding it t he other way.
Figure 13: This 2 ↔ 2 move amounts to a spider move of bipartite graphs.
Figure 14: This 2 ↔ 2 move amounts to collapsing the edges incident to a white 2-valent
vertex and expanding the other way.
