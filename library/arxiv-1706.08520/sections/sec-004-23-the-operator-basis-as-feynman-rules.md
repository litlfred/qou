---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-004-23-the-operator-basis-as-feynman-rules
section_title: "The operator basis as Feynman rules"
section_number: 2.3
pages: 12-14
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
The operator basis can also be described in the language of Feynman rules. The route to
this description also proceeds via the single particle modules, but this time formulated in
momentum space with the wavefunctionsUσ
l (p). Focusing on the scalar particle, the wave-
functions in eq. (2.3) are simply polynomials inpµ with p2 component removed, implying
Rφ = C[pµ]
/
⟨p2⟩, (2.10)
8In the general case, although the single particle modules mimic the structure of conformal representa-
tions, they are decisively not unitary representations. This is due to EOM shortening conditions not present
in unitary conformal representations. It is possible that these could be considered non-unitary represen-
tations, with ghosts accounting for the shortening conditions. See [53] for a related discussion concerning
Maxwell theory outside four dimensions.
– 10 –
from which
symn(
Rφ
)
=
[
C[pµ
1,··· ,pµ
n]
/
⟨p2
1,··· ,p 2
n⟩
]Sn
, (2.11)
where the superscript Sn means to take polynomials symmetric under permutations of
the momenta. To get the independent, Lorentz invariant Feynman rules we take theSO(d)
invariant polynomials and enforce equivalence under momentum conservationpµ
1 +··· +pµ
n =
0. This last condition is accounted for by placingpµ
1 +··· +pµ
n in the ideal. Hence the
independent Feynman rules in eq. (2.11) are given by the ring9
Mn≡
[
C[pµ
1,··· ,pµ
n]
/
⟨pµ
1 +··· +pµ
n,p 2
1,··· ,p 2
n⟩
]SO(d)×Sn
, (2.12)
and the operator basis (for a single scalar ﬁeld) is
K =
∞⨁
n=0
Mn. (2.13)
The basic physical content ofMn is that it captures the objects ann-point amplitude
can depend on. Typically we think of an amplitude as polarization tensors dotted into a
Feynman amplitude of spinl,
Aσ1,...,σn({ϵσi},{pµ
i}) =
(
ϵσ1··· ϵσn
)
lMl({pµ
i}). (2.14)
The amplitude can be decomposed into a ﬁnite number of Lorentz singlet tensor structures
(tensor structure refers to little group indices) multiplying amplitudes which are functions
purely of the Mandelstam invariantssij =pi·pj,
Aσ1,...,σn(ϵi,pi) =
∑
I
gI
σ1...σn(ϵi,pi)AI(sij). (2.15)
Here, the little group tensorsgI
σ1...σn are Lorentz scalar polynomials linear in eachϵσi. An
analogous decomposition is done for CFT correlators [29]; holographic arguments suggest
that the conformal decomposition in(d− 1) dimensions corresponds to the amplitude de-
composition ind dimensions. To this point, the number of tensor structures—the number of
gI above—coincides [29–32]. A general prescription for counting the number of such struc-
tures was recently given in [32]. It essentially is the naive expectation: it is the number of
diﬀerent helicity conﬁgurations one can take for the external particles. That is, eq. (2.15)
is the decomposition into helicity amplitudes [54].
In terms of the operator basis, the decomposition in eq. (2.15) implies that the gener-
alization of eq. (2.12) to include spinning particles will be some decomposition into poly-
nomials fI (serving as appropriate avatars for thegI) multiplying theMn,
Mn
(
{Φli}
)
∼
⨁
I
fI(
uσi
li,pi
)
Mn. (2.16)
We use a tilde here because theMn appearing above need not be exactly identical to that
in eq. (2.12), nor even the same for each term in the sum (it is also not clear we can get
9In Sec. 5 we will label these rings asMSO(d)×Sn
n,K ; as this cumbersome notation is presently unnecessary
we use the simplerMn.
– 11 –
a clean direct sum decomposition). For example,SO(d) group relations could cause some
changes. The essential point is that the modulesMn in eq. (2.12) (with possibly diﬀerent
permutation groups to account for identical versus distinguishable particles) areuniversal
to all aspects of the operator basis. This is precisely because they are analyzing possible
momentum dependence, which is an ingredient in all scattering processes. We therefore
aim in this work to develop a healthy understanding of the universal ingredientMn, leaving
the precise description of the general case in eq. (2.16) to a future work.
