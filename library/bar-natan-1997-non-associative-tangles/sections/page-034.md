---
doc_id: bar-natan-1997-non-associative-tangles
doc_title: "Non-associative tangles"
section_id: page-034
section_title: "Page 34"
section_number: null
pages: 34-34
source_pdf: bar-natan-1997-non-associative-tangles.pdf
source_sha256: e0dc094cec9aab7f
toc_source: undetermined
doc_brief: "Non-associative tangles — Following Drinfel’d, Kontsevich and Piunikhin, we study the iterated integral expression for the holonomy of the formal Knizhnik-Zamolodchikov con- nection, ﬁnding that by"
---
34
DROR BAR-NATAN
3(12)
(32)1
2(13)
2(31)
3(21)
(31)2
(13)2
1(32)
(23)1
1(23)
(12)3
(21)3
Figure 8. The third commuto-associahedron CA3. It is
made by gluing three sets of a square and two hexagons
each into a 12-gon. Only one of these sets is shaded in
the ﬁgure; the other two are obtained from it by rotations
by 60◦and 120◦respectively. Topologically, the result is
a circle with three disks glued in, and has the homotopy
type of a wedge of two spheres.
classes can also be used to obtain relations between µ and ψ, but the relations thus
obtained turn out to be not interesting — they all turn out to be consequences of
lemma 3.4. In other words, in section 5 we’ve used all the relations between µ and ψ
that we could generate using our technique.
Notice, however, that ﬁgures 4–7 contain a little more information than just a class
in H2(CAn) for some n; they also contain information about the the orientations of
the crossings involved (disguised as the orientations of the 1-cells marked by a variant
of R). It is therefore not a-priori clear that every class in H2(CAn) corresponds to
a relation between µ and ψ; even the distinction between ψ+ and ψ−is lost in the
commuto-associahedrons.
Notice also that our deﬁnition is somewhat diﬀerent than the 2-skeletons of Kapra-
nov’s permutoassociahedrons [11]. For example, his KP3 is just a planar 12-gon, as
opposed to our CA3 which is a wedge of two spheres. I do not know if there is a
natural way to add higher dimensional cells to our CAn in a way similar to [11].
7. Some computations
Starting up mathematica [29], loading a deﬁnitions ﬁle (available at [4]) and testing
the 4T relation:
Mathematica 2.2 for SPARC
Copyright 1988-93 Wolfram Research, Inc.
-- Open Look graphics initialized --
In[1]:= << NAT.m
In[2]:= t[1,3]**t[1,2] + t[1,3]**t[2,3] - t[2,3]**t[1,3]
Out[2]=
t12t13
Basing the induction and setting Φm,1 to be as in (20):
In[3]:= {R[1]=1+t[1,2]/2, Phi[1]=1}
