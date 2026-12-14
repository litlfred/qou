---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-011-chunks-56-60
section_title: "chunk of 120 liness 56-60"
pages: 56-60
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
r−1
) + s(c2 − w
1
r−1 − w
0
r−2
) = 0, . . ., d(cr − w
r−1
r−1 − . . . − w
0
0
) + s(−W) = 0.
The coboundary condition [X]r−1 = dr[Y ]r−1 gives X = dbr +sZ +d(v
0
0 +. . .+v
r−1
r−1
),
where sY = 0, dY +sb1 = 0, . . ., dbr−1 +sbr = 0. The choices c
′
1 = c1 −w
0
r−1
, . . ., c′
r =
cr −w
r−1
r−1 −. . .−w
0
0
, c
′
r+1 = −W, respectively v
′j
j = v
j
j
for j = 0, . . ., r−1 and v
r
r = br,
v
r−1
r = br−1, . . ., v
1
r = b1, v
0
r = Y , show that H(dr) is defined by the same equations
as H(dr−1) with r − 1 replaced by r, as it should.
78

Because the maximum form degree is n, one has dn ≡ 0 and the construction
stops.
It is now possible to define spaces Er ⊂ Er−1 ⊂ E0 ⊂ Ω and spaces Fr−1 ⊂ Er−1 ⊂
Ω for r = 1, . . ., n such that Er−1 = Er ⊕ dr−1Fr−1 ⊕ Fr−1 with Er ≃ H(dr−1). This
leads to the decomposition
E0 = En ⊕ (dn−1Fn−1 ⊕ Fn−1) ⊕ (dn−1Fn−1 ⊕ Fn−1) ⊕ . . . ⊕ (d0Fn−1 ⊕ F0). (9.19)
Note that this decomposition involves choices of representatives (Ei) and of supplementary subspaces (Fi) and is not “canonical”. But it does exist.
The e
0
αs
are elements of a basis of En. They can be lifted s times to form degree
n, i.e., they are of form degree n − s. The element 1 also belongs to En. The hˆ
ir and
h
0
ir
are elements of a basis of drFr and Fr respectively.
9.8 Appendix 9.B: Proof of theorem 9.2
We verify here that if a basis (9.9) with properties (9.10) and (9.11) exists, then a
basis of H(s|d) is given by (9.12).
The set (9.12) is complete. Suppose that sωl+dωl−1 = 0, sωl−1+dωl−2 = 0, . . .,
sω0 = 0 where the superscript indicates the length of the descent (number of lifts)
rather than the form-degree. We shall prove that then
ω
l = C +
X
0≤q≤l
X
r≥l−q
λ
ir
q h
l−q
ir +
X
0≤p≤l
X
s≥l−p
µ
αs
p
e
l−p
αs + sηl + d[η
l−1 +
X
r≥0
ν
(l)ir hr
ir
], (9.20)
with C a constant and η
−1 = 0.
To prove this, we proceed recursively in the length l of the descent. For l = 0, we
have sω0 = 0. Using the assumption that the h
0
’s, hˆ’s, e
0
’s and the number 1 provide
a basis of H(s), this gives ω
0 = C+
P
r≥0
λ
ir
0 h
0
ir +
P
s≥0 µ
αs
0
e
0
αs +
P
r≥0
ν
(0)ir hˆ
ir +sη˜
0 = P
r≥0
λ
ir
0 h
0
ir +
P
s≥0 µ
αs
0
e
0
αs + sη0 + d(
P
r≥0
ν
(0)ir hr
ir
), where η
0 = ˜η0 +
P
r≥0
ν
(0)ir h
r+1
ir
.
This is (9.20) for l = 0.
We assume now that (9.20) holds for l = L. Then we have for l =
L + 1, that in sωL+1 + dωL = 0, ω
L is given by (9.20) with l replaced by
L. Using (9.10) and (9.11), one gets dωL = s[−
P
0≤q≤L
P
r≥L−q+1 λ
ir
q h
L−q+1
ir − P
0≤p≤l
P
s≥L−p+1 µ
αs
p
e
L−p+1
αs − dηL −
P
0≤q≤L
λ
iL−q
q h
L−q+1
iL−q
] + P
0≤q≤L
λ
iL−q
q hˆ
iL−q
. Injecting this into sωL+1 + dωL = 0, we find, using the properties of the basis and
the first relation of (9.10), on the one hand that λ
iL−q
q = 0, and on the other
hand that ω
L+1 = C +
P
0≤q≤L
P
r≥L−q+1 λ
ir
q h
L−q+1
ir +
P
0≤p≤l
P
s≥L−p+1 µ
αs
p
e
L−p+1
αs +
P
r≥0
λ
ir
L+1h
0
ir +
P
s≥0 µ
αs
L+1e
0
αs + sηL+1 + d[η
L +
P
r≥0
ν
(L+1)ir hr
ir
], which is precisely
(9.20) for l = L + 1.
The elements of (9.12) are cohomologically independent. Suppose now that
C +
X
0≤q≤l
X
r≥l−q
λ
ir
q h
l−q
ir +
X
0≤p≤l
X
s≥l−p
µ
αs
p
e
l−p
αs = sη˜
(l) + dη(l)
. (9.21)
79

