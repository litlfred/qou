---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-038-72-computing-the-hilbert-series
section_title: "Computing the Hilbert series"
section_number: 7.2
pages: 71-75
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We identiﬁed above the building blocks of operators to be the linearly transforming objects
uµ andDµ. Byvirtueofeq.(7.11a), antisymmetriccombinationsofthecovariantderivatives
can always be eliminated for polynomials in theuµ. Moreover, (7.11b) implies a similar
result for the curl ofuµ. So, up to equation of motion, all operators are built fromuµ and
symmetrized derivatives acting onuµ, i.e. out ofuµ, D(µ1uµ2), D(µ1Dµ2uµ3), etc.
The equation of motion foruµ is
Dµuµ = 0, (7.12)
which can obtained from variation of the action with respect toξ (see appendix G). Given
that the divergence and curl (eq. (7.11)) of the ﬁelduµ are constrained, we can expect its
harmonic behavior to be determined. Concretely, the EOM and eq. (7.11) imply thatD2uµ
can always be eliminated in favor of polynomials ofuµ and D{µuν}.42 Below we will use
cohomology to address IBP redundancy; we point out here that we can discuss cohomology
with the covariant derivativeD instead of the usual derivatives∂ because D∧D can be
rewritten usinguµ and therefore eﬀectively be treated as zero in our analysis.
41If G/H is a symmetric space,[X,X ]∼T∈ h, then [uµ,uν]g/h = 0, and this further simpliﬁes to
Fµν =−[uµ,uν],
Dµuν−Dνuµ = 0.
Note that the usual chiral symmetry breaking patterns are symmetric spaces.
42The general expression is straightforward to obtain, although the ﬁnal result is not very enlightening.
However, for a symmetric space it takes a simple form:
symmetric coset:D2uµ =
[
uν[
uν,uµ
]]
. (7.13)
– 69 –
The character generating functionZ(u,q,x,y ) forJ
The above considerations lead us to the following single particle module
Ru =


uµ
D{µ1uµ2}
D{µ1Dµ2uµ3}
...


