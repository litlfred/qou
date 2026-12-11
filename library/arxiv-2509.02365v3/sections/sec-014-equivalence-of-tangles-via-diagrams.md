---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-014-equivalence-of-tangles-via-diagrams
section_title: "Equivalence of tangles via diagrams"
section_number: null
pages: 17-20
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Let D be a colored diagram. The rules deﬁning shadow colorings are compatible with (framed,
oriented) Reidemeister moves in the sense that applying a move to D uniquely deﬁnes the coloring
of the new diagram D′. However, this coloring may not be admissible, and here we explain how to
work around this.
Deﬁnition 2.16. Let D and D′ be colored diagrams. We say they are related by a colored Reidemeister
move if D′ is obtained from D by replacing a set of parallel strands by one of the diagrams in
Figure 7 or vice-versa. We say the move is admissible if the shadow colorings of both diagrams are
admissible.
This description of the R3 move is more convenient than the standard one because it is easier
to work with endomorphisms than general morphisms. For example, the determinant of a vector
space endomorphism can be canonically identiﬁed with a scalar (i.e. is basis-independent). This is
used in the proof of R3 invariance for both Iψ and Zψ
N along with the following technical lemma:
Lemma 2.17. A(R3) is path-connected.
⌟
Proof. The set Q ⊂SL2(C) × CP1 of decorated matrices is a complex variety. If we include the
degenerate shadow coloring with all colors 0 the space Y of all shadow colorings of D3 is Q3 × C2.
2. Tangles, octahedral decompositions, and coordinates for representations
17
(a) Rfr
1
(b) Ra
2
(c) Rb
2
(d) R+−
2
(e) R−+
2
(f) R3
Figure 7: We call replacing an appropriate number of parallel unlinked strands with one of the
diagrams above (or vice-versa) a colored Reidemeister move.
11 A complex hypersurface has real codimen-
sion 2.
Clearly Y is path-connected. The set of admissible colorings A(R3) is obtained by removing ﬁnitely
many complex hypersurfaces from Y , so it is still path-connected.11
Deﬁnition 2.18. Let D be a colored diagram with arc colors i 7→(gi, [vi]) and region colors
j 7→uj. A gauge transformation of it is a coloring of the form
(A) i 7→(h−1gih, [vih]) and j 7→h−1uj
(B) i 7→(gi, [vi]) and j 7→h−1uj
for some h ∈SL2(C). We say the new colorings are the images of type (A) and type (B) gauge
transformations by h.
It is not hard to see that the gauge transformation of a coloring is still a coloring and that the
underlying representation ρ : π(D) →SL2(C) is conjugated under a type (A) transformation and
unchanged under type (B). Any two shadow colorings with the same underlying representation are
(B) gauge-equivalent.
The letters A and B are chosen because of the picture in Figure 8: a type (A) transformation
comes from pulling a strand colored by h across and Above the diagram, while for type (B) we pull
across and Below. These are quite similar to the diagrammatic gauge transformations of Blanchet,
Geer, Patureau-Mirand, and Reshetikhin [Bla+20, Section 3.3].
Deﬁnition 2.19. Two colored diagrams D, D′ are colored isotopic if
1. their underlying tangles are framed oriented isotopic,
2. the colorings give the same log-decorated representation of the underlying tangle, and
2. Tangles, octahedral decompositions, and coordinates for representations
18
D
h
D′
h
(a) D′ is obtained from D by a type (A) gauge transformation by h.
D
h
D′′
h
(b) D′′ is obtained from D by a type (B) gauge transformation by h.
Figure 8: Graphical description of gauge transformations. The thick strands represent bundles of
incoming and outgoing segments (possibly empty) with arbitrary colorings.
D
(a) I ⨿D
D
(b) D ⨿I
Figure 9: Stabilizations of a diagram D. The thick strands represent collections of incoming and
outgoing segments.
3. they have the same shadow coloring of their topmost region (hence of every region).
It is obvious that diagrams related by a sequence of admissible colored Reidemeister moves are
colored isotopic. Unlike the usual situation in knot theory the converse may not hold. The problem
is that even if D and D′ are admissible every sequence of Reidemeister moves between them might
involve an inadmissible diagram. Following Blanchet, Geer, Patureau-Mirand, and Reshetikhin
[Bla+20] we overcome this problem by extending our allowed diagram moves to include gauge
transformations. Because a gauge transformation by h can be represented by pulling a strand
colored by h across a diagram (a sequence of R3 moves) so we simply need to allow adding extra
untangled strands.
Deﬁnition 2.20. Let D be a colored tangle diagram. A stabilization of D is a disjoint union of D
with a single strand I with an arbitrary admissible coloring, as in Figure 9. A destabilization is the
inverse operation that removes a single unlinked strand from the top or bottom of a diagram.
Theorem 2.21. Any colored isotopic SL2(C)-colored log-decorated tangle diagrams D and D′ are
related by a stabilization, a sequence of admissible Reidemeister moves, and a destabilization.
⌟
2. Tangles, octahedral decompositions, and coordinates for representations
19
+
−
−
+
+
−
−
+
Figure 10: Signs for the contributions of the segment parameters to the squared longtidue.
Proof. It suﬃces to prove a version of [Bla+20, Theorem 5.4]: if D and D′ are colored isotopic then
there is a common stabilization so that I ⨿D and I ⨿D′ are lined by a sequence of admissible
colored Reidemeister moves.
To prove this we need to ﬁnd a color to assign to I. Parametrize possible colors by the set
Y =

(g, v)

 g ∈SL2(C), v ∈C2, vg = mv for some m ∈C
	
.
It is clearly an algebraic set in some Cn, but certain elements of Y are inadmissible. For example,
we can exclude
Z = {(g, v) ∈Y | v = (0, 0)}
since we do not allow (0, 0) as a region color. There are also excluded sets coming from the isotopy.
We show that in total there are ﬁnitely many excluded sets W, W ′, W ′′, each of which is a union of
ﬁnitely many hypersurfaces. We can then choose
h ∈Y \ (Z ∪W ∪W ′ ∪W ′′) .
This set is nonempty because Y is not a ﬁnite union of hypersurfaces.
Consider the diagram eD obtained by pulling I across I⨿D as in a type (A) gauge transformation.
Choose a sequence of Reidemeister moves
I ⨿D = D0
Ω1
−−→D1
Ω2
−−→· · ·
Ωn
−−→Dn = eD
linking I ⨿D and eD. For each Ωi let Xi be the subset of points h ∈Y where the move Ωi is
inadmissible. Set W = S
i Xi. It is clear that W is a ﬁnite union of hypersurfaces, and if h̸ ∈W
(or Z) then we can gauge-transform D by h.
There is a similar set W ′ from connecting I ⨿D′ to eD′ via some chosen sequence of moves.
Finally there is a set W ′′ coming from the isotopy between eD and eD′. It is clear each is a ﬁnite
union of hypersurfaces.