We have to show that this implies that λ
ir
q = 0, µ
αs
p = 0 and C = 0.
Again, we proceed recursively on the length of the descent. For l = 0, we have
C +
P
r≥0
λ
ir
0 h
0
ir +
P
s≥0 µ
αs
0
e
0
αs = sη˜
(0) + dη(0). Applying s and using the triviality
of the cohomology of d, we get that η
(0) is an s modulo d cocycle, sη(0) + d(·) =
0 (without constant since the equations of motion are consistent). Suppose that
the descent of η
(0) stops after l′
steps with 0 ≤ l
′ ≤ n − 1, i.e., η(0) ≡ η(0)l
′
with
sη(0)l
′
+ dη(0)l
′−1 = 0, . . ., sη(0)0 = 0 (again no constant here). It follows that η
(0)l
′
is
given by (9.20) with l replaced by l
′
. Evaluating then dη(0)l
′
in the equation for l = 0
and using the properties of the basis implies that λ
ir
0 = µ
αs
0 = C = 0.
Suppose now that the result holds for l = L. If we apply s to (9.21) at l = L + 1
and use the triviality of the cohomology of d we get P
0≤q≤L
P
r≥L+1−q
λ
ir
q h
L−q
ir +
P
0≤p≤L
P
s≥L+1−p µ
αs
p
e
L−p
αs = sη(L+1) + d( ). The induction hypothesis implies then
that λ
ir
q = 0 = µ
αs
p
for 0 ≤ q ≤ L and 0 ≤ p ≤ L. This implies that the relation at
l = L+ 1 reduces to P
r≥0
λ
ir
L+1h
0
ir +
P
s≥0 µ
αs
L+1e
0
αs = sη˜
(l) +dη(l)
. As we have already
shown, this implies that λ
ir
L+1 = 0 = µ
αs
L+1.
80

10 Cohomology in the small algebra
10.1 Definition of small algebra
The “small algebra” B is by definition the algebra of polynomials in the undifferentiated ghosts C
I
, the gauge field 1-forms AI and their exterior derivatives dCI and
dAI.
B = {polynomials in C
I
, AI, dCI, dAI}.
It is stable under d and s (b ∈ B ⇒ db ∈ B, sb ∈ B). This is obvious for d and holds
for s thanks to
s CI =
1
2
e fJK
IC
KCJ
, s AI = −dCI − e fJK
IC
JAK,
s dCI = −e fJK
IC
J dCK, s dAI = e fJK
I
(C
KdAJ − AJ dCK). (10.1)
Accordingly, the cohomological groups H(s|d, B) of s modulo d in B are well defined10.
The small algebra B is only a very small subspace of the complete space of all
local forms (in fact B is finite dimensional whereas the space of all local forms is
infinite dimensional). Nevertheless it provides a good deal of the BRST cohomology
in Yang-Mills theories, in that it contains all the antifield-independent solutions of
the consistency condition sa+db = 0 that descend non-trivially, in a sense to be made
precise in section 11. Furthermore, it will also be proved there that the representatives
of H(s|d, B) remain nontrivial in the full cohomology, with only very few possible
exceptions.
For this reason, the calculation of H(s|d, B) is an essential part of the calculation
of H(s|d) in the full algebra. This calculation was done first in [96, 97] (in fact in the
universal algebra defined below).
Let us briefly outline the construction of H(s|d, B) before going into the details.
It is based on an analysis of the descent equations described in Section 9. The central
task in this approach is the explicit construction of a particular basis of H(s, B) as in
theorem 9.1 which provides H(s|d, B) by theorem 9.2. Technically it is of great help
that the essential steps of this construction can be carried out in a free differential
algebra associated with B. This is shown first.
10.2 Universal algebra
The free differential algebra associated with B is denoted by A. It was called the
“universal algebra” in [96, 97]. It has the same set of generators as B, but these are
not constrained by the condition coming from the spacetime dimension that there is
no exterior form of form-degree higher than n.
Explicitly, A is generated by anticommuting variables C
I
A, AIA and commuting
variables (dC)
I
A, (dA)
I
A which correspond to C
I
, AI, dCI and dAIrespectively, A is
the space of polynomials in these variables,
A = {polynomials in C
I
A, AI
A, (dC)
I
A, (dA)
I
A}.
10Note that s and γ coincide in the small algebra, which contains no antifield.
81

