---
doc_id: arxiv-math-9804015v2
doc_title: "arXiv:math/9804015v2 [math.QA] 28 Oct 1998"
section_id: sec-004-4-the-universal-monoidal-category-associated-to
section_title: "The universal monoidal category associated to a Popa system"
section_number: 4
pages: 21-27
source_pdf: 9804015v2.pdf
source_sha256: 005691aece0a9e69
toc_source: inferred
---
to a Popa system
We prove in this section the implication (ii) =⇒ (i) in theorem 3.1. Let
(Aij)0≤i≤j<∞ be a Popa system, H be a ﬁnite dimensional Hilbert space
and π be a representation of ( Aij)0≤i≤j<∞ on H such that π02(e2) is a rank
one projection. We will construct a pair ( A,u ) satisfying (w1-3) such that
(Aij)0≤i≤j<∞ =End(u⊗[i,j ])0≤i≤j<∞. This pair is far from being unique (see
section 5); we will construct the “universal” one.
By proposition 3.1 we may assume that π is normalised. Let Q ∈ L (H)
be as in deﬁnition 3.2 and deﬁne linear maps iα , iβ , pα , pβ as in proposition
3.2.
Let N∗2
alt be the subset of N∗2 consisting of alternating words, i.e. of words
not containg α2 or β2. Thus N∗2
alt = {[i,j ] | 0 ≤ i ≤ j}, and corollary 3.2
shows that to any x ∈ N∗2
alt one can associate a C∗-algebra Ax ⊂ L(H ⊗x) by
Ax :=πi,j (Ai,j ) for any 0 ≤i ≤j such that [i,j ] = x.
We deﬁne a monoidal subcategory R of the category of ﬁnite dimensional
complex vector spaces in the following way. The objects of R are {H ⊗x |x ∈
N∗2}, and R is the smallest monoidal category containing iα , iβ , pα , pβ and
all the elements of all the Ax’s, forx ∈ N∗2
alt. Equivalently, the arrows of R
are the linear combinations of (composable) compositions of tensor products
of maps of the form iα , iβ , pα , pβ , or of the form idx :=idH ⊗x withx ∈ N∗2,
or of the form T with T ∈Ax for some x ∈ N∗2
alt (see also [34],[2],[3] for this
kind of constructions).
By deﬁnition of R we have Ax ⊂EndR(H ⊗x) for any x ∈ N∗2
alt. Theorem
3.1 will follow from the reconstruction results in [34] and from the follo wing
result.
Proposition 4.1 EndR(H ⊗x) = Ax for any x ∈ N∗2
alt.
This will be proved after the “computation” of the arrows of R (lemma
4.1 and proposition 4.2). The following special type of arrows will play a n
important role in this computation.
Deﬁnition 4.1 A block is a map of the form
ida ⊗ [(idx ⊗p⊗n
ˆγ ⊗idz)T (idy ⊗i⊗m
γ ⊗idt)] ⊗idb
21
whereγ ∈ {α,β },m,n ≥ 0,a,b ∈ N∗2,x,y,z,t ∈ N∗2
alt andT ∈Aw for some
w ∈ N∗2
alt such that w =x(γˆγ)nz =y(γˆγ)mt.
The above block will be denoted B(a,b,x,y,z,t,γ,n,m,w,T ). It is an
element of Hom R(H ⊗aytb,H ⊗axzb).
Such a block is said to be connected if a = b = e; left degenerate if
x =z =e; right degenerate if y =t =e; normalised if z =t =e and mn = 0
(where e is the unit of N∗2).
Lemma 4.1 Each arrow in R is a sum of compositions of blocks.
Proof. As the set of sums of compositions of blocks is stable by linear
sums and by compositions, we may consider the category R′ whose objects
are {H ⊗x |x ∈ N∗2} and whose arrows are sums of compositions of blocks.
We have to show that R = R′, and by deﬁnition of R and R′ it is enough
to show that R′ is a monoidal category. But if A ∈ L (H ⊗x,H ⊗y) and B ∈
L(H ⊗z,H ⊗t) are blocks, then A ⊗B is equal to ( idy ⊗B)(A ⊗idz), which is
a composition of blocks. ✷
Lemma 4.2 Each block is equal to a normalised block.
Proof. We will give an explicit method for normalising a block. Let B be
as in the deﬁnition of blocks. By proposition 3.2 (i) the following formula s
hold for any γ ∈ {α,β }:
iγ ⊗idγ = (iγpˆγ ⊗idγ )(idγ ⊗iˆγ )
pγ ⊗idˆγ = (idˆγ ⊗pˆγ )(iˆγpγ ⊗idˆγ )
Also by proposition 3.2 (ii), iγpˆγ andiˆγpγ are scalar multiples of Jones projec-
tions, so by multiplying T to the left and to the right with suitable products
of Jones projections, the iγ ’s andpγ ’s can be moved to the right. That is, B
is equal to a block B′ havingz =t =e.
If mn = 0 we are done. Assume m,n ≥ 1; then w = w′γˆγ for some
w′ ∈ N∗2
alt. Thus
B′ =ida ⊗ [(idx ⊗p⊗n−1
ˆγ )T ′(idy ⊗i⊗m−1
γ )] ⊗idb
with T ′ = (idx(γ ˆγ )n−1 ⊗pˆγ )T (idy(γ ˆγ )n−1 ⊗iγ ), which by corollary 3.1 is in
Aw′. By using this remark | m −n | times, it follows that B′ is equal to a
normalised block. ✷
22
Lemma 4.3 A product of connected blocks is a connected block.
Proof. It is enough to do it for a product BB ′ of two connected blocks.
By lemma 4.2 we may assume that B andB′ are connected and normalised.
Write
B = (idx ⊗p⊗n
ˆγ )T (idy ⊗i⊗m
γ ), B ′ = (idx′ ⊗p⊗n′
ˆγ ′ )T ′(idy′ ⊗i⊗m′
γ ′ )
with nm = n′m′ = 0. The composability of B and B′ shows that γ = γ′
and y = x′. Now each iγpˆγ being a scalar multiple of a Jones projection,
by performing the multiplication in the middle of BB ′ we may assume that
m = 0 or n′ = 0. Suppose for instance that m = 0; then BB ′ is equal to
(idx ⊗p⊗n+n′
ˆγ )(T ⊗id(γ ˆγ )n′ )T ′(idy′ ⊗i⊗m′
γ )
As (T ⊗id(γ ˆγ )n′ )T ′ ∈Aw′, it follows that BB ′ is a connected block. ✷
Lemma 4.4 Let B be a right non-degenerate block and B′ be a left non-
degenerate block. Write B = ida ⊗A ⊗idb and B′ = ida′ ⊗A′ ⊗idb′ with
A,A ′ connected blocks. If B and B′ are composable, then BB ′ is a block
or is equal to a map of the form idf ⊗A ⊗idg ⊗A′ ⊗idh, or of the form
idf ⊗A′ ⊗idg ⊗A ⊗idh for some f,g,h ∈ N∗2.
Proof. WriteB =B(a,b,x,y,z,t,γ,n,m,w,T ) and B′ =B(a′,b′,x′ ,y′,
z′,t′,γ′,n′, m′,w′,T ′). As B,B ′ are composable we get aytb =a′x′z′b′; denote
by W this word. By the non-degeneracy assumptions, both yt and x′z′ are
non-empty subwords of W . There are two cases:
- eitheryt andx′z′ are disjoint subwords of W ; in this case BB ′ is equal to
idf ⊗A⊗idg ⊗A′ ⊗idh (ifyt is at the right of x′z′) or to idf ⊗A′ ⊗idg ⊗A⊗idh
(if yt is at the left of x′z′) for some f,g,h ∈ N∗2.
- either yt and x′z′ have at least one common letter as subwords of W ;
we will prove in this case that BB ′ is a block. As w = y(γˆγ)mt and w′ =
x′(γ′ˆγ′)n′
t′ are alternating words, it follows that yt and x′z′ are alternating
words, so their union in W is an alternating word, say V . Write W =a′′Vb ′′;
then a′′ is a subword of a, and if ε is such that a = a′′ε it follows that
εx ∈ N∗2
alt. Thus
B =ida′′ ⊗ [(idεx ⊗p⊗n
ˆγ ⊗idz)(idε ⊗T )(idy ⊗i⊗m
γ ⊗idt)] ⊗idb
23
withidε ⊗T ∈Aεw, so we may suppose that a =a′′. By the same argument
we may suppose a′ = a′′, and also b = b′′ and b′ = b′′. In this way BB ′
becomes of the form ida′′ ⊗K ⊗idb′′, with K a product of connected blocks.
By lemma 4.3 K is a connected block, so BB ′ is a block. ✷
Proposition 4.2 Every composition of blocks is of the form
C1...CnB1...BmA1...Ap
where the Ai’s are left degenerate blocks, the Ci’s are right degenerate blocks,
and the Bi’s are left and right non-degenerate blocks.
Proof. Let us call A (resp. C, B) the set of left degenerate (resp. right
degenerate, left and right non-degenerate) blocks. Lemma 4.4 sh ows that:
- if A ∈ A and C ∈ C then AC is a block or is of the form C ′A′, with
A′ ∈ A and C ′ ∈ C .
- if A ∈ A and B ∈ B then AB is a block or is of the form B′A′, with
A′ ∈ A and B′ ∈ R.
- if B ∈ B and C ∈ C then BC is a block or is of the form C ′B′, with
B′ ∈ B and C ′ ∈ C .
Let X be a composition of blocks, and choose a decomposition of X as
product of minimal number of blocks. By performing the above oper ations
one may write X as in the statement. ✷
Remark. Lemma 4.1 and proposition 4.2 give the structure of arrows in
R, as “reduced words on blocks”. Some better statements may be p roved;
however, there is no simple writing for a product of type A1...Ap orC1...Cn.
Lemma 4.5 (i) Let B ∈Hom R(H ⊗u,H ⊗v) be a right non-degenerate block.
If u ∈ N∗2
alt then v ∈ N∗2
alt and B is equal to a connected block.
(ii) Let B ∈Hom R(H ⊗u,H ⊗v) be a left non-degenerate block. If v ∈ N∗2
alt
then u ∈ N∗2
alt and B is equal to a connected block.
Proof. We prove only (i). Write B =B(a,b,x,y,z,t,γ,n,m,w,T ). Then
w = x(γˆγ)nz = y(γˆγ)mt (see the deﬁnition of blocks), yt ⁄= e (by non-
degeneracy) and u = aytb, v = axzb (as B ∈ Hom R(H ⊗u,H ⊗v)). As u =
aytb is an alternating word, it follows that:
- a,b are alternating words.
- if a ends with α (resp. β) then yt begins with β (resp. α).
24
- if b begins with α (resp. β) then yt ends with β (resp. α).
Also as w = y(γˆγ)mt, the alternating words w and yt begin (resp. end)
with the same letter. It follows that awb is an alternating word, and as v
is obtained from awb by deleting some γˆγ’s, it is an alternating word. Also
awb ∈ N∗2
alt shows that B is equal to the connected block
(idax ⊗p⊗n
ˆγ ⊗idzb)(ida ⊗T ⊗idb)(iday ⊗i⊗m
γ ⊗idtb) ✷
Lemma 4.6 If x,y ∈ N∗2
alt then the elements Hom R(H ⊗x,H ⊗y) are sums of
connected blocks.
Proof. Let X ∈ Hom R(H ⊗x,H ⊗y). By lemma 4.1 we may assume that
X is a composition of blocks. Write
X =C1...CnB1...BmA1...Ap
as in proposition 4.2. As all Ai’s are left degenerate, we may assume that
they are right non-degenerate (a block which is both left and right d egenerate
is a scalar). Thus lemma 4.5 (i) applies p +m times and shows recursively
that Ap,...,A 1,B m,...,B 1 are connected blocks. Also lemma 4.5 (ii) applies
n +m times and shows recursively that C1,...,C n,B 1,...,B m are connected
blocks. Thus X is a composition of connected blocks, and by lemma 4.3 it
is a connected block. ✷
Proof of proposition 4.1. Lemma 4.5 shows that every element X ∈
EndR(H ⊗x) is a sum of connected blocks. By lemma 4.2, X is a sum of
normalised connected blocks. But the only normalised connected blo cks in
EndR(H ⊗x) are the elements of Ax (see the deﬁnition of blocks), so we get
EndR(H ⊗x) ⊂Ax. The other inclusion is clear by construction of R. ✷
End of the proof of (ii) =⇒ (i) in theorem 3.1. We use here freely the
terminology from [34]. Let us view R as a concrete monoidal (uncomplete)
W∗-category. The duality formulas in proposition 3.2 (i) show that the
objects H and H are conjugate in R. Thus theorem 1.3. in [34] applies
and shows that the R−universal admissible pair ( A,u ) is a compact matrix
pseudogroup (i.e. it satisﬁes the conditions (w1-3) from the ﬁrst section).
Let w ∈ L (H) ⊗As be the corepresentation corresponding to the object H.
By the next lemma w = ˆu, so theorem 1.3 in [34] shows also that the space of
intertwinersHom(u⊗x,u ⊗y) is equal (as a subspace of L(H ⊗x,H ⊗y)) to the
25
space Hom R(H ⊗x,H ⊗y) of arrows of R, for any x,y ∈ N∗2. In particular if
0 ≤i ≤j then
End(u⊗[i,j ]) = EndR(H ⊗[i,j ]) = A[i,j ] =πi,j (Ai,j )
By the next lemma Qu =Q, so the Jones projections and the conditional ex-
pectations of (Aij)0≤i≤j<∞ and of End(v⊗[i,j ])0≤i≤j<∞ are given by the same
formulas (cf. proposition 3.2 (ii,iii) and the proof of theorem 2.1). Thu s
the above identiﬁcations End(u⊗[i,j ]) ≃Ai,j are Jones projections-preserving
and trace-preserving (the traces being particular cases of cond itional expec-
tations). ✷
Lemma 4.7 w = ˆu and Qu =Q.
Proof. We ﬁrst prove that w =U ˆuU ∗ for some unitary U. We know from
[34] that w is equivalent to ˆu. Let F ∈ Mn(C) be such that w = F ˆuF −1.
By polar decomposition, we may assume that F is positive and we have to
prove that w = ˆu in this case. As w and u are unitaries
w = ((id ⊗κ)w)∗ = (F (id ⊗κ)(ˆu)F −1)∗ =F −1((id ⊗κ)ˆu)∗F =F −1ˆuF
It follows that F 2 ∈End(ˆu), so F ∈End(ˆu) and w =F ˆuF −1 = ˆu as desired.
As iα ∈ Hom(1,u ⊗w) and iβ ∈ Hom(1,w ⊗u), it is easy to see that
w = Qtu(Q−1)t. On the other hand w = U ˆuU ∗ and u = (Q−1
u )t ˆuQt
u, so
U ∗Qt(Q−1
u )t ∈ End(ˆu). By polar decomposition both U ∗ and Qt(Q−1
u )t are
in End(ˆu). As U ∗ ∈End(ˆu), we get the ﬁrst assertion w =U ˆuU ∗ = ˆu. The
other relation Qt(Q−1
u )t ∈End(ˆu) shows that
[Qt
uu(Q−1
u )t]Qt(Q−1
u )t =Qt(Q−1
u )t[Qt
uu(Q−1
u )t]
It follows that ( QQ−1
u )t ∈ End(u), so QQ−1
u ∈ End(u). Thus the condition
(iv) in lemma 1.2 is satisﬁed. Also Q is positive, so for proving Q = Qu it
is enough to show that Tr (Q−2.) = Tr (Q2.) on End(u). Indeed, proposition
3.2 shows that the expectation π01(A01) → π00(A00) = C is Tr (Q2.), and
that the expectation π01(A01) →π11(A11) = C is Tr (Q−2.). As both expec-
tations coincide with the trace on π01(A01), and as π01(A01) = End(u), we
get Tr (Q−2.) = Tr (Q2.) on End(u). ✷
26
