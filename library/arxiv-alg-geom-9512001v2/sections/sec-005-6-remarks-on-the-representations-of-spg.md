---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-005-6-remarks-on-the-representations-of-spg
section_title: "Remarks on the Representations of spg"
section_number: 6
pages: 20-22
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
In this section we review some basic facts from the representation theory that
we shall need in subsequent sections. A good reference is [13].
Denote the Lie algebra of Spg by spg. The representation theory of the group
and the Lie algebra are the same. Denote their common representation ring by
R(spg).
Choose a symplectic basis a1, . . . , ag, b1, . . . , bg of the fundamental representation
of spg. Denote by h the torus in spg consisting of matrices that are diagonal with
respect to this basis. Choose coordinates t = (t1, . . . , tg) on h so that
t · ai = tiai and t · bi = −tibi.
The subalgebra of positive nilpotents n has basis the elements Si,j, (i < j), Ti, and
Fi,j, (i̸ = j) of spg, where
Si,j(aj) = ai,
Si,j(bi) = −bj,
Si,j(other basis vectors) = 0,
Ti(bi) = ai,
Ti(other basis vectors) = 0,
Fi,j(bi) = aj,
Fi,j(bj) = ai,
Fi,j(other basis vectors) = 0.
A fundamental set of weights of spg is λj : h →R, 1 ≤j ≤g, where λj is deﬁned
by
λj(t) = t1 + t2 + · · · + tj.
The irreducible representations of spg correspond to positive integral linear com-
binations λ of the λj. Denote the irreducible representation of spg with highest
weight λ by V (λ).
The irreducible representations of spg can also be indexed by partitions α of an
integer n into ≤g parts:
n = α1 + α2 + · · · + αg
where
α1 ≥α2 ≥· · · ≥αg ≥0.
The irreducible representation corresponding to α has highest weight
t 7→
X
j
αjtj.
We shall denote the integer
g
X
k=1
αk =
g
X
k=1
k nk
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
21
by |α| or by |λ| according to whether we are using partitions or highest weights.
This can be considered as a measure of the size of the corresponding irreducible
representation; it is the smallest positive integer d such that V (λ) occurs in the dth
tensor power of the fundamental representation.
There is a notion of stability of the decomposition of tensor products and Schur
functors of representations of symplectic groups. In order to state the result, we
need to ﬁrst deﬁne the depth, δ(V ), of a representation V of spg. If the module is
irreducible with highest weight P nk λk, deﬁne δ(V ) to be the largest d such that
nd̸ = 0 — or equivalently, it is the number of rows in the corresponding Young
diagram. Deﬁne the depth of an arbitrary representation to be the maximum of
the depths of its irreducible components.
In order to discuss stability, we will need a stabilization map. When h ≥g,
deﬁne a group homomorphism
R(spg)֒ →R(sph)
by taking the irreducible representation of spg corresponding to the partition α to
the representation of sph corresponding to the same partition. Equivalently, take
the representation of spg with highest weight P nk λk to the representation of sph
with the same highest weight decomposition.
Recall that to each partition β of a positive integer n, one has a Schur functor Sβ
deﬁned on the category of representations of each group. For example, if β = [n],
then Sβ is the nth symmetric power, if β = [1n], then Sβ is the nth exterior power.
We shall denote the integer n by |β|.
The second assertion of the following stability result appears to be folklore —
the only proof I know of is in Kabanov’s thesis.
Theorem 6.1.
1. ([13, p. 424]) If V and W are representations of spg and
δ(V ) + δ(W) ≤g, then the irreducible representations and their multiplicities
occurring in the decomposition of V ⊗W is independent of g.
2. ([24] — see also [26]) If V is a representation of spg and β is a partition with
|β|δ(V ) ≤g, then the decomposition of SβV into irreducible components is
independent of g.
Remark 6.2. Some of the computations of highest weight decompositions in this
paper have been made using the computer program LiE from the University of
Amsterdam. The computations were performed for a particular g in the stable
range. The stability theorem was then used to deduce the decomposition for all g
in the stable range. Note that all such computations were checked using several
values of g in the stable range. In addition, many of the unstable computations
were done using LiE.
By composition with the canonical homomorphism
Γn
g,r →Spg(Q)
we see that each representation V of spg gives rise to a local system over Mn
g,r,
at least in the orbifold sense. It is a standard fact that each such local system
arising from an irreducible representation of spg is an admissible variation of Hodge
structure over Mn
g,r in a unique way up to Tate twist — cf. [18, (9.1)]. It can always
be realized as a variation of weight |λ|, and we shall take this as the default weight.
22
RICHARD HAIN
We would like to discuss the cohomology of Mn
g,r with coeﬃcients in such a local
system. To do this, ﬁrst choose a level l such that Γn
g,r is torsion free. Then Mn
g,r[l]
is smooth and the variation of Hodge structure V corresponding to an irreducible
representation V of Spg is deﬁned over Mn
g,r[l] and has a natural Spg(Z/lZ) action.
From the work of M. Saito [47], we know that Hk(Mn
g,r[l], V) has a canonical mixed
Hodge structure with weights ≥k + weight(V ). The action of Spg(Z/lZ) preserves
this MHS. So we can deﬁne
H•(Mn
g,r, V) = H0(Spg(Z/lZ), H•(Mn
g,r[l], V)).
as a MHS. Note that the underlying group is canonically isomorphic to H•(Γn
g,r, V ).
