---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-005-24-non-linear-realizations
section_title: "Non-linear realizations"
section_number: 2.4
pages: 14-15
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Our approach thus far has been to start with an IR free theory and use the symmetries
of theS-matrix—namely, Poincaré symmetry—to build up the operator basis. Are there
any other assumptions that we can make within this framework? The hallmark of IR free
theories is the absence of long range interactions. If there are massless particles, this means
interactions vanish asp→ 0. Suppose we have some massless scalar states|pσ = 0i⟩≡| πi
p⟩
with i = 1,...,n . To ensure the absence of scattering asp→ 0, a suﬃcient condition10 is
if the interpolating ﬁelds vanish with momentum. In a suggestive notation, the ﬁrst such
interpolating ﬁeld in eq. (2.3) is
⟨0|ji
µ(x)|πj
p⟩∼ δijpµe−ip·x, (2.17)
which should be ringing bells about Goldstone’s theorem.
At this stage the ﬁeld appearing in eq. (2.17) is simply some low-energy vector ﬁeld
which (1) interpolates a scalar state and (2) is divergenceless because the scalar is massless.
From these two pieces of knowledge, all we can conclude is that the ﬁeld has a derivative
acting in some unknown manner on a scalar function. To go further and determine this ﬁeld
as some speciﬁc function requires additional input. We do not pursue this avenue here; we
refer to [55, 56] for the very interesting question about constructing EFTs from soft-limits.
Equation (2.17) tells us that any derivatives acting on the vector interpolating ﬁeld
must be traceless and symmetric, becausep2 = 0. This naturally makes one guess that the
appropriate single particle module is essentially the scalar moduleRφ in eqs. (2.3)-(2.4),
but without the “top” componentφ∈ Rφ, i.e. delete all modes fromRφ which do not
vanish aspµ→ 0. Concretely, renaming the ﬁeld in eq. (2.17) toui
µ(x),11 an ansatz for the
appropriate single particle module is
⟨0|ui
µ|πj
p⟩∼ δijpµe−ip·x
⟨0|D{µ1ui
µ2}|πj
p⟩∼ δijp{µ1pµ2}e−ip·x
...
⇒ Ru =


ui
µ
D{µ1ui
µ2}
...

. (2.18)
In sec. 7 we will show this ansatz forRu is correct via the conventional CCWZ Lagrangian
description of non-linear realizations [37, 48].
10At present, this claim is justiﬁeda posteriori from our ﬁeld theory knowledge.
11The CCWZ construction does not directly work with the symmetry currentji
µ, but instead with the
Maurer-Cartan formui
µ, see sec. 7. The two are related byji
µ = Tr
(
Xiξuµξ−1)
with ξ = eiπiXi
. Hence,
both ui
µ and ji
µ interpolate the single pion state, but diﬀer when interpolating multi-pion states.
– 12 –
