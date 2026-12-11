---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-024-kontsevichs-integral-invariants-page-28
section_title: "Kontsevich’s integral invariants (page 28)"
section_number: null
pages: 28-28
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
determine the constant of proportionality. This is a simple computation — in degree 1, the
diﬀerence between Z(Ko) and Z(Ku) comes from the diﬀerence between integrating
dz −dz′
z −z′
along a contour in which z passes near but above z′ and along a contour in which z passes
near but under z′. By Cauchy’s theorem this is 2πi. Repeating this m times for each of the
m double points of KD, we get (2πi)m and this exactly cancels the (2πi)m in the denominator
of (14). This proves that W = Wm(V (W)).
Next, let V be a Vassiliev invariant of type m. By the above discussion,
Wm(V −V (Wm(V ))) = Wm(V ) −Wm(V (Wm(V ))) = Wm(V ) −Wm(V ) = 0.
In other words, V and V (Wm(V )) diﬀer by an invariant whose mth derivative vanishes.
Namely, by an invariant of type m −1.
□
Remark 4.8. The argument in section 4.4.2 together with Kohno’s theorem [24] immediately
imply theorem 5, as was observed by Piunikhin [33].
Problem 4.9. Is Kontsevich’s construction the same as the Reshetikhin-Turaev construc-
tion? In other words, consider the diagram:
{g, R, m}
theorem 4 ւ
ց theorem 5
W
←−−−−−−
−−−−−−→
theorem 1
V
.
(19)
Theorem 5 says that the two ways of getting from a triple {g, R, m} to W are the same.
Is it also true that the two ways of getting from such a triple to V are the same? Notice
that in the Reshetikhin-Turaev construction g-invariance is broken by a choice of a Car-
tan sub-algebra (and then the result is shown not to depend on that choice), whereas in
Kontsevich’s construction (deﬁnition 4.4) g-invariance is never broken. This means that if
the two constructions do agree, then Kontsevich’s is perhaps somewhat “better”. Warning:
Low order computations show that for diagram (19) to commute, ˜Z should be redeﬁned to
be Z(K)/Z(∞)c/2. This does not change the conclusions of theorems 13 and 1, but does
invalidate theorem 9. It appears that [16, 17] imply a positive answer to this problem, but
the details of such an argument are yet to be carefully checked.
Problem 4.10. Is Kontsevich’s construction the same as the Chern-Simons construction
alluded to in the beginning of section 4?
Problem 4.11. The statement of theorem 1 is purely combinatorial, and one would expect
that the proof would also be combinatorial.
I see the analytical proof given here as a
temporary argument until a combinatorial proof will be found. See also problem 7.3.
5. The primitive elements of A
5.1. Theorem 8 from the perspective of Lie algebras. One of the versions of the
Poincare-Birkhoﬀ-Witt (PBW) theorem (see e.g. [15, sec. 2.4.10]) says that the universal
enveloping algebra U(g) of a Lie algebra g is canonically isomorphic to the symmetric algebra
28
