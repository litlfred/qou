---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-013-15-the-universal-connection
section_title: "The Universal Connection"
section_number: 15
pages: 50-53
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
In this section we construct a universal connection form
eω ∈E•(Torelli space) b⊗Gr• tn
g,r
with “scalar curvature” on Torelli space when g ≥3. Here E•(X) denotes the C∞
de Rham complex of a smooth manifold X, and b⊗the completed tensor product.12
This is the analogue of the universal connection
X
ij
d log(zi −zj) Xij ∈E•(Xn) ⊗Gr• pn
11A direct proof of the lemma can be given — cf. the proof of [17, (4.6)].
12The completed tensor product E•(X) b⊗Gr• g is deﬁned to be the inverse limit
lim
←E•(X) ⊗Gr• g/ ⊕l≥m Grl g.
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
51
Braid Groups
Mapping Class Groups
Comments
Bn
Γg
the group of interest
Σn
Spg(C)
a semi-simple algebraic
group G
ρ : Bn →Σn
ρ : Γg →Spg(C)
homomorphism
to
G
with dense image
Σn
Spg(Z)
the image of ρ, an arith-
metic group
Pn
Tn
the kernel of ρ, a resid-
ually torsion free nilpo-
tent group
Pn
Ug
prounipotent radical of
the relative completion
Bn →Σn ⋉Pn
Γg →Gg ∼
= Spg(C) ⋉Ug
the relative completion
Pn
Tg
the unipotent comple-
tion of the kernel of ρ
id : Pn →Pn
Tg →Ug
the homomorphism to
the prounipotent radi-
cal
pn
tg
the pronilpotent Lie al-
gebra corresponding to
ker ρ
Gr• pn = L(H1(Pn))/R
Gr• tg = L(H1(Tg))/R
quadratic presentations
as graded Lie algebras
in the category of rep-
resentations of G

[Xij, Xkl], [Xij, Xik + Xjk]
	
V (λ6), V (λ4), V (λ2), V (λ2 + λ4)
the quadratic relations
Xn := Cn −{fat diagonal}
Hg := Torelli space
the classifying space of
the kernel of ker ρ
Yn := Σn\Xn
Mg = Spg(Z)\Hg
the classifying space of
the group of interest
P
ij wij Xij ∈E•(Xn) ⊗Gr• pn
ω ∈E•(Hg) b⊗Gr• tg
the “universal (projec-
tively) ﬂat connection”
on the classifying space
of ker ρ
for the braid group Pn. Here Xn denotes the classifying space
Cn −{fat diagonal}
of the pure braid group, (z1, . . . , zn) its coordinates, and pn the Malcev Lie algebra
associated to Pn. A reasonably precise dictionary between the case of braid groups
and the absolute mapping class groups Γg is given in the table.
52
RICHARD HAIN
Question 15.1. The Lie algebra Gr• pn has interesting ﬁnite dimensional represen-
tations; namely those associated to Hecke algebras. Are there analogous represen-
tations of Gr• tn
g,r where the canonical central Ga acts via scalar transformations?
These should lead to interesting projective representations of Γn
g,r.
We now give the construction of the connection. First recall that Torelli space
Hn
g,r is the quotient of the Teichm¨uller space associated to Γn
g,r by T n
g,r. It is the
moduli space of isomorphism classes of (n + r + 2g + 1)-tuples
(C; x1, . . . , xn; v1, . . . , vr; a1, . . . , ag, b1, . . . , bg)
where C is a compact Riemann surface of genus g, x1, . . . , xn are n marked points,
v1, . . . , vr are r marked tangent vectors, and a1, . . . , bg is a symplectic basis of
H1(C, Z). Since T n
g,r is torsion free and Teichm¨uller space is contractible, Hn
g,r is
the classifying space of T n
g,r.
The bulk of the work needed for the construction of the connection has already
been done in [19, §14]. Fix a point x ∈Mn
g,r. It follows from [19, §14.2] that there
is a 1-form
ω ∈E•(Hn
g,r) b⊗GrW
• un
g,r
which is integrable and is Spg(Z) invariant in that
s∗ω = Ad(s) ω
(30)
for all s ∈Spg(Z). That is, if
ω =
X
I
wIXI, where wI ∈E1(Hn
g,r) and XI ∈GrW
• un
g,r,
then for all s ∈Spg(Z),
X
I
(s∗wI)XI =
X
I
wI(XI · s−1)
where X · s denotes the canonical action of s ∈S on X ∈un
g,r. This should be
compared with the case of braids where the corresponding formula is easily veriﬁed
— cf. [19, (14.6)].
Since there is a canonical isomorphism
un
g,r(x) ∼=
Y
l≥1
GrW
−l un
g,r(x)
this form gives rise to a ﬂat connection on the trivial right Un
g,r principal bundle
Hn
g,r × Un
g,r →Hn
g,r.
Note that Spg(Z) acts on this bundle via the diagonal action. The composite
Un
g,r →Hn
g,r →Mn
g,r
is a left principal Spg(Z)⋉Un
g,r bundle (in the orbifold sense.) The invariance condi-
tion (30) means that the connection deﬁned by ω is invariant under the Spg(Z)⋉Un
g,r
action. The monodromy yields a representation
Γn
g,r →Spg(C) ⋉Un
g,r(x)
As proved in [19, §14.2], this is the C form of the completion of Γn
g,r with respect
to the canonical homomorphism Γn
g,r →Spg(C).
Since the sequence
0 →Ga →tn
g,r →un
g,r →0
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
53
splits canonically over C (given the choice of the base point x), ω has a canonical
lift
eω ∈E•(Hn
g,r) b⊗GrW
• tn
g,r
to GrW
• tn
g,r. This form is not integrable, but since ω is integrable, the curvature of
eω takes values in the central Ga. It also has the invariance property (30).
We will say that a representation φ : GrW
• tn
g,r →End(V ) is projective if the image
of Ga consists of scalar matrices. If V is an Spg module and φ is Spg equivariant,
then φ should integrate to a homomorphism
Γn
g,r →PGL(V ),
at least when φ is “suﬃciently small,” since, in this case, the composite
ωφ ∈E•(Xn) ⊗End(V )/scalars,
an inﬁnite sum, should converge to an integrable 1-form. The equivariance of φ
implies that ωφ has the invariance property (30), leading to a projectively ﬂat
bundle over Mn
g,r with ﬁber V over the base point x.
