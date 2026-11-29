---
doc_id: arxiv-alg-geom-9512001v2
doc_title: "arXiv:alg-geom/9512001v2 18 Jul 1996"
section_id: sec-001-2-braid-groups-in-positive-genus
section_title: "Braid Groups in Positive Genus"
section_number: 2
pages: 5-7
source_pdf: 9512001v2.pdf
source_sha256: 557bc957152df9ea
toc_source: inferred
doc_brief: "arXiv:alg-geom/9512001v2 18 Jul 1996 — 17 sections: Front matter; Introduction; Braid Groups in Positive Genus"
---
Throughout this section g will be positive. Suppose that S is a compact oriented
surface of genus g, and that r and n are integers ≥0. The conﬁguration space of
m ≥1 points on S is
F m(S) = Sm −∆,
where ∆is the union of the various diagonals xi = xj. Denote the tangent bundle
of S by T S, and the bundle of non-zero tangent vectors by V . The pullback of V
to F m(S) along the jth projection pj : F m(S) →S will be denoted by Vj. For a
subset A of {1, . . ., m} denote the ﬁbered product of the Vj, where j ∈A, by VA.
The conﬁguration space F n
g,r of n points and r non-zero tangent vectors of S is
deﬁned to be the total space of the bundle
VA →F r+n(S)
where A = {n + 1, . . . , n + r}. Fix a base point fo of F n
g,r. Deﬁne
πn
g,r = π1(F n
g,r, fo).
When r = 0 this is just the group of pure braids with n strings on the surface S. In
general, this group can be thought of as the group of pure braids on S with r + n
strings where r of the strings are framed. It is a standard fact that the space F n
g,r
is an Eilenberg-MacLane space of type K(π, 1) [5, §1.2].
In contrast with the genus 0 case, we have:
Proposition 2.1. For each g ≥0, there is a short exact sequence
0 →(Z/(2g −2)Z)r →H1(πn
g,r, Z)
p→H1(Sn+r, Z) →0,
where p is induced by the natural map F n
g,r →Sn+r.
Proof. We ﬁrst consider the case when r = 0. In this case F n
g,r is Sn −∆. The
divisor ∆is the union of the diagonals ∆ij where the ith and jth point of Sn are
equal. We therefore have a Gysin sequence
· · · →H2(Sn)
γ→
M
i<j
Z
t→H1(Sn −∆) →H1(Sn) →0.
The map γ takes a cycle z to the element of ⊕i<jZ whose ijth term is the in-
tersection number z · ∆ij. The map t takes the generator of the ijth factor to
the homology class of a small circle which winds about about ∆ij in the positive
direction.
6
RICHARD HAIN
Fix a base point xo of S. For u ∈Hk(S) and i ∈{1, . . . , n}, denote by ui the
element
xo × · · · × xo×
iu ×xo × · · · × xo
of Hk(Sn, Z), where u is placed in the ith factor. For elements u and v of H1(S)
and i, j ∈{1, . . . , n}, denote the element
xo × · · · × xo×
iu ×xo × · · · × xo×
jv ×xo × · · · × xo
of H2(S, Z) by ui × vj, where u is placed in the ith factor and v in the jth.
By choosing representatives of u and v which do not pass through the base point,
one sees immediately that
γ : ui × uj 7→(u · v)∆ij
from which it follows that γ is surjective and that t is trivial. This proves the result
when r = 0.
Observe that
γ : Si 7→
X
j̸=i
∆ij.
If a and b are elements of H1(S, Z) with intersection number 1, then
Si −
X
j̸=i
ai × bj
is in the kernel of γ, and therefore lifts to an element σi of H2(Sn −∆, Z).
We prove the general case by induction on r. Our inductive hypothesis is that
the result has been proven for F m
g,s when s < r, and that there are classes
σ1, . . . , σm ∈H2(F m
g,s, Z)
whose images under the the maps
pj∗: H2(F m
g,s, Z) →H2(S, Z)
induced by the various projections pj : F m
g,s →S satisfy pj(σi) = δij[S]. We have
proved this when r = 0.
Suppose that r > 0. We have the projection
q : F n
g,r →F n+1
g,r−1,
which replaces the ﬁrst tangent vector by its anchor point. This is a principal C∗
bundle. It ﬁts into a commutative square
F n
g,r
−−−−→V
q
y
y
F n+1
g,r−1 −−−−→S
One therefore has a map
H2(F n+1
g,r−1)
γF
−−−−→H0(F n
g,r) −−−−→H1(F n
g,r) −−−−→H1(F n+1
g,r−1) −−−−→0
y
y
y
y
H2(S)
γS
−−−−→
H0(S)
−−−−→
H1(V )
−−−−→
H1(S)
−−−−→0
of Gysin sequences. The map γS is simply multiplication by the euler characteristic.
Since σn+1 7→[S], we see that γF takes σn+1 to 2 −2g. The result follows by
induction.
INFINITESIMAL PRESENTATIONS OF THE TORELLI GROUPS
7
Remark 2.2. This result (with r = 0) can also be proved by considering the natural
ﬁbrations F n+1
g
→F n
g obtained by forgetting the last point. The ﬁber is an n
punctured copy of S, and its homology therefore ﬁts into an exact sequence
0 →Zn/diagonal →H1(S −n points) →H1(S) →0.
One has to be a little careful as the monodromy action is not trivial. A simple
geometric argument shows that the monodromy acts trivially on the kernel and
quotient in the sequence above, and therefore is given by a homomorphism
πn
g →Hom(H1(S), Zn/diagonal) ∼= H1(Sn)/diagonal.
By induction on n, H1(πn
g ) is isomorphic to H1(Sn).
Since the monodromy is
abelian, it factors through the quotient map
πn
g →H1(S)⊕n.
A straightforward geometric argument shows that the action of the latter is given
by the map
H1(S)⊕n P D⊕n
−→H1(S)⊕n/diagonal,
where PD denotes Poincar´e duality. The coinvariants are therefore given by
H0(F n
g , H1(ﬁber)) = H1(S).
An elementary spectral sequence argument completes the inductive step.
Kohno and Oda [30, p. 208] use this method, but their result contradicts ours
as they mistakenly assume that the monodromy representation is trivial.