. (7.14)
The corresponding weighted character can be constructed as follows. First consider the
block Dkuµ≡D{µ1··· Dµk}uµ. As [uµ] = 1, this block possesses mass dimensionk + 1. If
we introduce the weight variableq to keep track of the mass dimension, the appropriately
q-weightedSO(d) character of this block should be
χu,k(q,x,y ) =qk+1χ(k+1,0,···,0)(x)χH,u(y), (7.15)
where following the notation in sec. 4, we have usedχH,u(y) to denote the character ofuµ
under the internal symmetry groupH. Then, theq-weightedSO(d) character for the full
generating towerRu can be obtained by summing overk:
χu(q,x,y ) =
∞∑
k=0
χu,k(q,x,y ) =
[
(1−q2)P (q;x)− 1
]
χH,u(y), (7.16)
where we have used eq. (3.17). Therefore, the generating function for the operator space
J =⨁∞
n=0symn(Ru) is
Z(u,q,x,y ) =
∞∑
n=0
unχsymn(Ru)(q,x,y ) = PE [uχu(q,x,y )], (7.17)
where we have assigned a weightu to the ﬁelduµ.
IBP addressed by Hodge theory
The operator basisK consists of operators inJ that are (1) Lorentz scalars, (2) invari-
ant under the unbroken groupH, and (3) independent under integration by parts. With
the SO(d) character generating functionZ(u,q,x,y ) at hand, the ﬁrst two conditions are
straightforward to impose (by integrating overSO(d) and H). Now we explain how to
address IBP redundancy by counting diﬀerential form operators inJ. This method has its
footing in Hodge theory.
IBP redundancy imposes an equivalence relation among the scalar operators inJ,
Oa
0∼O b
0 if Oa
0 =Ob
0 +∂·Oc
1, (7.18)
where, anticipating our language, the subscript denotes that scalars are 0-forms, taken
equivalent up to the divergence of a 1-form. The wording of this equivalence relation
– 70 –
becomes more familiar by taking the Hodge dual.43 The dual of any 0-form is ad-form.
The dual of a scalar which is the divergence of a 1-form is anexact d-form, i.e. it is given
by the exterior derivative d acting on a(d− 1)-form. In the dual picture, the equivalence
relation (7.18) reads
~Oa
d∼ ~Ob
d if ~Oa
d = ~Ob
d +d~Oc
d−1, (7.19)
where ~ωd−k =∗ωk denotes the Hodge dual. In words: twod-forms are taken equivalent if
they diﬀer by an exactd-form. So the precise statement about IBP redundancy (formulated
in the dual picture) is thatoperators in the basis are closed but not exactd-forms.
To proceed, we need a little more terminology. The exterior derivative takes ak-form to
a (k+1)-form. Hodge duality gives a natural adjoint to d: the codiﬀerentialδ =∗d∗ (we are
ignoring minus signs in deﬁnitions), which takes ak-form to a(k−1)-form. Intuitively, one
thinksof δ astakingadivergence, similartotheintuitionthatdtakesacurl. Unsurprisingly,
δ2 = 0 (the double divergence of some form vanishes by antisymmetry). Ifδωk = 0, then
ωk is said to beco-closed. Ifωk =δβk+1, in which caseδωk = 0 follows trivially,ωk is said
to beco-exact.
With this language, eq. (7.18) readsOa
0∼O b
0 ifOa
0 =Ob
0 +δOc
1. Now we can formulate
the IBP redundancy in the original picture (as opposed to the dual picture):the operator
basisK consists of all 0-forms that are not co-exact. Namely, for counting we have
#
(
operators
)
= #
(
0-forms
)
− #
(
co-exact 0-forms
)
. (7.20)
Co-exact 0-forms come from1-forms that do not vanish when acting withδ, i.e. 1-forms
that are not co-closed:
# (co-exact 0-forms) = # (1-forms)− # (co-closed 1-forms) (7.21)
= # (1-forms)− # (co-closed but not co-exact1-forms)
− # (co-exact 1-forms). (7.22)
We can iterate the logic for# (co-exact 1-forms), ultimately arriving at the sequence:
#
(
operators
)
=
{ d∑
k=0
(−1)k#
(
k-forms
)
}
+
{ d∑
k=1
(−1)k+1#
(
co-closed but not co-exactk-forms
)
}
.
As indicated in the equation, the counting is naturally divided into two sets: one which
counts all possible forms (with appropriate signs) and another which corrects exceptional
cases misidentiﬁed in the ﬁrst set. This leads to splitting the Hilbert series into two pieces:
H(u,p ) =H0(u,p ) + ∆H(u,p ),
43Ak-formωk on ad-dimensional manifold in coordinates isωk = 1
k!ωµ1...µkdxµ1∧···∧ dxµk. The Hodge
dual∗ωk is a (d−k)-form,
∗ωk = 1
k!ωµ1...µk∗
(
dxµ1∧···∧ dxµk
)
= 1
k!(d−k)!ωµ1...µkϵµ1...µk
µ1...µkµk+1...µddxµk+1∧···∧ dxµd,
i.e. the (d−k)-form∗ωk is essentially obtained by contraction with the epsilon tensor. Minus signs, tensor
densities, raised/lowered indices,etc. are not important for our discussion, so we will ignore these.
– 71 –
exactly as in eq. (4.36). We additionally gain the interpretation of∆H as counting co-closed
but not co-exactk-form operators.
For theH0 piece, it is straightforward to count allk-forms which appear inZ(u,q,x,y )
using SO(d) character orthogonality. Note that we also need to include a factorpk in
front of the number ofk-forms to properly weight the mass dimension. Therefore, while
integrating over theSO(d) Haar measure, we should multiplyZ(u,q,x,y ) by the factor
d∑
k=0
pk(−1)kχ∧k(□)(x) = 1
P (p;x), (7.23)
where we have used eq. (4.11). To further project out invariants of the unbroken groupH,
we integrate over the Haar measuredµH(y). So in the end,H0 is given by
H0(u,p ) =
∫
dµH(y)
∫
dµSO(d)(x) 1
P (p;x)Z(u,p,x,y ), (7.24)
which is structurally identical to eq. (4.37).
To compute the∆H piece, we enumerate all the co-closed but not co-exact forms. For
each rankk, the type of these forms and their contributions to∆H are listed in the table
below:
rank operators contributions to ∆H
1-forms u and ∗
(
∧d−1u
)
p2uχH,u and pdud−1∧d−1 (χH,u)
2-forms ∗
(
∧d−2u
)
(−1)3pdud−2∧d−2 (χH,u)
3-forms ∗
(
∧d−3u
)
(−1)4pdud−3∧d−3 (χH,u)
... ... ...
k-forms ∗
(
∧d−ku
)
(−1)k+1pdud−k∧d−k (χH,u)
... ... ...
d-forms ∗1 ( −1)d+1pd
The 1-formu is co-closed (i.e. its divergence is zero) due to the equation of motionDµuµ =
0. The Hodge dual of the wedge products,∗
(
∧d−ku
)
, are co-closed essentially because the
curl ofuµ vanishes:
Dµ1 (ϵµ1···µd−kν1···νkuν1··· uνk) =
k∑
i=1
ϵµ1···µd−kν1···νkuν1··· uνi−1 (Dµ1uνi)uνi+1··· uνk = 0.
Finally,∗1 is co-closed as it is a constant whose divergence must be zero. Clearly, none of
the operators in the list can be written as a divergence of another operator, simply because
there is no derivative involved in any of these operators. So they are all co-closed but not
co-exact forms. We do not have a proof that this list exhausts all the possibilities, but we
conjecture this is the case.
In the contributions to∆H column, the antisymmetric product of the character func-
tion∧k[
χH,u(y)
]
gives the character of the representation∧k(RH,u). The power of u is
– 72 –
given by the power ofuµ in the corresponding operator, while the power ofp is given by
the mass dimension of the operator plus the rank of the form (the number of divergences
needed to bring it into a0-form). Putting all the listed contributions together, we get
∆H(u,p ) =
∫
dµH(y)
[
p2uχH,u(y) +pd
d∑
k=1
(−1)k+1ud−k∧d−k[
χH,u(y)
]
]
. (7.25)
Clearly, ∆H only contains operators with mass dimension≤d.
