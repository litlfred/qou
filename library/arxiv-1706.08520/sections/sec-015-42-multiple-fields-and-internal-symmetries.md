---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-015-42-multiple-fields-and-internal-symmetries
section_title: "Multiple fields and internal symmetries"
section_number: 4.2
pages: 31-33
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
For a general EFT we can have multiple ﬁelds{Φi} transforming under some internal
symmetrygroup G. AfterremovingtheEOMredundancy, theoperatorspace J isgenerated
by the single particle modulesRΦi. In the following we assume:
– 29 –
• The ﬁeldsΦi transform linearly underG, so that the single particle modules form
linear representations RG,Φi under G. The non-linear case is more subtle and we
address it in section 7.
• TheRΦi form representationsRSO(d+2,C),Φi of the conformal group. This assumption
is easily relaxed, as the splittingH =H0 + ∆H and the formula forH0, eq. (4.16a),
can be derived using the diﬀerential form technique described in [39] and sec. 7.2.
We presently stick to this assumption primarily for concreteness, where it includes
(see sec. 3.1) scalarsφi, spinors ψi, as well asd/2-form ﬁeld strengthsFi in even
dimensions.
With these assumptions we haveRΦi = RSO(d+2,C),Φi⊗RG,Φi with the associated
characterχΦi(q,x,y ) =~χSO(d+2,C),Φi
(q;x)χG,Φi(y), wherey = (y1,...,y rank(G))collectively
denotes the coordinates of the torus ofG. Speciﬁcally,
χφi(q,x,y ) =~χ[∆0;0](q;x)χG,φi(y), (4.21a)
χψi(q,x,y ) =~χ[∆0+ 1
2 ;( 1
2,..., 1
2,± 1
2 )](q;x)χG,ψi(y), (4.21b)
χFi(q,x,y ) =~χ[∆0+1;(1,...,1,±1)](q;x)χG,Fi(y) ( d even), (4.21c)
We next construct the character generating functionZ({Φi},q,x,y ) for the operator
spaceJ. Letting
ZΦi(Φi,q,x,y ) =



1
detRΦi
(
1− Φig
) = PE
[
ΦiχΦi
]
Bosonic ﬁelds
detRΦi
(
1 + Φig
)
= PEf
[
ΦiχΦi
]
Fermionic ﬁelds
(4.22)
we have
Z({Φi},q,x,y ) =
∏
i
ZΦi(Φi,q,x,y ) = PE
[∑
i
ΦiχΦi(q,x,y )
]
, (4.23)
where it is understood that proper care of statistics is taken in the plethystic exponential.
The operator basisK then consists of G-invariant scalar conformal primaries inJ.
Everything in the derivation ofH(φ,p ) in section 4.1 continues to hold when we allow for
multipleRΦi. To further project out theG-singlets, we simply integrate overG. Thus, the
results in eq. (4.16) are modiﬁed by replacingZ(φ,q,x ) with Z({Φi},q,x,y ) and adding a∫
dµG(y) in front, wheredµG(y) is the Haar measure ofG.
Two comments/caveats about our formalism are as follows. First, for scalar ﬁeldsφ
and spinor ﬁeldsψ, our Hilbert series does not count their kinetic terms|Dφ|2 =φ†(−D2)φ
or ¯ψi/Dψ, as these terms are proportional to the EOM. This is not the case for gauge ﬁelds,
as we work withFµν as opposed toAµ, as discussed in sec. 2.5 (see also comments there
on the treatment of the covariant derivative). Second, knowing the possible generating
representations, eq. (4.21), gives us the means to explicitly evaluate the last two terms in
∆H(φ,p ) of eq. (4.16b). This is worked out in app. D. We emphasize that while∆H(φ,p ) is
conceptually important, computing it is often of little practical relevance: it only contains
a handful of terms, all related to operators with∆≤d.
– 30 –
