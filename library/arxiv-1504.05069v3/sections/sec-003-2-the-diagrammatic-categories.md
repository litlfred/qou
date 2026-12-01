---
doc_id: arxiv-1504.05069v3
doc_title: "Super q-Howe duality and web categories"
section_id: sec-003-2-the-diagrammatic-categories
section_title: "The diagrammatic categories"
section_number: 2
pages: 6-9
source_pdf: 1504.05069v3.pdf
source_sha256: a05a9557b19fadfa
toc_source: outline
---
In the present section we introduce the category ∞-Webgr and its quotient N-Webgr.
These provide diagrammatic presentations of ˇH and its quotient categories glN-Modes re-
spectively. Other subquotients of∞-Webgr areN-Webg andN-Webr (and later in Section 5,
N|M-Webgr) which are related to categories studied in [3] and [25] respectively.
2.1. Deﬁnition of the category ∞- Webgr and its subquotients. We ﬁrst introduce the
free green–red web category∞-Webf
gr. To this end, we denote by X the set
X =Xb∪Xg∪Xr ={0b, 1b}∪{ 2g, 3g,... }∪{ 2r, 3r,... },
where we think of the elements of Xb as being colored black, of the elements of Xg as being
colored green and of the elements of Xr as being colored red. We usually omit the subscripts,
since the colors on the boundary can be read oﬀ from the diagrams.
Deﬁnition 2.1. The free green–red web category, which we denote by∞-Webf
gr, is the cate-
gory determined by the following data.
• The objects of ∞-Webf
gr are ﬁnite (possibly empty) sequences ⃗k∈ XL with entries
from X for some L∈ Z≥0, together with a zero object. We display the entries of ⃗k
ordered from left to right according to their appearance in ⃗k.
• The morphism space Hom ∞-W ebf
gr
(⃗k,⃗l) from ⃗k to ⃗l is the Cq-vector space spanned
by isotopy classes7 of planar, upward-oriented, trivalent graphs with edges labeled by
positive integers and colored black, green or red, with bottom boundary ⃗k and top
boundary⃗l. More precisely, we only allow webs that can be obtained by composition
◦ (vertical gluing) and taking the monoidal product ⊗ (horizontal juxtaposition) of
the following basic pieces (including the empty diagram).
7We require that isotopies preserve the upward orientations and the boundary of green–red webs.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 7
Let k,l∈ Z≥2, then the generators are
(2-1)
0
0
,
1
1
,
k
k
,
k
k
,
k+l
k l
,
k+l
k l
,
k+l
k l
,
k+l
k l
called (from left to right) empty identity , black identity , green identity, red identity,
green merge, green split, red merge and red split, together with (here k,l∈ Z≥0)
(2-2)
k+1
k 1
,
k+1
k 1
,
l+1
1 l
,
l+1
1 l
,
l+1
1 l
,
l+1
1 l
,
k+1
k 1
,
k+1
k 1
called mixed merges and mixed splits respectively. (We also include versions of these
involving edges labeled 0 which we, as in (2-1), do not illustrate.)
We call webs obtained by composition of generators with only black and green edges or only
black and red edges monochromatic, cf. (2-3). 3
Remark 2.2. Note the following conventions and properties of ∞-Webf
gr.
• The category is Cq-linear, i.e. the spaces Hom ∞-W ebf
gr
(⃗k,⃗l) are Cq-vector spaces and
the composition◦ is Cq-bilinear. Moreover, the category is monoidal by juxtaposition
⊗ of objects and morphisms. ⊗ is also Cq-bilinear on morphism spaces.
• It is sometimes convenient in illustrations to allow green and red edges with label 1.
By convention, these edges are to be read as being black:
(2-3)
1
1
=
1
1
=
1
1
and
2
1 1
,
2
1 1
,
2
1 1
,
2
1 1
are generators. For example, the diagrams on the right are obtained by setting k = 1
or l = 1 in (2-2).
• The reading conventions for all webs are from bottom to top and left to right : if u,v
are two webs, then v◦u is obtained by gluing v on top of u and u⊗v is given by
putting v to the right of u. Moreover, if any of the top boundary labels of u diﬀers
from the corresponding bottom boundary label of v, then, by convention, v◦u = 0.
• Forj∈ Z≥1, we deﬁne the so-called monochromaticF (j)1(k,l) and E(j)1(k,l)-ladders as
(2-4) F (j)1(k,l) =
k l
k−j l+j
j
, E (j)1(k,l) =
lk
l−jk+j
j
and analogously in red. (The notation 1 (k,l) is motivated by the “dual side” as we will
see in Section 3.1. For the green–red web calculus it is just a shorthand to indicated
the underlying objects.) Sometimes we draw such ladder rungs horizontally. We also
8 D. TUBBENHAUER, P. VAZ, AND P. WEDRICH
have the mixed F 1(k,l) and E1(k,l)-ladders
(2-5) F 1(k,l) =
k l
k−1 l+1
1
, E 1(k,l) =
lk
l−1k+1
1
and similarly by exchanging green and red. Note that the ladders from (2-4) exist for
all j∈ Z≥1, while the mixed ladders from (2-5) exist only for j = 1.
• We usually omit the object 0 as well as edges labeled 0 from illustrations, cf. (2-1).
Deﬁnition 2.3. The green–red web category∞-Webgr is the quotient of ∞-Webf
gr obtained
by imposing the following local relations on morphisms. The monochromatic relations, which
hold for green webs as well as for red webs: (co)associativity
(2-6)
h k
h+k
l
h+k+l
=
lk
k+l
h
h+k+l
,
lk
k+l
h
h+k+l
=
h k
h+k
l
h+k+l
where we use the shorthand notation from (2-3) if some of the labels are 1. Next, the digon
removal relations
(2-7)
k+l
k+l
k l =
[k +l
l
]
k+l
k+l
for which k and l might be 1. In these relations the s,t -quantum binomial is given by[s
t
]
= [s][s− 1]··· [s−t + 2][s−t + 1]
[t]! ∈ Cq.
Here [s] = qs−q−s
q−q−1 ∈ Cq is the quantum number and [t]! = [1][2]··· [t]∈ Cq is the quantum
factorial for s∈ Z and t∈ Z≥0. Finally, the square switch relations
(2-8)
k l
k−j1+j2 l+j1−j2
k−j1 l+j1
j1
j2
=
∑
j′≥0
[k−j1−l +j2
j′
]
k l
k−j1+j2 l+j1−j2
k+j2−j′ l−j2+j′
j2−j′
j1−j′
Here we allow j1 or j2 to be 1 (we will get mixed square switch relations, with one green and
one red side, in Lemma 2.10).
To write these relations in a uniform manner, we allow negative labels on edges and set
webs with such edges equal to zero.
SUPER q-HOWE DUALITY AND WEB CATEGORIES 9
The deﬁning relation between green and red edges is
(2-9) [2]
1 1
1 1
=
1 1
1 1
2 +
1 1
1 1
2
which we call the dumbbell relation. 3
Remark 2.4. The category∞-Webgr is symmetric under exchanging green and red. In the
following we will often refer to this symmetry to shorten arguments.
Deﬁnition 2.5. The category N-Webgr is the quotient category obtained from the category
∞-Webgr by imposing the exterior relations, that is,
(2-10) k = 0 , if k>N.
The exterior relations hold only for green edges. These relations mean that any web u with a
green edge labeled k>N is zero. In contrast, red edges labeled k>N are usually not zero.
The sorted web category N-Websort
gr is the full (non-monoidal) subcategory of N-Webgr
whose object set consists of ⃗k∈ XL with no red boundary point left of a green boundary
point: if ki∈Xr for some i, then k>i∈Xb∪Xr. 3
Remark 2.6. The relations (2-10) are diagrammatic versions of
⋀>N
q CN
q ∼= 0.
Deﬁnition 2.7. The category N-Webg is the subcategory of N-Webgr consisting of only
black and green objects and whose morphism spaces are spanned as Cq-vector spaces by webs
that contain only black or green edges.
Similarly, the categoryN-Webr is the subcategory of N-Webgr consisting of only black and
red objects and whose morphism spaces are spanned as Cq-vector spaces by webs that contain
only black or red edges.
We call these categories monochromatic. 3
Remark 2.8. We will see in Corollary 2.16 that N-Webg is equivalent to the web cate-
gory given in [3, Deﬁnition 2.2] (without tags and downward-pointing arrows). The category
N-Webr is a generalization of the one given in [25, Deﬁnition 1.4]. In fact, Proposition 2.15
shows that both monochromatic subcategories are full in N-Webgr.
