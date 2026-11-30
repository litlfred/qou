---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-020-63-monodromy-types
section_title: "Monodromy types"
section_number: 6.3
pages: 45-47
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
Knum
0 (X◦)Q, by applyingO(−Jj)⊗ to the basis
OX◦;OJ0,..., OJr−2;OC0,..., OCr−2;Op.
Writingi resp. k for the rows resp. columns of the various blocks, this gives
Tj =


1 0 0 0
−δj
i δk
i 0 0
0 −JiJjJk δk
i 0
0 0 −δk
j 1

,
where we note thatJiJjJk is
˜αk
i =
(
r◦ αk
0
αi
0 αk
i
)
resp.
(
αj
0 αj
k
αj
i 0
)
if j = 0 resp. 1,...,r − 2. So
Nj = (Tj−I)− 1
2(Tj−I)2 + 1
3(Tj−I)3
=


0 0 0 0
−δj
i 0 0 0
− 1
2J2
jJi −JiJjJk 0 0
− 1
3J3
j − 1
2J2
jJk −δk
j 0


and the ensuing monodromy weight ﬁltrationsW (Nj)• are rather diﬀerent in these two
cases,(13) which we denote type “I” resp. “II”.
(13)We remind the reader that ifj >0, J 2
jJi =αj
jδ0
i and J 3
j = 0, while ifj = 0 then J 2
0Ji =αi
0 and
J 3
0 =r◦.
46 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
ForW• =W (N0)• (type I), we determine the following generators for theGrW
𝓁 :
W0 =⟨Op⟩
W2 =W0 +⟨{Σr−2
k=1(αi
0αk
i+1−αi+1
0 αk
i )OCk}r−3
i=1, r◦OC0 + Σr−2
k=1αk
0OCk⟩
W3 =W2 +⟨OD0, Σr−2
k,i=1diαi
kOCk⟩
W4 =W3 +⟨{αi+1
0 OJi−αi
0OJi+1}r−3
i=1,OJ0⟩
W6 =W4 +⟨OX◦⟩.
The T0-invariants ker(T0−I) = ker(N0) are spanned by
Op,{OCk}r−2
k=1, andOD0. (6.25)
A key point here is that because the “ζ(3)” inˆΓ(X◦) only appears inγ(OX◦), it does
not appear in anyT0-invariant A-model periods.
For W• = W (Nj)• (j > 0), the situation bifurcates according to whetherαj
j ⁄= 0
(type IIa) orαj
j = 0 (type IIb). Ifαj
j⁄= 0 then we haveW0 ={0},
W1 =⟨Op,OC0⟩,
W3 =W1 +⟨Σr−2
k=0αj
kOCk,OJj,{OCi}i⁄=j,0,{αj
i+1OJi−αj
iOJi+1}r−3
i=1⟩,
W5 =W3 +⟨OJ0,OX◦⟩.
In particular,Nj sendsOJ0↦→− ∑αj
kOCk↦→ αj
jOp andOX◦↦→−O Jj↦→ αj
jOC0. A
basis for theTj-invariants in this case (type IIa) is(14)
Op,{OCi}i⁄=j, and{αj
i+1OJi−αj
iOJi+1}r−3
i=1. (6.26)
If αj
j = 0, letj′⁄=j, 0 be such thatαj
j′⁄= 0; this exists because{αk
𝓁}r−2
k,𝓁=1 is nondegen-
erate. The type IIb weight ﬁltration is thenW1 ={0},
W2 =⟨Op,OC0, Σr−2
k=1αj
kOCk,OJj⟩
W3 =W2 +⟨{OCi}i⁄=0,j,j′,{αj
iOJj′−αj
j′OJi}i⁄=0,j,j′⟩
W4 =W3 +⟨OX◦,OJ0,OJj′,OCj⟩,
with Tj-invariants
Op,{OCi}i⁄=j,OJj,{αj
iOJj′−αj
j′OJi}i⁄=0,j,j′. (6.27)
The three types of limiting mixed Hodge structureψqjVA (arising along the hyper-
planes{qj = 0}) can be displayed pictorially by placing a bullet in the(p,q ) spot if
(14){OCi}i⁄=j includesOC0
47
(ψqjVA)p,q⁄={0} (and indicating its rank). Arrows denote the action ofNj, with ranks
of these maps indicated:
(I)
p
q
p
q
p
q
1
r−2
1
1
1 1
1
1
2
1
1
1 r−2
1
r−2
1
1
r−2
1
1
r−2
1
1
1 r−4 2
2 1
1
r−4
(IIa) (IIb)
Note that the space oﬁnvariants (i.e.ker(N)) has rankr for type I but rank2r− 4 for
both types IIa and IIb. Bases forthese invariant spaces may obviously be obtained by
applying γ to (6.25)–(6.27), and changing basis where convenient. For type I, we ﬁnd
immediately that (6.23) is a basis for (κ∗ of) ker(N0)⊂ VQ. For both types II, one
deduces that
σ(p),{σ(Ci)}i⁄=j (incl. σ(C0)), and
r− 3 Q-linear combinations of the{σ(Ji)}r−2
i=1
span ker(Nj).
