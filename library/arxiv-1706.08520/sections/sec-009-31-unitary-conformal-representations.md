---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-009-31-unitary-conformal-representations
section_title: "Unitary conformal representations"
section_number: 3.1
pages: 17-18
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We work with the conformal group ind-dimensionsSO(d, 2)≃SO(d + 2, C).14 TheSO(d)
subgroupistheusualrotationgroupinEuclideanspace Rd: ithasrank r =⌊d
2⌋whichmeans
that its representations are labeled byr spin quantum numbersl = (l1,··· ,lr). The extra
two directions in the conformal group increase the rank by one, thereby giving us another
label ∆ for representations, called the scaling dimension as it is physically associated with
the dilatation operator. AsSO(d) is compact, the spin labels are quantized,l1,··· ,lr∈ 1
2 Z;
in contrast, the scaling dimension is continuous,∆∈ R, as it is associated with non-compact
directions. In summary, irreducible representations (irreps) of the conformal group are
labeled byr + 1 quantum numbers (−∆,l 1,··· ,lr), where the minus sign is a convention
due to our working withSO(d + 2, C).15
Unitary representations ofSO(d + 2, C) are constructed as follows: a highest weight
state is speciﬁed and the representation is ﬁlled out by applying the lowering operators. In
addition to the raising and lowering operators ofSO(d), inSO(d+2, C) the translation gen-
erators Pµ are lowering operators while the special conformal generatorsKµ are conjugate
raising operators,i.e. P†
µ =Kµ. Due to the non-compact nature, the translation operators
may be applied an inﬁnite number of times without annihilating some lowest weight state,
implying unitary irreps are inﬁnite dimensional.
Heuristically, this picture is easy to understand in terms of ﬁeld theory operators. The
physical intuition comes from conformal ﬁeld theories, where the state-operator correspon-
dence implies that operators are organized into irreps of the conformal group. In essence,
unitary irreps consist of some operatorOl, calledprimary, of spinl and scaling dimension
∆ together with an inﬁnite tower of derivatives acting onOl, calleddescendants:
R[∆;l]∼


Ol
∂µ1Ol
∂µ1∂µ2Ol
...


. (3.1)
Requiring a representation be unitary places conditions on∆ andl. The conditions on
l are the familiar ones for ﬁnite dimensional irreps ofSO(d): a unitary irrep is labeled by
l = (l1,··· ,lr), satisﬁesli∈ 1
2 Z andli−li+1∈ Z, withl1≥···≥ lr−1≥|lr| forSO(2r) and
l1≥···≥ lr≥ 0 for SO(2r + 1).16 Then for eachl satisfying these conditions,∆ needs to
14Our conventions on factors ofi follow [41]. We work in the orthonormal basis, where the generators
of the Lie algebra are split into the Cartan subalgebra together with raising and lowering operators. In
this basis, weights of representations are eigenvalues of the Cartan generators. For a physics oriented
introduction, see e.g. [58]. We allow spinors, so we actually work with the covering groupSpin(d + 2, C),
although we will not be careful to make this distinguishment throughout the text.
15This minus sign (with∆ positive) leads to inﬁnite dimensional representations ford≥ 2. For d = 1,
∆ can be negative (the free scalar ﬁeld has scaling dimension−1/2), which leads to ﬁnite dimensional
representations when ∆∈− N/2 and explains theSL(2, C) structure uncovered in [38].
16These are the conditions such that the Dynkin labels(Λ1,··· , Λr) are non-negative integers. In even
dimensions d = 2r, the Dynkin labels areΛi = li−li+1 for 1≤ i≤ r− 1 and Λr = lr−1 +lr. In odd
dimensions d = 2r + 1, the Dynkin labels are Λi = li−li+1 for 1≤ i≤ r− 1, and Λr = 2lr. Under
– 15 –
satisfy a lower bound∆≥ ∆l for the irrep to be unitary. This lower bound is hence called
the unitarity bound, and is given by [41, 59]
∆≥ ∆l =



(d− 2)/2 for l = (0,··· , 0)
(d− 1)/2 for l = ( 1
2,··· , 1
2)
l1 +d−pl− 1 for all otherl
, (3.2)
where 1≤ pl≤ r denotes the position (the serial number) of the last component inl =
(l1,l 2,··· ,lr) that has the same absolute value as the ﬁrst componentl1, namely that the
components ofl satisfy|l1| =|l2| =··· =|lpl|>|lpl+1|.
Physically, the unitarity bound imposes representations to have scaling dimension
greater than or equal to that of free ﬁelds or conserved currents. When a bound is satu-
rated, i.e. ∆ = ∆l, some descendant obtained by applying∂µ is annihilated: it leads to
null and subsequently negative norm states [60]. In such a case, these states are removed
and the irrep is called ashort representation. Accordingly, unitary irreps that are not short
are sometimes referred to aslong representations.
To gain intuition, let us specialize tol = (n, 0,··· , 0) with n∈ N (traceless symmetric
tensors withn indices), where the bounds read:
∆l =
{
(d− 2)/2 for n = 0
n +d− 2 for n> 0
. (3.3)
Saturation for n = 0 corresponds to the free scalar, while forn > 0 we have conserved
currents (n = 1 and 2 are a conserved currentjµ and stress-tensorTµν, respectively, while
n≥ 3 are generalized higher spin conserved currents). In each instance, some descendant is
annihilated by the derivative action. For example, for a free scalar ﬁeldφ the EOM dictates
∂2φ = 0; forTµν, conservation dictates∂µTµν = 0.
Ourmethodinvolvesworkingwithfreeﬁelds, usingthemasbuildingblockstoconstruct
the operator basis. In odd dimensions, the only free ﬁelds are scalars and spinors; in even
dimensions, we may have scalars, chiral spinors, (anti) self-dual d
2-form ﬁeld strengths,
and higher spin generalizations [52]. These representations are correspondingly labeled by
l = (s,··· ,s ) with s = 0, 1
2 for oddd, andl = (s,··· ,s,±s) with s∈ N/2 for evend. Due
to the free ﬁeld EOM,e.g. ∂2φ = 0 for scalars, /∂ψ = 0 for fermions, etc., the free ﬁeld
representations are short representations.
