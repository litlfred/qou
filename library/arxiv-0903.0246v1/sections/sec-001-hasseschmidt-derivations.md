---
doc_id: arxiv-0903.0246v1
doc_title: "Hasse–Schmidt derivations, divided powers and diﬀerential smoothness"
section_id: sec-001-hasseschmidt-derivations
section_title: "Hasse–Schmidt derivations"
section_number: null
pages: 4-6
source_pdf: 0903.0246v1.pdf
source_sha256: f5ec688eba8d3c6f
toc_source: outline
doc_brief: "Hasse–Schmidt derivations, divided powers and diﬀerential smoothness — Let k be a commutative ring, A a commutative k-algebra and D the ﬁltered ring of k-linear diﬀerential operators of A."
---
Hasse–Schmidt derivations
In this section, k
f−→A
g−→B will be ring homomorphisms. For each integer
m ≥0 we set Bm = B[t]/(tm+1) and for m = ∞, B∞= B[[t]]. We can view
Bm as a k–algebra in a natural way (for m ≤∞).
A Hasse–Schmidt derivation (over k) ([7]; see also [10], §27, and [13], [14]
for more recent references) of length m ≥1 (resp. of length ∞) from A to B,
is a sequence D = (D0, D1, . . . , Dm) (resp. D = (D0, D1, . . . )) of k–linear maps
Di : A −→B, satisfying the conditions:
D0 = g,
Di(xy) =
X
r+s=i
Dr(x)Ds(y)
for all x, y ∈A and all i. In particular, the component D1 is a k-derivation
from A to B. Moreover, Di vanishes on f(k) for all i > 0. When A = B and
g = IdA, we simply say that D is a Hasse–Schmidt derivation of A (over k).
We write HSk(A, B; m) for the set of all Hasse–Schmidt derivations (over k) of
length m from A to B, HSk(A, B) = HSk(A, B; ∞), HSk(A; m) = HSk(A, A; m)
and HSk(A) = HSk(A, A; ∞).
It is clear that the map
(D0, D1) ∈HSk(A, B; 1) 7→D1 ∈Derk(A, B)
(1)
is a bijection.
For any b ∈B and any D ∈HSk(A, B; m), the sequence D′ deﬁned by
D′
0 = g and D′
r = brDr for r > 0 is again a Hasse–Schmidt derivation over k of
the length m from A to B, which will be denoted by b•D.
Any Hasse–Schmidt derivation D ∈HSk(A, B; m) is determined by the k-
algebra homomorphism Φ : x ∈A 7→Pm
i=0 Di(x)ti ∈Bm with Φ(x) ≡g(x)
mod t.
When B = A and g = IdA the k-algebra homomorphism Φ can be
uniquely extended to a k-algebra automorphism eΦ : Am →Am with eΦ(t) = t:
eΦ
 m
