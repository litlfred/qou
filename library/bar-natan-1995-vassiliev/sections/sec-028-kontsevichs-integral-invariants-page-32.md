---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-028-kontsevichs-integral-invariants-page-32
section_title: "Kontsevich’s integral invariants (page 32)"
section_number: null
pages: 32-32
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
= σk−1















...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...
...















STU
= σk−1















...
...
...
...
...
...
...
...
...
...
...
...















IHX
= 0.
Here the IHX identity (Σ3) was used to deduce the last equality, and the STU identity
(Σ4) was used separately in each row to deduce the preceding equality.
Having shown that ΛD vanishes on the generators of K, it is rather easy to conclude that
ΛD vanishes identically on K. Notice that all the generators of K are of the form W1−W2 for
some W1,2 ∈M. Notice also that (23) implies that Λ has the following ‘cocycle property’:
ΛD(V W) = ΛW D(V ) + ΛD(W),
(V, W ∈M; D ∈Dk).
(24)
Therefore, if V WZ is a general element of K where W = W1 −W2 is one of the generators
considered above, then
ΛD(V W1Z −V W2Z) =(ΛW1ZD(V ) −ΛW2ZD(V )) + (ΛZD(W1) −ΛZD(W2))
+ (ΛD(Z) −ΛD(Z)).
(25)
In (25) the ﬁrst term vanishes because W1 −W2 ∈K implies that W1 = W2 as permutation
in Sk and thus W1ZD = W2ZD, the middle term vanishes as was shown above and the last
term vanishes trivially.
□
Let us return to the construction of σk and the proof of theorem 8. Lemma 5.5 means
that given any D ∈Dk and π ∈Sk we can set ΛD(π) = σk−1(ΓD(Uπ)) where Uπ is any
presentation of π. Given any diagram D ∈Dk let DCC be the Chinese character obtained
from D by removing its directed line, and set
σk(D) = 1
k!
 
DCC +
X
π∈Sk
ΛD(π)
!
.
For a diagram D having less than k external vertices, just set σk(D) = σk−1(D).
Proof of Σ1:
Any Chinese character C ∈Ck is of the form C = DCC for some D ∈Dk,
and clearly χ(C) = P
ρ ρD. Therefore
σk(χk(C)) = σk
 X
ρ∈Sk
ρD
!
= 1
k!
 X
ρ∈Sk
(ρD)CC +
X
ρ,π∈Sk
ΛρD(π)
!
by the cocycle property (24) this is
= DCC + 1
k!
X
ρ,π∈Sk
(ΛD(πρ) −ΛD(ρ)) = C +
X
λ∈Sk
ΛD(λ) −
X
ρ∈Sk
ΛD(ρ) = C.
Proof of Σ2 and Σ3:
If the two diagrams D± ∈Dk diﬀer only by the orientation of one
of their internal vertices, then clearly DCC
+
and DCC
−
also diﬀer only by such an orientation.
32
