---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-074-63-the-cube-recurrence-discrete-cluster-integrab
section_title: "The cube recurrence discrete cluster integrable system"
section_number: 6.3
pages: 63-64
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Let us apply the construction of Section 6.2 to the honeycomb grap h on a torus. In this
case there are three families of parallel zig-zag loops. Moving cyclica lly one of the families
we get a cluster automorphism. We show that its action on the B-variables is given by
the so-called cube recurrence [CS04], also known as the discrete BKP equation or
Hirota-Miwa equation , which goes back to the work of Miwa [Miwa82], see also [BS].
A function a : Z3→ C satisﬁes the cube recurrence if
ax+1,y+1,z+1ax,y,z =ax+1,y,zax,y+1,z+1 +ax,y+1,zax+1,y,z+1 +ax,y,z+1ax+1,y+1,z. (62)
Note that if a is deﬁned and nonzero for 0 ≤x +y +z≤ 2 then equation (62) deﬁnes it
for x +y +z = 3, also for x +y +z =−1, and by iteration for all ( x,y,z )∈ Z3.
/LParen1/Minus1,/Minus1,2/RParen1/LParen10,0,2/RParen1
/LParen10,/Minus1,2/RParen1/LParen10,/Minus1,1/RParen1/LParen11,0,1/RParen1
/LParen11,/Minus1,1/RParen1/LParen11,/Minus1,0/RParen1/LParen12,0,0/RParen1
/LParen1/Minus1,0,1/RParen1/LParen10,1,1/RParen1
/LParen10,0,1/RParen1/LParen10,0,0/RParen1/LParen11,1,0/RParen1
/LParen11,0,0/RParen1/LParen11,0,/Minus1/RParen1/LParen12,1,/Minus1/RParen1
/LParen1/Minus1,1,0/RParen1/LParen10,2,0/RParen1
/LParen10,1,0/RParen1/LParen10,1,/Minus1/RParen1/LParen11,2,/Minus1/RParen1
/LParen11,1,/Minus1/RParen1/LParen11,1,/Minus2/RParen1/LParen12,2,/Minus2/RParen1
Figure 35: Vertex and face labeling for the cube recurrence.
LetG be the honeycomb graph, thought of as a resistor network. Vert ices of G are the
orthogonal projection to the plane {x +y +z = 0} of the set {(x,y,z )∈ Z3|x +y +z =
0 or 2}; edges connect vertices whose coordinate sum is 0 to those neare st neighbors whose
coordinate sum is 2. We can likewise index faces of G by (x,y,z ) satisfying x +y +z = 1.
See Figure 35. Let Vk be the set of vertices or faces with x +y +z =k.
Assign variables Bx,y,z to the vertices and faces of G.
Perform a Y− ∆ move at each vertex vx,y,z where x +y +z = 0. The graph becomes
the regular triangulation with vertices at V2, faces at V1 and new faces at V3. Using (61),
the B-value at a new face is obtained from (62). See Figure 36.
63
Next, perform ∆ −Y moves on all faces in V1. The resulting graph is again a honey-
comb, with vertices V2,V 4 and faces at V3. Iterating this procedure we produce variables
Bx,y,z for all (x,y,z )∈ Z3 and these variables satisfy the cube recurrence.
Equivalently, we can look at zig-zag strands and move cyclically one of the families of
parallel zig-zag strands, say the vertical ones on Figure 35. Then each strand will cross
two diﬀerent sets of crossings of other two familes, which can be th ought of as the vertices
of the grid, resulting into Y− ∆ and ∆ −Y moves described above.
By Lemma 5.11, the composition B of these Y−∆ moves and ∆ −Y moves is a cluster
automorphism, i.e. an element of the cluster modular group, of the d imer model phase
space assigned to the graph G. Therefore it gives rise to a discrete cluster integrable
system, with the discrete time evolution given by B. Thanks to (61), the cube recurrence
is obtained by restricting the cluster automorphism B to the isotrop ic subvarietyB.
Figure 36: Steps of the cube recurrence. The black dots are the v ertices vx,y,z with
x +y +z = 0.
