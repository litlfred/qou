---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-013-b-the-jaynes-cummings-spectrum
section_title: "B The Jaynes-Cummings spectrum"
section_number: null
pages: 14-15
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The Jaynes-Cummings Hamiltonian is an exactly solv-
able model which very accurately describes many situ-
ations in which an atom, artiﬁcial or natural, can be
considered as a two-level system in interaction with a
single mode of the electromagnetic ﬁeld.
This model
can yield qualitative agreement with experiments in sit-
uations where only the ﬁrst two levels of the transmon,
|σ = {g, e}⟩, play an important role. It is often the case,
however, that quantitative agreement between theoreti-
cal predictions and experiments is obtained only when
accounting for higher transmon energy levels and the mul-
timode nature of the ﬁeld. Nevertheless, since a great
deal of insight can be gained from this, in this section we
consider the Jaynes-Cummings model more closely.
In the absence of coupling g, the bare states of the
qubit-ﬁeld system are labelled |σ, n⟩with σ deﬁned above
and n the photon number. The dressed eigenstates of the
Jaynes-Cummings Hamiltonian, |σ, n⟩= ˆU †|σ, n⟩, can be
obtained from these bare states using the Bogoliubov-
like unitary transformation (Boissonneault et al., 2009;
Carbonaro et al., 1979)
ˆU = exp
h
Λ( ˆNT )(ˆa†ˆσ−−ˆaˆσ+)
i
,
(35)
where we have deﬁned
Λ( ˆNT ) =
arctan

2λ
p ˆNT

2
p ˆNT
.
(36)
Here, ˆNT = ˆa†ˆa + ˆσ+ˆσ−is the operator associated with
the total number of excitations, which commutes with
ˆHJC, and λ = g/∆with ∆= ωq −ωr the qubit-resonator
detuning. Under this transformation, ˆHJC takes the diag-
onal form
ˆHD = ˆU † ˆHJC ˆU
= ℏωrˆa†ˆa + ℏωq
2 ˆσz −ℏ∆
2

1 −
q
1 + 4λ2 ˆNT

ˆσz.
(37)
The
dressed-state
energies
can
be
read
directly
from this expression and, as illustrated in Fig. 8,
the Jaynes-Cummings spectrum consists of doublets
{|g, n⟩, |e, n −1⟩} of ﬁxed excitation number4
Eg,n = ℏnωr −ℏ
2
p
∆2 + 4g2n,
Ee,n−1 = ℏnωr + ℏ
2
p
∆2 + 4g2n,
(38)
and of the ground state |g, 0⟩= |g, 0⟩of energy Eg,0 =
−ℏωq/2. The excited dressed states are
|g, n⟩= cos(θn/2)|g, n⟩−sin(θn/2)|e, n −1⟩,
|e, n −1⟩= sin(θn/2)|g, n⟩+ cos(θn/2)|e, n −1⟩,
(39)
with θn = arctan(2g√n/∆).
A crucial feature of the energy spectrum of Eq. (38) is
the scaling with the photon number n. In particular, for
zero detuning, ∆= 0, the energy levels Eg,n and Ee,n−1
are split by 2g√n, in contrast to two coupled harmonic
oscillators where the energy splitting is independent of n.
Experimentally probing this spectrum thus constitutes
a way to assess the quantum nature of the coupled sys-
tem (Carmichael et al., 1996; Fink et al., 2008). We return
to this and related features of the spectrum in Sec. VI.A.
