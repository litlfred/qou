---
doc_id: arxiv-math-0205185v1
doc_title: "arXiv:math/0205185v1 [math.QA] 16 May 2002"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: math-0205185v1.pdf
source_sha256: 6cd59a6b0e542ac1
toc_source: undetermined
doc_brief: "arXiv:math/0205185v1 [math.QA] 16 May 2002 — We review the Kohno–Drinfeld theorem and a conjectural analogue relating quantum Weyl groups to the monodromy of a ﬂat connection ∇C on the Cartan"
---
6
V. TOLEDANO LAREDO
product on g is ⟨X, Y ⟩= 1/2 trV (XY ), we ﬁnd
Ω12 =
X
1≤i<j≤n
(Eij −Eji) ⊗(Eji −Eij)
=
X
1≤i,j≤n
Eij ⊗Eji −
X
1≤i,j≤n
Eij ⊗Eij
= (1 2) −n p0
where p0 is the orthogonal projection onto the g–ﬁxed line spanned by
v0 =
n
X
i=1
ei ⊗ei ∈S2V
If, on the other hand, V ∼= C2n is a sympletic vector space with symplectic
form ω and g = sp(V ), a similar computation in a basis e±1, . . . , e±n of V
satisfying ω(ei, ej) = sign(i)δi+j,0 shows that
Ω12 = (1 2) −2n q0
where q0 is now the orthogonal projection onto the g–ﬁxed line spanned by
v0 =
n
X
i=−n
sign(i) ei ⊗e−i ∈Λ2V
Thus, in either case, each generator of monodromy Ti only has the three
eigenvalues q, −q−1, r−1, where q = eiπh and
r = εeiπh(dim(V )−ε)
with
ε =

+1
if V is orthogonal
−1
if V is symplectic
With a little more work, one can show that the monodromy of ∇KZ factors in
this case through the Birman–Wenzl–Murakami algebra BMWn(q, r) [3, 25]
deﬁned as the quotient of C[Bn] by the relations
(Ti −q)(Ti + q−1)(Ti −r−1) = 0
EiT ±1
i−1Ei = r±1Ei
where Ei = 1 −(Ti −T −1
i
)/(q −q−1) is a multiple of the spectral projection
of Ti corresponding to the eigenvalue r−1.
4. The Coxeter–KZ connection
The connection described below was introduced by Cherednik [6], to whom
the results of this section are due, and is usually referred to as the KZ con-
nection. In order to distinguish it from the one introduced in the previous
section, we shall use the term Coxeter–KZ (CKZ) connection instead. Let
W be a Weyl group, or more generally a ﬁnite reﬂection group, with com-
plexiﬁed reﬂection representation h ∼= Cr and root system R = {α} ⊂h∗.
The base space and arrangement are now B = h and
A =
[
α∈R
Ker(α)
