---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-023-kontsevichs-integral-invariants-page-27
section_title: "Kontsevich’s integral invariants (page 27)"
section_number: null
pages: 27-27
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
Proof. Clearly, ˜Z(K) is invariant under deformations that do not change the number of
critical points of K, and the only thing that remains to be checked is its invariance under
the move (17). So let Kc and Ks be two knots that are identical other then that in some
place Kc has the ﬁgure in the left side of (17) while in the same place Ks has the ﬁgure on
the right side of (17). We need to show that in Ar
C,
Z(Kc) = Z(∞)Z(Ks).
Using deformations as in section 4.3.3 we can move the ‘humps’ of Kc to be very far from the
rest of the knot, and shrink them to be very small. This done, we can ignore contributions to
Z(Kc) coming from pairings in which any of the pairs connect the humps to the rest of the
knot. Hence Z(Kc) factors to a part which is the same as in Z(Ks) times contributions that
come from pairings that pair the ‘humpy’ part of Kc to itself. But as the following ﬁgure
shows, for the same reasons as in section 4.3.3, these contributions are precisely Z(∞):
□
Exercise 4.5. Show that ˜Z(K) is in fact real: ˜Z(K) ∈Ar
R.
Hint 4.6. Use the fact that the transformation t →−t, z →¯z maps a knot to an equivalent
knot, while mapping Ωn,n to minus its conjugate.
Remark 4.7. Kontsevich [25], building on some work of Drinfel’d ([16] and [17]), has proven
that ˜Z(K) has rational coeﬃcients.
4.4. Proof of theorem 1.
4.4.1. Proof of part (2) of theorem 1. A weight system W of degree m is just a linear
functional on GmAr
R. Extend it by zero to all of Ar
R, and deﬁne
V (W)(K) = W( ˜Z(K)).
□
4.4.2. Proof of part (3) of theorem 1. Let W be a degree m weight system. To show that
W = Wm(V (W)) it is enough to show that if D ∈GmDc is a chord diagram of degree m and
if KD is an embedding of D in the sense of section 2.2, then (for the natural extension of ˜Z
to knots with double points, deﬁnition 1.2):
˜Z(KD) = ¯D + (terms of degree > m),
where ¯D is the class of D in Ar
R. In view of (18), it is enough to prove the same for Z rather
than for ˜Z. If two knots Ko and Ku are identical except that two of their strands form
an overcrossing in Ko and an undercrossing in Ku, it is clear that the only contributions
to Z(Ko) −Z(Ku) come from pairings in which these two strands are paired. Z(KD) is a
signed sum of Z evaluated on 2m knots, and this sum can be partitioned in pairs like the
above Ko,u around m diﬀerent crossings — and thus contributions to Z(KD) come only from
pairings that pair the strands near any of the m double points of KD. This implies that
the lowest degree contribution to Z(KD) is at least of degree m. In degree m the pairing
P is determined by the above restriction. It is easy to see that in that case DP = D, and
therefore the piece of degree precisely m in Z(KD) is proportional to ¯D.
It remains to
27
