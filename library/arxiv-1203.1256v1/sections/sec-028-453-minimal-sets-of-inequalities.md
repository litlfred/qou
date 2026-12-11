---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-028-453-minimal-sets-of-inequalities
section_title: "Minimal sets of inequalities"
section_number: 4.5.3
pages: 32-37
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
What is the structure of the set of response matrices of all circula r planar
networks? The set Ω of response matrices of circular planar netwo rks on n
nodes is a closed subset of Rn(n−1)/2 if we use the coordinates {Lij}n≥i>j≥1.
It is a semi-algebraic set, that is, deﬁned by a set of algebraic inequa lities
detLB
A ≥ 0 for the non-interlaced subsets A,B of nodes. Its interior Ω + is
deﬁned by using strict inequalities, and corresponds to the well-con nected
networks.
32
The number of inequalities deﬁning Ω is exponential in n. However there
is a smaller set of n(n − 1)/2 inequalities which deﬁnes Ω +. See below.
If we consider a topological equivalence class (deﬁned by a stub invo -
lution π) of graphs, the response matrices of networks supported on th ese
graphs form a subset Ω π ⊂ Ω, which is a subset of the boundary of Ω if
π ⁄= πwell. Ω has the structure of a cell-complex, in which the Ω π are the
cells, see Lam and Pylyavskyy [23]. Is each cell of dimension k deﬁned by k
minor inequalities (and n(n − 1)/2 −k equalities)? The answer is probably
yes, but at the moment our understanding is limited. A similar situation
where the cell structure is explicitly worked out is Postnikov [29] who deals
with totally positive/totally nonnegative matrices and the totally non nega-
tive Grassmannian.
Let us discuss here only the minimal sets of inequalities deﬁning the
set Ω +. Somewhat remarkably, there are many diﬀerent sets
( n
2
)
minor
determinants ofL whose positivity implies the positivity of all non-interlaced
minors. The situation resembles that of a cluster algebra but so far we have
been unable to ﬁnd the relevant cluster structure.
One easy-to-remember set of
(
n
2
)
minors are the central minors , de-
ﬁned as follows. Suppose ﬁrst n is odd. Deﬁne Mi,1 for 1 ≤i ≤ (n − 1)/2 to
be the minor LB
A withA = {1, 2,...,i } andB = {(n − 1)/2 + 1, (n − 1)/2 +
2,..., (n − 1)/2 +i}. Let Mi,j be the minor obtained from Mi,1 by rotating
the indices cyclically by j − 1, so that A = {j,j + 1,...,j +i} and likewise
for B.
These minors are called central minors since, if we arrange the n points
evenly spaced on a circle, and connect each element of A to the corresponding
point of B opposite it, we get a set of i parallel chords which are “central”
in the sense that they are as close to a ﬁxed diagonal of the circle as possible
while remaining disjoint from each other. See Figure 11 for an example . In
the case n is even we modify the above; deﬁne Mi,j for i even as before,
but for i odd we have, for each diagonal, two choices of positioning of the
chords to make them “most central”; choose one of these arbitra rily. These
“oﬀ-center” minors are part of our set of central minors. See Fig ure 12 for a
natural choice.
Theorem 4.12 ([21]). If the central minors {Mi,j} are positive then all non-
interlaced minors are positive.
33
Figure 11: The 21 central minors for a well-connected network on 7 nodes.
Figure 12: The 15 central minors for a well-connected network on 6 nodes.
34
The following proof is lifted directly from [21].
Proof. This follows using two identities for minors.
LetU be a matrix, and let a,b,c index some of its columns, and z,d index
some of its rows. Then it is elementary that
0 =
⏐⏐⏐⏐⏐⏐
Uz,a Uz,b Uz,c
Uz,a Uz,b Uz,c
Ud,a Ud,b Ud,c
⏐⏐⏐⏐⏐⏐
=Uz,a
⏐⏐⏐⏐
Uz,b Uz,c
Ud,b Ud,c
⏐⏐⏐⏐−Uz,b
⏐⏐⏐⏐
Uz,a Uz,c
Ud,a Ud,c
⏐⏐⏐⏐+Uz,c
⏐⏐⏐⏐
Uz,a Uz,b
Ud,a Ud,b
⏐⏐⏐⏐.
Suppose U is invertible, and let M denote its inverse. Let r1,...,r k denote
the row indices of M (and column indices of U), and c1,...,c k denote the
column indices of M (and row indices of U). Dividing through by (det U)2
and using Jacobi’s identity relating minors of a matrix to minors of its inverse,
we obtain
0 = det(Mi,j)i⁄=a
j⁄=z det(Mi,j)i⁄=b,c
j⁄=z,d−det(Mi,j)i⁄=b
j⁄=z det(Mi,j)i⁄=a,c
j⁄=z,d+det(Mi,j)i⁄=c
j⁄=z det(Mi,j)i⁄=a,b
j⁄=z,d.
Since the column z is always excluded, we may as well suppose that M
is a k × (k − 1) matrix. Then
det(Mi,j)i⁄=b
j det(Mi,j)i⁄=a,c
j⁄=d = det(Mi,j)i⁄=a
j det(Mi,j)i⁄=b,c
j⁄=d +det(Mi,j)i⁄=c
j det(Mi,j)i⁄=a,b
j⁄=d .
For example, taking M =L9,8,7,6,5
1,2,3,4 and a,b,c,d = 9, 8, 5, 4, we have
⏐⏐⏐L9,7,6,5
1,2,3,4
⏐⏐⏐ =
⏐⏐⏐L8,7,6,5
1,2,3,4
⏐⏐⏐
⏐⏐⏐L9,7,6
1,2,3
⏐⏐⏐+
⏐⏐⏐L9,8,7,6
1,2,3,4
⏐⏐⏐
⏐⏐⏐L7,6,5
1,2,3
⏐⏐⏐
⏐⏐⏐L8,7,6
1,2,3
⏐⏐⏐
.
We can denote this pictorially as
=
+
.
We call transformations of this type the “jaw move”.
For a given non-interleaved determinant interspersed with at least one
isolated node, we can take b to be one of the interspersed isolated nodes, and
35
a andc to be the ﬁrst and last of the nodes on the same side as b, and d to be
either ﬁrst or last node on the other side as b. With this choice of a,b,c,d , the
jaw move expresses the original determinant as a positive rational function of
“simpler” non-interleaved determinants, where a determinant is sim pler if it
has fewer strands, or else the same number of strands but fewer interspersed
isolated nodes.
By repeated application of the jaw rule, any non-interleaved deter minant
can be expressed as a positive rational function of non-interleave d contiguous
determinants.
The other identity that we need is based on Dodgson condensation ( and
is also called the Desnanot-Jacobi identity). It can be derived in a sim ilar
way as the jaw move, with the elementary starting identity
Uc,aUd,b =
⏐⏐⏐⏐
Uc,a Uc,b
Ud,a Ud,b
⏐⏐⏐⏐+Uc,bUd,a.
Dividing through by (det U)2 and using Jacobi’s identity, we obtain
det(Mi,j)i⁄=a
j⁄=c det(Mi,j)i⁄=b
j⁄=d = det(Mi,j)i
j det(Mi,j)i⁄=a,b
j⁄=c,d+det(Mi,j)i⁄=b
j⁄=c det(Mi,j)i⁄=a
j⁄=d.
For example, taking M =L8,7,6
1,2,3 and a,b,c,d = 8, 6, 3, 1, we obtain
⏐⏐⏐L8,7
1,2
⏐⏐⏐ =
⏐⏐⏐L8,7,6
1,2,3
⏐⏐⏐
⏐⏐⏐L7
2
⏐⏐⏐+
⏐⏐⏐L7,6
1,2
⏐⏐⏐
⏐⏐⏐L8,7
2,3
⏐⏐⏐
⏐⏐⏐L7,6
2,3
⏐⏐⏐
.
which we can denote pictorially as
=
+
.
We call transformations of this type the “condensation move”.
If both sides of the determinant are contiguous, but the crossing s are
oﬀ-center, then we can pick a and d to be the paired nodes that are most
oﬀ-center, and b and c to be the nodes next to the crossing but not in the
crossing (and closer to the center). Then after a condensation m ove, the
36
original determinant is expressed as a positive rational function of contiguous
crossings that are strictly more central. By repeated application o f such
condensation moves, any contiguous determination may be expres sed as a
positive rational function of central contiguous crossings.
The remaining case to check is for n even, with the (minimally) oﬀ-center
contiguous crossings come in pairs, of which only one is included in the b ase
cluster. Using a condensation move we can express a minimally oﬀ-cen ter
contiguous crossing in terms of its opposite minimally oﬀ-center cont iguous
crossing and central contiguous crossings as shown below
=
+
