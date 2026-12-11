---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-009-41-formal-group-laws
section_title: "Formal Group Laws"
section_number: 4.1
pages: 30-35
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Formal Group Laws
Deﬁnition 4.1.1.
4.1.1.1 An n-dimensional formal group law is a system of power series F =
{Fi}n
i=1 in k[[x1, . . . , xn, y1, . . . , yn]] = k[[x, y]] of the form
Fi(x, y) = xi + yi +
X
J,K
ci
J,KxJyK
where we impose the conditions:
(a) ci
J,K = 0 if J or K = 0
(b) The Fi are assumed to satisfy the associativity condition:
F(x, F(y, z)) = F(F(x, y), z)
4.1.1.2 We say that a formal group law F is commutative if ci
J,K = ci
K,J for all
i and all J, K.
4.1.1.3 A morphism φ of formal group laws F and G is an n-tuple φ = {φi}n
i=1
of power series φi ∈k[[x]] such that:
F(φ(x), φ(y)) = φ(G(x, y))
4.1.1.4 If F is a formal group law, then the map ev : k[[x]]→k sending xi7→0 is
evaluation at the identity.
4.1.1.5 We say that a formal group law F has an inverse given by inv = {invi}n
i=1
for invi ∈k[[x]] if:
ev◦F(x, inv(x)) = 0
We remark that [12] deals extensively with such notions, especially in the commutative
case. We note that an inverse for a formal group law automatically exists and is unique
(c.f. [5, II.2.8]). We now give several equivalent deﬁnitions of a formal group.
30
Deﬁnition 4.1.2. A (ﬁnite-dimensional smooth connected) formal group G over k is
an isomorphism class G of formal group laws over k.
Remark 4.1.3. We recall the fact the the ring of formal power series in n-
indeterminates over k[[x1, . . . , xn]] =: k[[x]] is a topological, in fact proﬁnite, k-algebra.
The algebra k[[x]] is complete with respect to the m-adic topology where m is the
maximal ideal m = (x1, . . . , xn).
We establish some terminology for and equivalent deﬁnitions of a smooth connected
ﬁnite dimensional formal group over a commutative ground ring k.
Deﬁnition 4.1.4.
4.1.4.1 Let X be a formal scheme over k, so that X = Spf(A) for some proﬁnite
k-algebra A, then we refer to A as the ring of formal functions of X and denote
it by k[[X]] := A.
4.1.4.2 We say that a formal scheme X is a ﬁnite dimensional formal variety of
dimension n over k if we may identify k[[X]] = k[[x1, . . . , xn]] as a ring of formal
power series in n-indeterminates {xi}n
i=1. That is to say X is k-isomorphic to
the completion of aﬃne n-space, An over k, at the point (x1, · · · , xn).
4.1.4.3 Let C be a category with ﬁnite products × and a terminal object T. We
say that a quadruple (G, m, inv, e) is a group object if G is an object of C and
if the morphisms:
• multiplication µ : A×A→A
• unit e : T→A
• inverse or antipode inv : G→G
satisfy the following diagrams:
G×G×G
µ×idG/
idG×µ

G×G
µ

(Associativity)
G×G
µ
/ G
and:
G×G
µ

(Unit)
T×G
e×idG
:u
u
u
u
u
u
u
u
u
$J
J
J
J
J
J
J
J
J
J
G×T
idG×e
gOOOOOOOOOOOO
wnnnnnnnnnnnnn
G
31
and:
G

idG×inv
/ G×G
m

G

