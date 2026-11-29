---
doc_id: arxiv-math-0407113v3
doc_title: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013"
section_id: sec-005-6-green-griﬃths-projective-jet-spaces
section_title: "§6. Green-Griﬃths Projective Jet Spaces"
section_number: null
pages: 19-22
source_pdf: 0407113v3.pdf
source_sha256: 2562f97dd14671cd
toc_source: inferred
doc_brief: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013 — This paper is intended to provide a general reference for jet spaces and jet diﬀerentials, valid in maximal generality (at the level of EGA)."
---
Green and Griﬃths [G-G] deﬁned projectivized jet spaces by deﬁning an action of Gm
on Jm(X/Y ) \ Im sm and constructing a quotient space Pm(X/Y ) . (They did the
construction only for manifolds over C , but the construction readily generalizes.) We
repeat the construction here, in full generality.
Deﬁnition 6.1. Let A →B be a ring homomorphism and let m ∈N∪{∞} . By (1.3.1)
there is a unique graded B-homomorphism
φm : HSm
B/A →HSm
B/A[z]
such that djx 7→zjdjx for all x ∈B and all j = 0, . . . , m .
(This will also
be denoted φ when m is clear from the context.)
If X →Y
is a morphism
of schemes, then the φm over aﬃne pieces of X and Y glue together to give a
unique homomorphism of graded OX-algebras
φm : HSm
X/Y →HSm
X/Y [z] ,
and hence a unique morphism
ψm : A1 × Jm(X/Y ) →Jm(X/Y )
of schemes over X .
Intuitively, one thinks of ψm as follows. Assume that X and Y are aﬃne, say
X = SpecB and Y = SpecA . Then a closed point in Jm(X/Y ) corresponds to a ring
homomorphism γ : B →k[[t]]/(tm+1) , and ψm(z, γ) is obtained by composing γ with
the map k[[t]]/(tm+1) →k[[t]]/(tm+1) deﬁned by t 7→zt . In other words, the germ of
a curve is dilated by a factor of z .
This can be made rigorous (via the “jet desideratum”) as follows.
For all A-
algebras B and R , and all z0 ∈A , the diagram
(6.2)
HomA(HSm
B/A, R) −−−−→HomA(B, R[[t]]/(tm+1))
y
y
HomA(HSm
B/A, R) −−−−→HomA(B, R[[t]]/(tm+1))
in which the vertical map on the left is composition with the map
HSm
B/A
φm
−−→HSm
B/A[z]
z7→z0
−−−→HSm
B/A
20
PAUL VOJTA
and the vertical map on the right is composition with
R[[t]]/(tm+1)
t7→z0t
−−−−→R[[t]]/(tm+1) .
Proposition 6.3. Let X →Y and m be as above. Then the map φm satisﬁes:
(a). The composite map
Jm(X/Y )
(0,IdJm(X/Y ))
−−−−−−−−−→A1 × Jm(X/Y )
ψm
−−→Jm(X/Y )
equals the map sm◦πm : Jm(X/Y ) →Jm(X/Y ) , where πm : Jm(X/Y ) →X
is the structural morphism.
(b). The composite map
Jm(X/Y )
(1,IdJm(X/Y ))
−−−−−−−−−→A1 × Jm(X/Y )
ψm
−−→Jm(X/Y )
equals the identity on Jm(X/Y ) .
(c). The maps ψm are compatible with the maps πji : the diagram
A1 × Jj(X/Y )
ψj
−−−−→Jj(X/Y )
yIdA1 ×πji
yπji
A1 × Ji(X/Y )
ψi
−−−−→Ji(X/Y )
commutes for all 0 ≤i ≤j ≤∞.
(d). The restriction of ψm to Gm × (Jm(X/Y ) \ Im sm) deﬁnes a group action,
which is faithful on the set of closed points of Jm(X/Y ) not lying in the
image of sm .
Proof. This is immediate from the corresponding maps on HSm
B/A .
□
Deﬁnition 6.4. Let X →Y be a morphism of schemes and let m ∈Z>0 ∪{∞} . Then
the Green-Griﬃths projectivized jet bundle is the scheme
Pm(X/Y ) := Proj HSm
X/Y
over X .
Remark. If m = 0 , then the above deﬁnition yields the empty scheme.
Example. When m = 1 , P1(X/Y ) ∼= P(ΩX/Y ) , where P(·) is the projective space of
hyperplanes, as in ([EGA], II 4.1.1).
When m > 1 , HSm
X/Y
is not generated over OX by its elements of degree 1 ,
so O(1) on Pm(X/Y ) is not a line sheaf. Instead, ﬁbers of the structural morphism
πm : Pm(X/Y ) →X are weighted projective spaces in the sense of Dolgacev [Do] (at
JETS VIA HASSE-SCHMIDT DERIVATIONS
21
least when X is locally of ﬁnite type over Y ). For ﬁnite m , O(d) is a line sheaf if d
is divisible by all integers 1, . . . , m .
As was the case with the earlier jet spaces, there are projection mappings
πji : Pj(X/Y ) 99K Pi(X/Y )
for all 1 ≤i ≤j ≤m , and again they form an inverse system as in (4.8). They are
only rational maps, though (unless i = j ). There are also projections
πi : Pi(X/Y ) →X
(which are morphisms). They commute with the πji : πi ◦πji = πj .
Remark 6.5. It is easy to see that the points of Pm(X/Y ) = Proj HSm
X/Y
are the
nontrivial orbits of the action of Gm , and that one can think of Pi(X/Y ) as consisting
of certain Gm-invariant prime ideals (as opposed to certain homogeneous prime ideals).
Proposition 6.6. These projectivized jets spaces have the following properties.
(a). (Functoriality) A commutative diagram
X
f
−−−−→X′
y
y
Y −−−−→Y ′
induces a commutative diagram
U
Pm(f)
−−−−→Pm(X′/Y ′)
y
y
X
f
−−−−→
X′ ,
where U is the open subset of Pm(X/Y ) corresponding to the complement in
Jm(X/Y ) of the pull-back via Jm(f) of the image of sm : X′ →Jm(X′/Y ′) .
(b). (Base change) In the situation of part (a), if X = X′ ×Y ′ Y , then Pm(f) is
deﬁned everywhere on Pm(X/Y ) and induces an isomorphism
Pm(X/Y )
∼
−→Pm(X′/Y ′) ×X′ X
of schemes over X .
(c). (Aﬃne space) If X ∼= Y [xi]i∈I , then Pm(X/Y ) ∼= PI,m
X
, where PI,m
X
denotes
Proj OX[xij]i∈I, j=1,...,m , with xij homogeneous of degree j for all i, j .
(d). (Closed immersions) If a Y -morphism f : X1 →X2 is a closed immersion,
then Pm(f/Y ) is deﬁned everywhere and is a closed immersion.
22
PAUL VOJTA
(e). (Projectivity) If X is locally of ﬁnite type over Y
and m < ∞, then
Pm(X/Y ) →X is projective (in the sense of ([EGA], II 5.5.2)).
(f). (´Etale morphisms) If a Y -morphism f : X1 →X2 is ´etale, then Pm(f/Y ) is
deﬁned everywhere and induces an isomorphism
Pm(X1/Y )
∼
→Pm(X2/Y ) ×X2 X1 .
(g). (Smooth morphisms) If the morphism X →Y is smooth of relative dimension
d , then X is covered by open sets U for which Pm(U/Y ) ∼= P{1,...,d},m
U
.
Moreover, this covering may be taken independent of m .
Proof. Left to the reader.
□
