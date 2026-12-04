---
doc_id: arxiv-1501.00855v1
doc_title: "Closure constraints for hyperbolic tetrahedra"
section_id: sec-006-a-the-3-hyperboloid-boosts-and-triangular-matric
section_title: "A The 3-hyperboloid: boosts and triangular matrices"
section_number: null
pages: 7-9
source_pdf: arxiv-1501.00855v1.pdf
source_sha256: f5da871cbb1c94a1
toc_source: outline
doc_brief: "Closure constraints for hyperbolic tetrahedra — 19 sections: Front matter; Introduction; I The flat tetrahedron from normal"
---
Our curved tetrahedron will live in the 3d one-sheet hyperboloid deﬁned as the submanifold of R3,1 of timelike
vectors satisfying:
t2−x2−y2−z2 =κ2, t> 0 (22)
where κ is the curvature radius of the hyperboloid. A useful representation of this hyperboloid is given by the
isomorphism as vector spaces between R3,1 and the space of Hermitian 2×2 matrices H 2. The identiﬁcation is given
by:


t
x
y
z

→
(
t +z x −iy
x +iy t−z
)
=M (23)
This way, the (pseudo-)norm in R3,1 matches the determinant in H 2 for detM = (t +z)(t−z)− (x +iy)(x−iy) =
t2−z2−x2−y2. In the following, we will take κ = 1 for the sake of simplicity and we will thus identify SH 2 (the
space of Hermitian matrices with determinant 1) and our hyperboloid H3.
The action of SO(3 , 1) on 4-vectors (t,x,y,z ) translates into the action by conjugation of SL(2 , C) on Hermitian
matrices in SH 2. Just the same way that we can explore the whole hyperboloid by acting with a boost in SO(3 , 1) on
the unit time-like vector Ω = (1, 0, 0, 0), we can act with SL(2, C) on the identity matrix and get all points on H3 by:
M = ΛΛ†, Λ∈ SL(2, C). (24)
This realizes the identiﬁcation of the homogeneous space H3 as a coset of the Lorentz group:
H3≃ SO(3, 1)/SO(3)≃ SL(2, C)/SU(2). (25)
Diﬀerent choices of section of this coset relate to diﬀerent decompositions of the Lorentz group. We distinguish in
particular:
• The Cartan decomposition:
∀g∈ SL(2, C), ∃!(b,h )∈ SH+
2× SU(2), g =bh, (26)
with
b =e
η
2 ˆu·⃗ σ= coshη
2 I + sinhη
2 ˆu·⃗ σ, η≥ 0, ˆu∈S 2, h =ei θ
2 ˆv·⃗ σ= cosθ
2 I +i sinθ
2 ˆv·⃗ σ, θ∈ [0, 2π], ˆv∈S 2,
where switching the sign of η orθ would be simply re-absorbed by taking the opposite boost/rotation direction,
−ˆu or−ˆv, on the 2-sphere S2. In this case, we represent the points M on the hyperboloid by pure boosts in
SH+(2, C) given as positive Hermitian matrices with unit determinant, that is M =gg† =bb† =b2.
• The Iwasawa decomposition:
∀g∈ SL(2, C), ∃!(𝓁,h )∈ SB(2, C)× SU(2), g =𝓁h, (27)
with
𝓁 =
(
λ 0
z λ−1
)
, λ> 0, z∈ C.
In this case, points M on the hyperboloid are represented by lower triangular matrices with real positive
diagonal in SB(2, C) (the special Borel subgroup of the linear group): M = gg† = 𝓁𝓁†. The advantage of this
representation is that SB(2, C) is indeed a group unlike the set of pure boosts SH +(2, C).
Let us point out that we can switch from one representation to the other by writing the Cartan decomposition of
a triangular matrix 𝓁 (see appendix A for more details):
𝓁 =bh, with h = 𝓁 + (𝓁−1)†
√
2 + Tr (𝓁𝓁†)
, b = 1 +𝓁𝓁†
√
2 + Tr (𝓁𝓁†)
. (28)
A point M = ΛΛ†on the hyperboloid , deﬁned by Λ ∈ SL(2, C), is the equivalence class of all group elements Λ h
with h∈ SU(2). We can choose various representative of this equivalence class, for instance either the pure boost or
triangular matrix coming from the Cartan or Iwasawa decomposition of Λ. This identiﬁes the 3-hyperboloid H3 to
two natural sections of the coset SL(2, C)/SU(2)∼ SH+(2, C)∼ SB(2, C). The Lorentz group SL(2, C) naturally acts
on the hyperboloid by left multiplication and a Lorentz transformation g∈ SL(2, C) maps:
Λ
g∈SL(2,C)
−→ gΛ, M = ΛΛ† g
−→gMg†.
Now we would like to distinguish 3d rotations from 3d translations on the 3-hyperboloid. Rotations are straightfor-
wardly identiﬁed to the action of SU(2) group elements, that is a rotation H∈ SU(2) acts as Λ→HΛ,M→HMH†.
In the pure boost representation, this amounts to the action by conjugation by H∈ SU(2):
Λ
H
−→H Λ = Hbh = (HbH−1) (Hh), with
⏐⏐⏐⏐
b → HbH−1
h → Hh (29)
The action of rotations on the Iwasawa decomposition is more subtle since for H∈ SU(2), the matrix H𝓁H† is no
longer triangular. The action by conjugation of SU(2) becomes non-trivial and we have to adapt the transformation
law for 𝓁 :
Λ
H
−→H Λ = H𝓁h = (H𝓁H′−1) (H′h), with
⏐⏐⏐⏐
𝓁 → H𝓁H′−1
h → H′h , (30)
where the new SU(2) group element H′ is unique and depends on H but also on 𝓁 . The interested reader will ﬁnd
more details in[17].
Translations on hyperboloid are more tricky than rotations. Since they are identiﬁed to the coset SL(2 , C)/SU(2),
there is an ambiguity in the strict deﬁnition of a translation. Diﬀerent choices of sections of the coset leads to diﬀerent
deﬁnitions of translations, which diﬀer by some 3d rotations. The standard choice in special relativity is to use pure
boosts B∈ SH+
2 to represent translations on the hyperboloid, Λ →BΛ:
Λ
B
−→B Λ = Bbh = (Bbk−1) (kh), with
⏐⏐⏐⏐
b → Bbk−1
h → kh , (31)
where we need an extra SU(2) rotation k since the product of two boosts Bb is not generically Hermitian and needs
to be corrected into a pure boost. This leads to the Thomas precession [27] in special relativity.
On the other hand, we can use the Iwasawa decomposition. Translations on the hyperboloid are then given by
Borel elements, which now form a group, and a triangular matrix L∈ SB(2, C) acts as:
Λ
L
−→L Λ = L𝓁h = (L𝓁)h, with
⏐⏐⏐⏐
L𝓁 → L𝓁
h → h . (32)
Thus, since it is far more convenient to use translations which form a group, we will identify in this paper translations
on the hyperboloid as Borel subgroup elements in SB(2 , C). And, it will always be simpler to use the Cartan
decomposition when analyzing the action of rotations, while it is simpler to use the Iwasawa decomposition when
looking at the action of translations.
Now that the basic notations are settled, we can focus on the composition of two translations to form a hyperbolic
triangle.
