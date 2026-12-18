---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-007-26-a-partition-function-for-the-operator-basis
section_title: "A partition function for the operator basis"
section_number: 2.6
pages: 16-16
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Now that we have outlined the deﬁnition of the operator basis in sections 2.1–2.3 above,
we can sketch the form that the partition function—Hilbert series—takes on the basis. As
we might expect from a partition function, we will ﬁnd the Hilbert series a very interesting
and useful object for studying operator bases. Deferring a more precise description to the
following sections, here we outline a simple physical derivation of the Hilbert series.
Take a single particle moduleRΦ and label the states via a characterχΦ. The character
is essentially a single particle partition function with weights for the energy (q) and angular
momentum (xi) of each state in the module. The tower of states in a single particle
module arise from translations, which is reﬂected in the character by a factor of ‘momentum’
P (q;xi), that isχΦ∝P.
Since asymptotic scattering states are built as a Fock space, the multi-particle parti-
tion function is constructed from the single-particle partition function using the plethystic
exponential (PE), which is the familiar generating function for free systems in statistical
mechanics (although the name may not be familiar).12 That is, PE[χΦ] is the partition
function onJ.
To now get at states in the operator basis, we need to enforce momentum conservation
and Lorentz invariance. Consider the multiparticle states inJ organized as per the RHS of
eq. (2.9). Since their characters are proportional toP, it is clear that multiplying by1/P
will remove total derivative states fromJ; in essence we are removing a factor of momentum
from every multiparticle module. Finally, Lorentz invariance is simply applied by averaging
over boosts and rotations, which is implemented using anSO(d) group integral over the
angular variablesxi. That is, we ﬁnd the Hilbert series,H, to take the schematic form,
H∼
∫
dµSO(d)
1
PPE[χΦ]. (2.21)
