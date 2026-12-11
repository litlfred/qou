---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-029-kontsevichs-integral-invariants-page-33
section_title: "Kontsevich’s integral invariants (page 33)"
section_number: null
pages: 33-33
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
Hence Σ2 follows from the anti-symmetry of internal vertices in B, from the fact (23) that
ΓD± does not touch the internal vertices of D±, and from the induction hypothesis. The
proof of Σ3 is similar.
Proof of Σ4:
Using the notation of (22), we need to show that σk(SiD) = σk(TD −UiD)
for a diagram D ∈Dk:
σk(TD) −σk(UiD) = 1
k!
 
DCC −(UiD)CC +
X
π∈Sk
(ΛD(π) −ΛUiD(π))
!
using the cocycle property (24) this is
= 1
k!
X
π∈Sk
(ΛD(π) −ΛD(Uiπ) + ΛD(Ui)) = ΛD(Ui) = σk−1(ΓD(Ui)) = σk(SiD).
Proof of Σ5:
Let D ∈Dk be regarded as an element of Dk/Ik. Then
¯χ(¯σk(D)) = 1
k! ¯χ
 
DCC +
X
π∈Sk
ΛD(π)
!
= 1
k!
X
π∈Sk
(πD + (¯χ ◦¯σk−1) (ΓD(Uπ)))
using the induction hypothesis (Σ5) and then lemma 5.5 this is
= 1
k!
X
π∈Sk
(πD + ΓD(Uπ)) = 1
k!
X
π∈Sk
(πD + D −πD) = D.
This concludes the proof of the equivalence of A and B.
Let C = S
i∈I Ci be a presentation of a diagram C ∈C as the union of its connected
components. Deﬁne a co-product ∆C : C →C ⊗C by
∆C(C) =
X
J⊆I

[
i∈J
Ci

⊗

[
i∈I\J
Ci

.
It is easy to verify that
(χ ⊗χ) ◦∆C = ∆◦χ.
(26)
This implies that under the equivalence of A and B, ∆C corresponds to the co-product of A.
From the deﬁnition of ∆C it is easy to check that the primitive elements of the co-algebra B
are the equivalence classes of connected diagrams in C. This concludes the proof of theorem
8.
□
Remark 5.6. The statement of theorem 8 is due to M. Kontsevich [25], as well as the deﬁnition
of the map χ. The above proof is due to the author.
Remark 5.7. The product · on A does not (!) correspond to taking the union of diagrams in
C. Using disjoint union to make B an algebra, this means that the maps A ↔B are vector
space isomorphisms but not algebra isomorphisms. Pulling back to A the product of B, we
see that A is an algebra in two diﬀerent ways, both compatible with its co-product.
Exercise 5.8. Show that in the case of Lie algebras, the proof of theorem 8 can be changed
in a minor way to yield a proof of the full PBW theorem
U(g) ≃S(g)
33
