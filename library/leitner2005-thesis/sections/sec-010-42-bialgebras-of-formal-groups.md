---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-010-42-bialgebras-of-formal-groups
section_title: "Bialgebras of Formal Groups"
section_number: 4.2
pages: 35-41
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Bialgebras of Formal Groups
In this section we will assume that G is a smooth ﬁnite dimensional connected formal
group over k, a commutative ring with unity.
Remark 4.2.1. If A is a topological k-algebra, then we may form the continuous
linear dual:
A∗c := Homc
k(A, k)
where k is considered to have the discrete topology. We have a natural pairing:
A∗c × A
⟨, ⟩
/ k
(X, x) 
/ ⟨X, x⟩= X(x)
Deﬁnition 4.2.2.
Let k be a commutative ring with one. Let C be one of the following categories:
• The category of k-modules with the usual tensor product and usual mor-
phisms.
• The category of proﬁnite-k-modules with the completed tensor product
and continuous morphisms. We consider k with its discrete topology.
For brevity, let us denote by ⊗the indicated tensor product of each category.
4.2.2.1 We say that a triple (A, µ, e) is an algebra (over C) if A is an object of
C, and
• multiplication µ : A⊗A→A
• unit e : k→A
35
are morphisms which satisfy:
A⊗A⊗A
µ⊗idA /
idA⊗µ

A⊗A
µ

(Associativity)
A⊗A
µ
/ A
and:
A⊗A
µ

(Unit)
k⊗A
e⊗idA
;v
v
v
v
v
v
v
v
v
$I
I
I
I
I
I
I
I
I
I
A⊗k
idA⊗e
eJJJJJJJJJJ
ysssssssssss
A
4.2.2.2 We say that a triple (A, ∆, η) is a co-algebra (over C) if A is an object
of C, and
• co-multiplication ∆: A→A⊗A
• unit η : A→k
satisfy the diagrams of (Def. 1) with arrows reversed, µ replaced by ∆, and e
replaced by η.
4.2.2.3 Let (A, µ, e) be the data of an algebra. The product algebra structure
for A is the data (A⊗A, µ2, e2) where:
• µ2 := (µ⊗µ) ◦(idA⊗τ⊗idA)
• τ : A⊗A→A⊗A is the transposition map τ(a⊗b) = b⊗a
• e2 : T→A⊗A is the map induced by the universal mapping property of
products
By abuse of notation, we often denote the multiplication map of A⊗A simply
by µ and similarly for e.
4.2.2.4 Suppose that (C, ∆, η) makes C into a co-algebra, and (C, µ, e) makes C
into an algebra. We say that (C, ∆, η, µ, e) is a bi-algebra (or bigebra) if ∆and
η are morphisms of algebras. Here C⊗C is given the product algebra structure.
Equivalently we have that µ and e are morphisms of co-algebras (c.f. [23, 3.1],
[1]).
Remark 4.2.3.
36
4.2.3.1. We now return to some generalities on formal groups. We do not assume
them to be one-dimensional nor commutative nor do we assume that we are
working over a ﬁeld.
We may think of k[[G]] as the k-algebra of functions on G which comes equipped
with the map k,→k[[G]] and the multiplication map µ : k[[G]] ˆ⊗2→k[[G]]. We also
have separately the co-multiplication map m : k[[G]]→k[[G]] ˆ⊗2 and the evaluation
map (or co-unit) ev : k[[G]]→k. The triple (k[[G]], m, ev) is a k-co-algebra.
As a formal group is a group object in the category of formal varieties, this
means, on the level of formal functions, that m and ev are required to be
(continuous) k-algebra maps. Thus, we have that k[[G]] is in fact a topological
k-bialgebra. The additional structure of the antipode inv makes k[[G]] into a
topological k-Hopf algebra.
4.2.3.2. One can verify that the bialgebra structure of k[[G]] induces a bialgebra
structure on its continuous linear dual. Here the algebra structure is given as
the transpose of the co-algebra structure of k[[G]] and the co-algebra structure
is given as transpose of the algebra structure of k[[G]].
Deﬁnition 4.2.4.
Let G be a (ﬁnite dimensional smooth connected) formal group over k.
4.2.4.1 The bialgebra k[[G]] is the contravariant bialgebra of G.
4.2.4.2 The bialgebra of distributions of G (supported at the identity) (also called
the co-variant bialgebra or hyperalgebra) is the continuous linear dual to k[[G]],
which we denote Dist(G).
Remark 4.2.5.
We will need a detailed understanding of the structure of the co-variant bi-
algebra Dist(G) of a formal group We will take up a more detailed description
of Dist(G) in the following section, but take the time to recall some generalities
here. More details may be found in [5, II.10],[14, I.7],[4, II.4.6] at varying levels
of abstraction.
4.2.5.1. The topology of k[[G]] induces an increasing ﬁltration on Dist(G), so
that if we deﬁne:
Distn(G)
:=
Homk(k[[G]]/mn+1, k)
37
we have:
Dist(G)
=
Homc
k(k[[G]], k)
=
Homk(lim
←−
n
k[[G]]/mn, k)
=
lim
−→
n
Homk(k[[G]]/mn, k)
=
lim
−→
n
Distn(G)
We note that the the unit and co-unit maps give a splitting Distn(G) = k ⊕
Distn
+(G) where we may identify:
Distn
+(G) = Homk(m/mn+1, k)
4.2.5.2. Let us return to the zero characteristic setting and suppose, for example,
that G is a local Lie group with Lie algebra Lie(G). We may obtain from G
a proﬁnite k-algebra k[[G]] by completing the algebra of functions of G at its
identity element. The multiplication map G × G→G, together with inv : G→G
and e : {point}→G, induces the structure of a co-group object on k[[G]]. We
have canonical identiﬁcations (c.f. [14, 7.10], [4, II.6.1]).
Dist1
+(G)
=
Lie(G)
Dist(G)
=
ULie(G)
Deﬁnition 4.2.6.
4.2.6.1 We say that a (C, ∆, η), a k-co-algebra, is co-commutative if ∆◦τ = ∆
where τ : C⊗C→C⊗C is the transposition map τ(a⊗b) = b⊗a.
4.2.6.2 Suppose that A is a free k-module such that for some indexing set A we
have a k-basis given by some φI as I ranges over all multi-indices (with ﬁnite
support) in the indexing set A. Let A be a k-bi-algebra with a co-commutative
co-multiplication ∆. We say that A has a sequence of divided powers (DVPS)
{φI} if:
∆(φI) =
X
J+K=I
φJ⊗φK
We also say that A (with the φI) is a DVPS-bialgebra
We recall one ﬁnal characterization of a formal group in this context:
Proposition 4.2.7. [Cartier Duality] (c.f. [5, I.2.13]) Let k be either a Q-algebra or
an Fp-algebra. We have an equivalence of the following categories:
38
• The category of group objects on the category k-algebras with a divided power
sequence
• The category of co-commutative co-group objects on the category of reduced in-
ﬁnitesimal proﬁnite k-algebras A
Remark 4.2.8. We recall that for a formal group G the co-multiplication map ∆
of Dist(G) is obtained as the transpose of the multiplication map of k[[G]]. If we
have chosen a coordinate system x = {x1, . . . , xn} for G, we may identify k[[G]] =
k[[x1, . . . , xn]]. Then one may verify (c.f. [5, I.2.1] and [5, II.2.6] and [5, II.3.1]) that
Dist(G) is a free k-module with basis given by {δI} where I ranges over multi-indices
on the set {1, . . . , n}:
Dist(G) = k⟨δI⟩
and where δI ∈Dist(G) is deﬁned by:
δI(xJ) :=
 1
