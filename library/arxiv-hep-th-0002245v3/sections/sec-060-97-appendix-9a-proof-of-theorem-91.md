---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-060-97-appendix-9a-proof-of-theorem-91
section_title: "Appendix 9.A: Proof of theorem 9.1"
section_number: 9.7
pages: 79-80
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
In order to prove the existence of (9.9), we note ﬁrst that the space Ω of local forms
admits the decomposition Ω = E0 ⊕G ⊕sG for some space E0 ≃H(s, Ω) and some
space G.
Following [97, 197, 142], we deﬁne recursively diﬀerential s dr : H(dr−1) − →
H(dr−1) for r = 0,...,n , with d−1 ≡ s as follows: the space H(dr−1) is given by
equivalence classes [ X]r−1 of elements X ∈ Ω such that there exist c1,...,c r satis-
fying sX = 0,dX +sc1 = 0,...,dc r−1 +scr = 0 (i.e., X can be lifted at least r
times). We deﬁne c0 ≡X. The equivalence relation [ ] r−1 is deﬁned by X ∼r−1Y iﬀ
X −Y = sZ +d(v0
0 +... +vr−1
r−1) where svj
j +dvj−1
j = 0,...,sv 0
j = 0. dr is deﬁned
bydr[X]r−1 = [dcr]r−1. Let us check that this deﬁnition makes sense. Applying d to
dcr−1 +scr = 0 gives sdcr = 0, so that [ dcr]r−1 ∈ H(dr−1) (one can simply choose
the required c′
1,...,c ′
r to be zero because of d(dcr) = 0). Furthermore, [ dcr]r−1 does
not depend on the ambiguity in the deﬁnition of X,c 1,...,c r. Indeed, the ambiguity
in the deﬁnition of X is sZ +d(v0
0 +... +vr−1
r−1), the ambiguity in the deﬁnition of
c1 is dZ +m0
r−1, where sm0
r−1 = 0,dm 0
r−1 +sm1
r−1 = 0,...,dm r−2
r−1 +smr−1
r−1 = 0.
Similarly, the ambiguity in c2 is m1
r−1 +m0
r−2, where sm0
r−2 = 0,dm 0
r−2 +sm1
r−2 =
0,...,dm r−3
r−2 +smr−2
r−2 = 0. Going on in the same way, one ﬁnds that the ambiguity
in cr is mr−1
r−1 +... +m0
0, where smj
j +dmj−1
j = 0. This means that the ambiguity
in dcr is d(mr−1
r−1 +... +m0
0), which is zero in H(dr−1). (For r = 0, the ambiguity in
dc0 ≡dX is −sdZ, which is zero in H(s).) Finally, d2
r = 0 follows from d2 = 0.
The cocycle condition dr[X]r−1 = 0 reads explicitly dcr =sW +d(w0
0 +... +wr−1
r−1),
whereswj
j +dwj−1
j = 0,...,sw 0
j = 0. This means that sX = 0, dX +s(c1 −w0
r−1) = 0,
d(c1 −w0
r−1) +s(c2 −w1
r−1 −w0
r−2) = 0, ... , d(cr −wr−1
r−1 −... −w0
0) +s(−W ) = 0.
The coboundary condition [X]r−1 =dr[Y ]r−1 givesX =dbr +sZ +d(v0
0 +... +vr−1
r−1),
wheresY = 0,dY +sb1 = 0,...,db r−1 +sbr = 0. The choices c′
1 =c1 −w0
r−1,...,c ′
r =
cr −wr−1
r−1 −... −w0
0,c′
r+1 = −W , respectively v′j
j =vj
j forj = 0,...,r −1 and vr
r =br,
vr−1
r =br−1, ... , v1
r =b1, v0
r =Y , show that H(dr) is deﬁned by the same equations
asH(dr−1) with r − 1 replaced by r, as it should.
Because the maximum form degree is n, one has dn ≡ 0 and the construction
stops.
It is now possible to deﬁne spaces Er ⊂Er−1 ⊂E0 ⊂ Ω and spaces Fr−1 ⊂Er−1 ⊂
Ω for r = 1,...,n such that Er−1 =Er ⊕dr−1Fr−1 ⊕Fr−1 with Er ≃H(dr−1). This
leads to the decomposition
E0 =En ⊕ (dn−1Fn−1 ⊕Fn−1) ⊕ (dn−1Fn−1 ⊕Fn−1) ⊕... ⊕ (d0Fn−1 ⊕F0). (9.19)
Note that this decomposition involves choices of represent atives (Ei) and of supple-
mentary subspaces (Fi) and is not “canonical”. But it does exist.
The e0
αs are elements of a basis of En. They can be lifted s times to form degree
n, i.e., they are of form degree n −s. The element 1 also belongs to En. The ˆhir and
h0
ir are elements of a basis of drFr and Fr respectively.
