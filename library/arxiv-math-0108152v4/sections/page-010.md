---
doc_id: arxiv-math-0108152v4
doc_title: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002"
section_id: page-010
section_title: "Page 10"
section_number: null
pages: 10-10
source_pdf: math-0108152v4.pdf
source_sha256: 255412eeae3bcf77
toc_source: undetermined
doc_brief: "arXiv:math/0108152v4 [math.DG] 28 Jan 2002 — 30 sections: Page 1; Page 2; Page 3"
---
10
P. P. BOALCH
The next step is to convert M into a ﬁbre bundle M′ →treg/W with ﬂat connection
(where W := N(T)/T is the Weyl group), so that one obtains a holonomy action of the
full braid group Bg := π1(treg/W) on the ﬁbres, rather than just an action of the pure
braid group Pg := π1(treg). (This step is closely related to a similar step taken by Toledano
Laredo in [36].) One would like simply to quotient M by an action of W covering the
standard free action on treg. Indeed if there was a homomorphic section W →N(T) ⊂G
of the canonical projection πN : N(T) →W, then we could simply act on M by constant
gauge transformations. However there is no such section in general, even for SL2(C). (For
GLn(C) one may use the section given by ‘permutation matrices’ but here we require a
general approach.)
The standard way around this problem was found by Tits [35]; there is a ﬁnite abelian
extension
1 →Γ1 →Γ
πΓ
−→W →1
of W (where Γ is ﬁnite and Γ1 is abelian) and an inclusion ι : Γ֒ →N(T) covering the
identity in W (i.e. so that πN ◦ι = πΓ). The group Γ is Tits’ extended Weyl group.
Remark 12. A construction of Γ is as follows. Choose a positive Weyl chamber, label the
simple roots by i = 1, . . . , n and choose Chevalley generators {ei, fi, hi} of g as usual. Let
ti := exp(fi) exp(−ei) exp(fi) ∈G.
One then knows (from [35]) that 1) these ti satisfy the braid relations for g and so
determine a homomorphism Bg →G, and 2) the image Γ of Bg in G has the properties
stated above. (We note for later use that replacing ti by t−1
i
here determines another
homomorphism Bg →G with the same image.)
We could now act with Γ on M by gauge transformations, but then the quotient would
not be a ﬁbre bundle over treg/W, since this action is not free (e.g. Γ1 acts trivially on
formal types, but non-trivially on other connections). To get around this we ﬁrst pull
back M →treg to the Galois Γ1 cover btreg of treg. (In other words btreg := etreg/K, where
etreg is the universal cover of treg and K := ker(Bg →Γ) = ker(Pg →Γ1).) Then deﬁne
c
M := pr∗(M) to be the pullback of the bundle M along the covering map pr : btreg →treg.
The connection on M pulls back to a ﬂat connection on c
M →btreg.
Finally we can now act with Γ on c
M by gauge transformations, covering the canonical
free action of Γ on btreg, to obtain a ﬁbre bundle M′ := c
M/Γ →treg/W. In summary we
have the commutative diagram:
c
M
−→
M
M′
y
y
y
btreg
pr
−→
treg
−→
treg/W,
(3)
where the horizontal maps are ﬁnite covering maps and the vertical maps are ﬁbrations.
Lemma 13. The connection on c
M = pr∗(M) is Γ invariant and so descends to a ﬂat
connection on M′ →treg/W.
