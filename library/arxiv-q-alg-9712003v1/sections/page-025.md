---
doc_id: arxiv-q-alg-9712003v1
doc_title: "arXiv:q-alg/9712003v1 29 Nov 1997"
section_id: page-025
section_title: "Page 25"
section_number: null
pages: 25-25
source_pdf: arxiv-q-alg-9712003v1.pdf
source_sha256: 2b2b06a737702f59
toc_source: undetermined
doc_brief: "arXiv:q-alg/9712003v1 29 Nov 1997 — A spider is an axiomatization of the representation theory of a group, quantum group, Lie algebra, or other group or group-like object."
---
In the case of interest, e = [+]. In this case, w might consist entirely of bare strands, or it might have a
component in the shape of a parallelogram or a trapezoid:
c
+
d
d
+
c
These possibilities exactly match the restrictions on the weights of c and d.
Finally, we prove Theorem 6.1:
Proof:
Let Λ+ be the set of all weights λ = aλ1 + bλ2 with a, b ∈Z≥0. Consider the abelian group
Z[Λ+] of formal sums of elements v(λ) for each λ ∈Λ+. Then we can deﬁne a product in Z[Λ+] using the
dimensions of the clasped web spaces:
v(λ1)v(λ2) =
X
λ3
|B(c1c2c∗
3)|v(λ3),
where in the sum each ci is some clasp of weight λi. By Theorem 6.2, there exist bijections
[
d
(B(c1c2d) × B(c3c4d∗)) ∼= B(c1c2c3c4) ∼=
 [
d
B(c2c3d) × B(c4c1d∗)
!
.
These bijections imply that multiplication is associative, and therefore Z[Λ+] is a ring. To establish The-
orem 6.1, it suﬃces to check that the map v(λ) 7→V (λ) induces an isomorphism from Z[Λ+] to the
Grothendieck ring of A2. Using induction, it suﬃces to check that for all λ ∈Λ+,
v(0)v(λ)
=
v(λ)
v(λ1)v(λ)
=
v(λ + λ1) + v(λ −λ1 + λ2) + v(λ −λ2)
v(λ2)v(λ)
=
v(λ + λ2) + v(λ −λ2 + λ1) + v(λ −λ1),
where v(λ) is deﬁned as 0 for λ /∈Λ+, because similar relations hold in the Grothendieck ring. (Note that
we cannot argue from an a priori hypothesis that Z[Λ+] is the Grothendieck ring of a category, because
such a construction assumes the existence of internal clasps, which in turn depends on Theorem 6.1.) In
terms of webs, the ﬁrst relation states that if c and d are two segregated clasps, then B(cd) is empty unless
c = d∗, in which case it has one element. This follows from Lemma 6.5 or from arguments similar to those
of Lemma 6.8. Similarly, the other relations are equivalent to Lemma 6.8.
6.2. The B2 and G2 cases.
Theorem 6.9. Let C be a B2 clasp sequence and let wt C be the corresponding sequence of weights. Then
the vector spaces W(C) and Inv(V (wt C)) have the same dimension.
Theorem 6.10. Let C be an G2 clasp sequence and let wt C be the corresponding sequence of weights. Then
the vector spaces W(C) and Inv(V (wt C)) have the same dimension.
To establish these two results we mainly need to alter various technical deﬁnitions given for the A2 case;
most of the lemmas leading up to Theorem 6.2 and the proof of the theorem then carry over word-for-word.
An H-web in the B2 or G2 spider is the web:
In both the B2 and G2 spiders, one can deﬁne an H-move on a basis web w with two adjacent endpoints
labelled 1 and 2. An H-move at two such endpoints consists of attaching an H-web to w, provided that this
operation does not create an elliptic face, and then replacing an internal double edge by a tetravalent vertex
in the B2 spider or by a perpendicular single edge in the G2 spider:
(B2 case)