X
i=0
aiti
!
=
m
X
i=0
Φ(ai)ti.
4
So, we have a bijection between HSk(A; m) and the subgroup of Autk−alg(Am)
consisting of the automorphisms eΦ satisfying eΦ(a) ≡a mod t for all a ∈A and
eΦ(t) = t. In particular, HSk(A; m) inherits a canonical group structure which
is explicitly given by D ◦D′ = D′′ with
D′′
n =
X
i+j=n
Di ◦D′
j
for all n,
the identity element of HSk(A; m) being (IdA, 0, 0, . . .).
It is clear that in the case A = B, g = IdA and m = 1, the map (1) is an
isomorphism of groups and so HSk(A; 1) is abelian.
For 1 ≤m ≤q ≤∞, the m-truncation τqm(D) = (D0, D1, . . . , Dm) of
any Hasse–Schmidt derivation D ∈HSk(A, B; q) is obviously a Hasse–Schmidt
derivation (over k) of length m.
Since any D ∈HSk(A, B) is determined by its ﬁnite truncations, we have:
HSk(A, B) = lim
←HSk(A, B; m).
Let us note that τqm(b•D) = b•τqm(D).
When A = B, the truncation maps τqm : HSk(A; q) →HSk(A; m) are group
homomorphisms and the projective limit above can be taken in the category of
groups. In the case m = 1, since HSk(A; 1) ≡Derk(A), we can think on τq1
as a group homomorphism τq1 : HSk(A; q) →Derk(A) satisfying τq1(a•D) =
aτq1(D).
We say that a k-derivation δ : A →A is q-integrable (over k) [9]
if there is a Hasse–Schmidt derivation D ∈HSk(A; q) of length q such that
τq1(D) = D1 = δ. In such a case we say that D is a q-integral of δ. The set of
q-integrable k-derivations of A, denoted by IDerk(A; q), is a submodule of the
A-module Derk(A) since it is the image of τq1. We say that δ is integrable if it is
∞-integrable. The set of integrable k-derivations of A is denoted by IDerk(A).
We have exact sequences of groups
1 →ker τq1 −→HSk(A; q) →IDerk(A; q) →0,
(2)
Derk(A) = IDerk(A; 1) ⊃IDerk(A; 2) ⊃IDerk(A; 3) ⊃· · · ,
IDerk(A) ⊂
\
q∈N
IDerk(A; q).
More generally, we say that a Hasse–Schmidt derivation D′ ∈HSk(A; m) of
length m is q-integrable (over k) if there is a Hasse–Schmidt derivation D ∈
HSk(A; q) of length q such that τqm(D) = D′. In such a case we say that D is
a q-integral of D′. We say that D′ is integrable if it is ∞-integrable.
(1.1.1) Example.
Let q ≥1 be an integer.
If q! is invertible in A, then
any k-derivation δ of A is q-integrable: we can take D ∈HSk(A; q) deﬁned by
Di = δi
i! for i = 0, . . . , q, and τq1(D) = δ. In the case q = ∞, if Q ⊂A, one
proves in a similar way that any k-derivation of A is integrable.
(1.1.2) Proposition.
Let us assume that A is a 0-smooth k-algebra. Then
any k-derivation of A is integrable.
Proof.
It is enough to prove that, for each m ≥1, the map τm+1,m :
HSk(A; m + 1) →HSk(A; m) is surjective. Let D ∈HSk(A; m) and let Φ :
5
A →Am = A[[t]]/(tm+1) be the corresponding homomorphism of k-algebras.
Since A is 0-smooth over k (cf. [10], p. 193), we obtain a commutative diagram
k
f

/ Am+1
projection

A
Φ
/
Φ′
<z
z
z
z
z
z
z
z
Am
and D = τm+1,m(D′), where D′ ∈HSk(A; m + 1) is the Hasse–Schmidt deriva-
tion corresponding to Φ′.
Q.E.D.
The following proposition answers a natural question.
(1.1.3) Proposition.
Assume that Derk(A) is a ﬁnitely generated A-module
and that Derk(A) = IDerk(A).
Then, for each m ≥1, any Hasse–Schmidt
derivation D′ ∈HSk(A; m) is (m + 1)-integrable, and a fortiori it is integrable.
Proof.
The proof is a consequence of [5], §2. Let δ1, . . . , δn be a system of
generators of the A-module Derk(A) and let Di ∈HSk(A) be an integral of δi.
From theorem 2.8 in loc. cit. there exist Cld ∈A, 1 ≤d ≤n, 1 ≤l ≤m, such
that
D′
i =
i
X
m=1







X
|λ|=i
|µ|=m
λ⪰µ
n
Y
d=1
X
l∈N
µd
+
|l|=λd
µd
Y
q=1
Clqd







Dµ
(3)
for all i = 1, . . . , m, where we write λ ⪰µ for λd ≥µd, d = 1, . . . , n, and if
µd = 0 then λd = 0,
Dµ = D1
µ1 ◦· · · ◦Dn
µn
and
X
l∈N
µd
+
|l|=λd
µd
Y
q=1
Clqd = 1
if
µd = λd = 0.
Let us take arbitrary elements Cm+1,d ∈A (for instance Cm+1,d = 0) for d =
1, . . . , n and let D′
m+1 be deﬁned by the equation (3) for i = m + 1.
The
sequence (D′
0 = IdA, D′
1, . . . , D′
m, D′
m+1) is a Hasse–Schmidt derivation of A of
length m + 1 and so D′ is (m + 1)-integrable.
Q.E.D.
(1.1.4) Remark. Assuming that Derk(A) is a free A-module and δ1, . . . , δn is
a basis in the proposition above, the sequence Cld ∈A, 1 ≤d ≤n, 1 ≤l ≤m,
is uniquely determined and the choice Cm+1,d = 0 gives a “canonical” integral
of D′.
In example (3.1.6) we will see that if A is a “normal crossing” k-algebra,
then any k-derivation of A is integrable.
