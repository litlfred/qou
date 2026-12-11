---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-018-52-factorization-of-combinatorial-r
section_title: "Factorization of combinatorial R"
section_number: 5.2
pages: 19-22
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
a matrix product formula for the combinatorial R. Let F = ⨁
m≥0 C|m⟩ be a Fock space and
F ∗ = ⨁
m≥0 C⟨m| be its dual with the bilinear pairing such that ⟨m|m′⟩ = δm,m′ 5. Let further
a+, a−, k be the linear operators acting on them as ( ⟨−1| =|− 1⟩ = 0)
a+|m⟩ =|m + 1⟩, a−|m⟩ =|m− 1⟩, k|m⟩ = δm,0|m⟩,
⟨m|a+ =⟨m− 1|, ⟨m|a− =⟨m + 1|, ⟨m|k = δm,0⟨m|.
5Ket vectors here containing a single integer should not be co nfused with n-line states |x⟩ nor n-TAZRP states
|σ ⟩.
20 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
They satisfy the relations
k2 = k, k a+ = 0, a−k = 0, a−a+ = 1, a+a− = 1− k, (5.4)
which coincide with the q-oscillator algebra Aq at q = 0 [17, (2.16)]. In this sense we refer to
a+, a−, k as q = 0-oscillators and (5.4) as q = 0-oscillator algebraA0. The equality (⟨m| X)|m′⟩ =
⟨m| (X|m′⟩) holds for any X∈ A0. The A0 has a basis
1, (a+)r, (a−)r, (a+)sk (a−)t (r∈ Z≥1, s, t∈ Z≥0). (5.5)
Let Aﬁn
0 ⊂ A0 be the vector subspace spanned by (5.5) except 1. Then Tr( X) := ∑
m≥0⟨m|X|m⟩
is ﬁnite for any X∈ Aﬁn
0 .
Introduce the operator ˆRa,b
i,j ∈ End(F ) together with its diagram representation as
ˆRa,b
i,j = ✛
✻
q
i
b
j
a = δa+b
i+j θ(a≥ j)(a+)jkθ(a>j)(a−)b (a, b, i, j∈ Z≥0),
(5.6)
where δa
i = δa,i. The blue arrow carries the Fock space on which the q = 0-oscillators act. The
other thin arrows carrying Z≥0 should not be confused with the thick arrows in (5.3) carrying the
elements of crystals.
Lemma 5.4. The matrix element Rabc
ijk :=⟨c| ˆRa,b
i,j|k⟩ is expressed as
Rabc
ijk = ✛
✻
q
i
b
j
a
k
c = δa
j+(i−k)+ δb
min(i,k)δc
j+(k−i)+ ,
where the symbol (x)+ was deﬁned in the beginning of Section 3.2.
Proof. Substituting θ(a≥ j) = δa
j + θ(a > j ) into (5.6) we ﬁnd
Rabc
ijk = δa+b
i+j δa
j⟨c|(a+)j(a−)b|k⟩ + δa+b
i+j θ(a > j )⟨c|(a+)jk(a−)b|k⟩
= δa+b
i+j δa
j δc
k−b+jθ(k≥ b) + δa+b
i+j θ(a > j )δb
kδc
j
= δa
j δb
i δc
k−i+j θ(k≥ i) + δa
i+j−kδb
kδc
j θ(k < i ). (5.7)
□
Note that
Rabc
ijk = 0 unless ( a + b, b + c) = ( i + j, j + k). (5.8)
Proposition 5.5 (Matrix product form of combinatorial R). Let a = (a1, . . . , aL), i = (i1, . . . , iL)∈
Bℓ and b = ( b1, . . . , bL), j = ( j1, . . . , jL)∈ Bm. The matrix element (5.3) of the combinatorial R
Rℓ,m with ℓ > m is expressed as
✮
Ra,b
i,j = i a
j
b
✲✻ =
Tr
(
)
✻
q
b1
i1
a1
j1
✻
q
i2
b2
j2
a2
.......
✻
q
iL
aL
bL
jL = Tr
(ˆRa1,b1
i1,j1··· ˆRaL,bL
iL,jL
)
.
MULTISPECIES TAZRP I 21
Proof. We are to show
Ra,b
i,j =
∑
c1,...,cL
Ra1b1cL
i1j1c1 Ra2b2c1
i2j2c2··· RaL−1bL−1cL−1
iLjLcL .
The left hand side is 1 or 0 depending on whether R(i⊗ j) = b⊗ a or not according to the
NY-rule in Section 4.1. The right hand side is the sum over c1, . . . , cL∈ Z≥0 which eﬀectively
reduces to a single sum due to (5.8) and ∑
r(ar, br) = ∑
r(ir, jr) = ( l, m). Consider the dot
diagrams in the NY-rule for i, j, a, b and their r-th boxes from the left which contain ir, jr, ar, br
dots, respectively. We are going to identify cr (resp. cr−1) with the numbers of H-lines coming
from the right (resp. outgoing to the left) of these boxes. The ide ntiﬁcation is certainly consistent
locally since (5.7) agrees with the NY-rule depicted below under the ab breviation ( a, b, c, i, j, k) =
(ar, br, cr−1, ir, jr, cr).
k≥ i case
•...•
✛✛
}
jj
i
c
{
}
k
✛✛
•...•i
{
a = j, b = i, c = k− i + j
•...•}
a
=⇒
a
b •...•b
{
k < i case
•...•
✛✛
}
jj
i
c{
} k
•..•
•..•i
{
a = i + j− k, b = k, c = j
•.......• }
a
=⇒
a
b
•..•b
{
It remains to show that for any given i⊗ j∈ Bℓ⊗ Bm with ℓ > m , there is a unique solution
(c1, . . . , cL) to the simultaneous equations cr−1 = jr + (cr− ir)+ with r∈ [1, L] and c0 = cL. They
are postulated from the rightmost factor δc
j+(k−i)+
in Lemma 5.4 and the cyclicity of the trace.
From the relations cr−1 = jr + (cr− ir)+ with r∈ [1, L], we have a piecewise linear expression
c0 = f (cL) in terms of cL including i and j as parameters. We are to verify that x = f (x) has a
unique solution. In fact it is given by x = w := f (0). To see this note that f (x + 1) = f (x) or
f (x) + 1 because of ( x + 1)+ = ( x)+ or ( x)+ + 1. Let s be the smallest nonnegative integer such
that f (s) = w and f (s + 1) = w + 1. This can happen only if cr−1 = cr + jr− ir holds for all
r∈ [1, L] upon the choice cL = s. Then f (s) = s + ∑ L
r=1(jr− ir) = s + m− ℓ. Thus f (s) = w
forces w < s by the assumption ℓ > m . Now the unique existence of the solution to x = f (x) is
obvious from the following graph.
✻
y y = f (x)
w
.....
.....
w
y = x
s
✲ x0 □
From the proof it also follows that Ra1,b1
i1,j1··· RaL,bL
iL,jL ∈A ﬁn
0 and its trace is convergent. In fact
this fact can directly be derived from (5.6) since there is at least one r such that θ(ar > j r) = 1
due to a∈ Bℓ, j∈ Bm and ℓ− m > 0.
Proposition 5.5 is a special case ∀ǫr = 0 of [16, Th.6] and is also a corollary of [20, Th.4.1]
at q = 0. The operator R∈ End(F ⊗3) deﬁned by R(|i⟩⊗| j⟩⊗| k⟩) = ∑
a,b,c Rabc
ijk|a⟩⊗| b⟩⊗| c⟩
using Rabc
ijk in Lemma 5.4 is known to satisfy the tetrahedron equation R1,2,4R1,3,5R2,3,6R4,5,6 =
R4,5,6R2,3,6R1,3,5R1,2,4 [25]. Furthermore this R is the q = 0 limit of the 3D R operator including
generic q, which has a long history going back to [13]. See for example [2, 20, 16 ] and references
22 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
therein. We will present a new application of the 3D R operator and the tetrahedron equation to
n-TAZRP in [19].
Example 5.6. We calculate two elements of the combinatorial R: B4⊗ B3→ B3⊗ B4 according
to Proposition 5.5.
R1201,0021
0121,1101 = Tr
(
R1,0
0,1R2,0
1,1R0,2
2,0R1,1
1,1
)
= Tr
(
a+a+k (a−)2a+a−)
=⟨0|(a−)2a+a−a+a+|0⟩ = 1,
R1111,0111
0121,1101 = Tr
(
R1,0
0,1R1,1
1,1R1,1
2,0R1,1
1,1
)
= Tr
(
a+a+a−k a−a+a−)
=⟨0|a−a+a−a+a+a−|0⟩ = 0.
The both elements satisfy the weight conservation, but the one ma tching the combinatorial R is
the former. It coincides with the bottom left vertex in the left hand side of (4.4).
