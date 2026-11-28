---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-075-b-the-jaynes-cummings-model
section_title: "b The Jaynes-Cummings model"
section_number: null
pages: 65-66
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
It is interesting to contrast the above result in which the
transmon is treated as a multilevel system with the result
obtained if the artiﬁcial atom is truncated to a two-level
system before performing the Schireﬀer-Wolﬀtransfor-
mation. That is, we start with the Jaynes-Cummings
Hamiltonian
ˆHJC = ℏωrˆa†ˆa + ℏωq
2 ˆσz + ℏg(ˆa†ˆσ−+ ˆaˆσ+).
(B20)
Identifying the ﬁrst two terms as the unperturbed Hamil-
tonian ˆH0 and the last term as the interaction ˆV , we
can again apply Eq. (B7).
Alternatively, the result
can be found more directly from Eq. (B13) by taking
g01 = g∗
01 = g and all other gij = 0. The result is
ω′
r = ωr,
ω′
q = ωq + g2
∆,
χ = g2
∆,
(B21)
with ∆= ωq −ωr as before. We see that the results
agree with Eq. (B18) only in the limit EC/ℏ≫∆, g.
Importantly, since EC is relatively small compared to
the detuning ∆in most transmon experiments, the value
for χ predicted from the Jaynes-Cummings model is far
from the multi-level case. Moreover, following the same
argument as above, we ﬁnd that the Schrieﬀer-Wolﬀtrans-
formation is valid for photon numbers ¯n < ncrit with
ncrit = (∆/2g)2 −j with j = 0, 1 for the ground and
excited qubit states, respectively.
It is interesting to note that the transformation used
here to approximately diagonalize the Jaynes-Cummings
Hamiltonian can be obtained by Taylor expanding the
generator Λ( ˆNT ) of the unitary transformation Eq. (35)
which exactly diagonalizes ˆHJC. This exercise also leads
to the conclusion that ¯n/ncrit, with ncrit = (∆/2g)2, is
the appropriate small parameter. Alternatively, ˆHdisp can
also be obtained simply by Taylor expanding the diagonal
form Eq. (37) of ˆHJC (Boissonneault et al., 2010).
