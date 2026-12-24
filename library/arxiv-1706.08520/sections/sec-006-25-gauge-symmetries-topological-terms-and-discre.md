---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-006-25-gauge-symmetries-topological-terms-and-discre
section_title: "Gauge symmetries, topological terms and discrete spacetime symmetries"
section_number: 2.5
pages: 15-16
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
If the EFT has an internal symmetry groupG, then the operators inK should be G-
invariant. At an abstract level, we simply append an additional superscript to eq. (2.8),
K =
[J/
dJ
]SO(d)×G
. (2.19)
Some care should be taken to identify the appropriate degrees of freedom, such as when a
symmetry is non-linearly realized, as mentioned above.
Some comments should be made about massless particles with spin, which lead to gauge
symmetries. Theconstructionoutlinedpresentlyultimatelyworkswithsimplytransforming
objects, since it is the ﬁeld strengths which interpolate single particle states. Of course,
thereisa gaugepotential ﬁeldwhichthe ﬁeldstrengthissomenumberofexteriorderivatives
of, schematically f ∼ dna, designed to guarantee the correct little group transformation
(ensuring that the non-compact directions ofISO (d− 2)⊃SO(d− 2) act trivially).
For concreteness, let’s discuss the familiar vector caseF = dA. The point is we work
withFµν, notAµ, asisapparentineq.(2.5). Ofcourse, wealsopromote ∂µ→Dµ =∂µ+Aµ.
In the case that there are multiple vector single particle states with a symmetry imposed
on them, we know this must correspond to a non-abelian gauge theory and we work with
Fµν = Fa
µνTa. We ﬁrst note that gauge invariance is straightforward to impose because
we work with gauge covariant quantities likeFµν and Dµφl. Second, note that for the
purposes of constructing the operator basis, the covariant derivative will behave like a
partial derivative
⟨0|Dµφl|pσ⟩ =⟨0|∂µφl|pσ⟩, (2.20)
because Aµ plays no role in interpolating the single particle state (for one thing,Aµφl has
two annihilation operators). This can also be justiﬁed by noting that[Dµ,Dν]∼ Fµν, so
we can always replaceDµDν→D(µDν) +Fµν when constructing operators.
An important question is whether we mis-identify or omit operators by working with
the ﬁeld strengths instead of the gauge ﬁelds. The answer is yes, and it is unsurprisingly
due to topological terms. For example, in even dimensions we will pick up the theta term
ϵµ1···µdFµ1µ2··· Fµd−1µd even though it is a total derivative,F∧···∧ F = d
(
A∧dA∧···∧ dA
)
.
Likewise, in odd dimensions we will not pick up the Chern-Simons termA∧dA∧···∧ dA
(or its non-abelian generalization), which is gauge invariant up to a total derivative. Similar
comments apply to other massless spinning ﬁelds, as well as to topological terms such as
theta, Hopf, or Wess-Zumino terms in non-linear realizations (where instead of working
with pions, we work with the Maurer-Cartan forms).
Let us also comment on discrete spacetime symmetriesP, T, andC. For calculations
in this work, we work in Euclidean spaceSO(d), where we can only haveP and C. We
have made some eﬀort to incorporate parity, primarily to allow us to probe the ringsMn
in eq. (2.12) by exploring the diﬀerence betweenSO(d) and O(d). We have not, however,
attempted to include charge conjugation, nor to systematically address the Wick rotation
back to Minkowski space where time-reversal becomes an optional symmetry.
– 13 –