inv×idG
o
T
e
/ G
T
e
o
Here idG : G→G is the identity map. There is an obvious notion of a morphism
of group objects.
4.1.4.4 A (ﬁnite-dimensional smooth connected) formal group G over k is a
group object in the category of formal varieties over k.
The equivalence of these (Def. 4.1.2) and (Def. 4) may be found in, for example, [16].
Deﬁnition 4.1.5. Let A be a proﬁnite k-algebra. We say that A is inﬁnitesimal if
A is a local ring with residue ﬁeld k.
Remark 4.1.6.
4.1.6.1. If A is a power series in n-indeterminates over k, then it is a proﬁnite
k-algebra with its adic topology. In the case that A is an Fp-algebra, such k-
algebras A be singled out from the category of proﬁnite k-algebras by requiring
that they be inﬁnitesimal and ‘reduced’ (c.f [5, I.2.1] and [5, II.3]). The speciﬁcs
of the notion ‘reduced’ will not be important in the latter.
In the case that k is a Q-algebra we only need to require that A be inﬁnitesimal
[5, II.2.6]. For ease of notation we will say in this situation that A is reduced.
4.1.6.2. We take the time to recall that in the category of proﬁnite k-algebras
we will use ˆ⊗to denote the completed tensor product. That is to say if A and
B are two proﬁnite k-algebras, we form:
A ˆ⊗B := lim
←−
V,W
A⊗B/(V ⊗1 + 1⊗W)
where V (respectively W) runs over a fundamental system of neighborhoods of
A (respectively B).
Now we are able to give a third equivalent way of describing a formal group.
Deﬁnition 4.1.7.
4.1.7.1 Let C be a category with ﬁnite co-products and an initial object I. We
say that the quadruple (C, ∆, inv, η) is a co-group object if G is an object of C,
if the diagrams of (Def. 3) are satisﬁed with all arrows reversed, T exchanged
for I, products exchanged for co-products, m exchanged for ∆, and e exchanged
for η. The morphism inv is called the inverse or antipode There is an obvious
notion of a morphism of co-groups.
32
4.1.7.2 A (ﬁnite-dimensional smooth connected) formal group over k is a co-
group (C, m, inv, e) object in the category of a reduced inﬁnitesimal linearly
compact topological k-algebras.
The equivalence of this deﬁnition with (Def.
4) is essentially tautological as the
category of formal schemes over k is the opposite category to the category of proﬁnite
k-algebras. In particular, the full subcategory of formal varieties over k is opposite
to the full subcategory of reduced inﬁnitesimal proﬁnite k-algebras.
Remark 4.1.8.
Let G be a formal group in the sense of (Def. 2) and denote by m the co-
multiplication map on its ring of formal functions k[[G]], and e : k[[G]]→k the
co-unit.
4.1.8.1. k[[G]] is complete with respect to the m-adic topology where m is the
(maximal) ideal of functions which vanish at the identity:
m = {f ∈k[[G]] | e ◦f = 0}
so that:
k[[G]] = lim
←−
i
k[[G]]/mi
exhibits k[[G]] as a proﬁnite k-algebra.
4.1.8.2. If we make a choice of a coordinate system x = {x1, . . . , xn} for G we
may identify k[[G]] = k[[x1, . . . , xn]]. Then we have that m = (x1, . . . , xn) and:
k[[G]] = lim
←−
i
k[[x1, . . . , xn]]/(x1, . . . , xn)i
If we order the coordinates {x1 < · · · < xn}, we obtain a formal group law from
G by:
Fi(x) := m(xi) ∈k[[x, y]] = k[[x]] ˆ⊗k[[x]] = k[[G]] ˆ⊗k[[G]]
where we have identiﬁed xi with xi⊗1 and yi with 1⊗xi. We will usually choose
to write the co-multiplication map m in the form:
xi7→xi⊗1 + 1⊗xi +
X
J,K
ci
J,KxJ⊗xK = xi + yi +
X
J,K
ci
J,KxJyK = Fi
Example 4.1.9.
4.1.9.1. We give two important commutative examples: the (formal) additive
group Ga is the one dimensional formal group with map:
x 
m
/ x⊗1 + 1⊗x
x  inv / −x
33
and the multiplicative group Gm
x 
m
/ x⊗1 + 1⊗x + x⊗x
x  inv / −x + x2 −x3 · · ·
In both cases, we have ev(x) = 0. We note that the slightly mysterious form for
m and inv for Gm comes from the perhaps expected u7→u⊗u and u7→u−1 where
we let u = x + 1 and expand in Taylor series about x = 0. If k is a Q-algebra,
then we have an isomorphism between Gm and Ga given by the exponential
map:
x7→x + 1
2!x2 + 1
3!x3 + · · ·
Of course the exponential map makes no sense in positive characteristic, and
one knows that not only are Ga and Gm not (formally) isomorphic, but that
there are no non-trivial maps in between them.
4.1.9.2. The phenomenon of (Ex. 1) is a general phenomenon when working
over a ﬁeld for one-dimensional formal groups (which are necessarily commu-
tative). We shall now brieﬂy describe this phenomenon in the case where k is
an algebraically closed ﬁeld of positive characteristic. Here we may attach to a
formal group a number height in Z≥1 ∪{∞}. There are many ways to do so,
perhaps the clearest way in this setting is to deﬁne it as the height of the map
[p]G. Here we deﬁne maps [n]G for n ∈Z by the following recursive procedure:
[1]G := id, [−n]G := inv◦[n]G and assuming [n]G has been deﬁned, we deﬁne
[n + 1]G as the following composition:
k[[G]]
m/ k[[G]] ˆ⊗k[[G]]
[n]G⊗[1]G/ k[[G]] ˆ⊗k[[G]]
µ
/ k[[G]]
where µ is the algebra structure (multiplication of power series) of k[[G]]. We
note that because we have assumed that G is commutative, we would have the
same result if we had chosen to use [1]G⊗[n]G to deﬁne [n + 1]G. Under the
coordinate choice above, we note that [p]Ga = 0 while [p]Gm = xp.
Suppose that F and G are (one-dimensional commutative) formal groups, and
φ a homomorphism between them. If under a choice of coordinates we obtain
formal group laws F and G, then we may identify φ ∈k[[x]]. We deﬁne the
height h of φ to be the maximal h such that φ ∈k[[xph]]. This is independent
of the particular coordinate system chosen. We see thus that Gm has height 1
while Ga has inﬁnite height as there is no maximal h. It is a fact that there are
(one-dimensional) formal groups of all intermediary heights and that two formal
groups of the same height are isomorphic. We give one (partial) description of
them now in terms of formal group laws (c.f. [6], [16]). If G has ﬁnite height
34
h, then we may choose a coordinate system so that the formal group law (co-
multiplication map) can be written as:
x7→x⊗1 + 1⊗x + (x⊗1 + 1⊗x)ph −xph⊗1 −1⊗xph
p
(mod deg. ph + 1)
Finally, we remark that if two (one-dimensional) formal groups have distinct
heights, then there are no non-trivial homomorphisms between them.