These variables are subject only to the commutation/anticommutation relations
C
I
AC
J
A = −C
J
AC
I
A etc but are not constrained by the further condition that the forms
are zero whenever their form-degree exceeds n. Thus, the free differential algebra A
is independent of the spacetime dimension; hence its name “universal”.
The fundamental difference between A and B is that the AI
A, (dC)
I
A and (dA)
I
A
are variables by themselves, whereas their counterparts AI, dCI and dAI are composite objects containing the differentials dxµ and jet space variables (fields and their
derivatives), AI = dxµAI
µ
, dCI = dxµ∂µC
I
, dAI = dxµdxν ∂µAI
ν
.
The universal algebra A is infinite dimensional, whereas B is finite dimensional
since the spacetime dimension bounds the form-degree of elements in B. By contrast,
A contains elements with arbitrarily high degree in the (dC)
I
A and (dA)
I
A.
The usefulness of A for the computations in the small algebra rests on the fact that
A and B are isomorphic at all form-degrees smaller than or equal to the spacetime
dimension n. To make this statement precise, we first define a ”p-degree” which is
the form-degree in A,
p = A
I
A
∂
∂AI
A
+ (dC)
I
A
∂
∂(dC)
I
A
+ 2(dA)
I
A
∂
∂(dA)
I
A
,
and clearly coincides with the form-degree in B for the corresponding objects. The pdegree is indicated by a superscript. A and B decompose into subspaces with definite
p-degrees,
B =
Mn
p=0
B
p
, A =
M∞
p=0
A
p
.
We then introduce the natural mappings π
p
from Apto B
p which just replace each
generator C
I
A, AI
A, (dC)
I
A, (dA)
I
A by its counterpart in B,
π
p
:
(
Ap −→ Bp
a(CA, AA,(dC)A,(dA)A) 7−→ a(C, A, dC, dA) .
(10.2)
These mappings are defined for all p, with B
p ≡ 0 for p > n. Evidently they are
surjective (each element of B
p
is in the image of π
p
). The point is that they are also
injective for all p ≤ n. Indeed, the kernel of π
p
is trivial for p ≤ n by the following
lemma:
Lemma 10.1 For all p ≤ n, the image of a
p ∈ Ap under πp
vanishes if and only if
a
p
itself vanishes,
∀ p ≤ n : π
p
(a
p
) = 0 ⇔ a
p = 0. (10.3)
Lemma 10.1 holds due to the fact that the components AI
µ
, ∂µC
I
, ∂[µAI
ν]
of
AI, dCI, dAI are algebraically independent variables in the jet space (see section 4) and occur in elements of B always together with the corresponding differential(s). For instance, consider a
p = kI1...IpA
I1
A . . .AIp
A where the kI1...Ip are constant coefficients. Without loss of generality the kI1...Ip are antisymmetric since the
AI
A anticommute. Hence, one has a
p = p!
P
Ii<Ii+1
kI1...IpA
I1
A . . .AIp
A and π
p
(a
p
) =
82

p!
P
Ii<Ii+1
kI1...IpA
I1
. . .AIp
. Vanishing of π
p
(a
p
) in the jet space requires in particular
that the coefficients of (dx1A
I1
1
). . .(dxpA
Ip
p ) vanish, for all sets {I1, . . ., Ip : Ii < Ii+1}.
This requires vanishing of all coefficients kI1...Ip
, and thus a
p = 0. The general case is
a straightforward extension of this example.
We can thus conclude:
Corollary 10.1 The mappings π
p are bijective for all p ≤ n and establish thus isomorphisms between Ap and B
p
for all p ≤ n.
In order to use these isomorphisms, A is equipped with differentials sA and dA
which are the counterparts of s and d. Accordingly, sA and dA are defined on the
generators of A as follows:
ZA sA ZA dA ZA
C
I
A