I = J
0
I̸ = J
for all multi-indices J on the set {1, . . . , n} and for xJ := xJ1
1 · · · xJn
n .
If µ : k[[G]] ˆ⊗2→k[[G]] is the multiplication of formal functions, we have that:
∆(δI)
=
X
J,K
⟨∆(δI), xJ⊗xK⟩δJ⊗δK
=
X
J,K
⟨δI, µ(xJ⊗xK)⟩δJ⊗δK
=
X
J,K
⟨δI, xJ+K⟩δJ⊗δK
=
X
J+K=I
δJ⊗δK
so that δI forms a sequence of divided powers for Dist(G).
Deﬁnition 4.2.9.
4.2.9.1 Let G be a formal group over k and x = {x1, . . . , xn} a coordinate
system for G. Then the basis {δI} of Dist(G) appearing in (Rmk. 4.2.8) is
called the additive basis (or privileged basis) of Dist(G) with respect to x.
4.2.9.2 Let G be a formal group over k and let {δI} be some choice of an additive
basis for Dist(G) with respect to x = {x1, . . . , xn}. We deﬁne the total degree
of δI to be:
|δI| :=
X
1≤i≤n
Ii
39
Remark 4.2.10. Let G be a formal group over k and let {δI} be some choice of an
additive basis for Dist(G) with respect to x = {x1, . . . , xn}. We now are able to give
a new characterization for the ﬁltration:
Dist(G) =
[
n≥0
Distn(G)
Namely that:
Distn(G) := {
X
|I|≤n
cIδI | cI ∈k}
40
5.
