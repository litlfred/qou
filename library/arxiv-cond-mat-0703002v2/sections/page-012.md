---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-012
section_title: "Page 12"
section_number: null
pages: 12-12
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
In the resonant limit of zero detuning, the system’s low-
est excitation consists of an equally weighted superpo-
sition of the single photon state and the excited qubit
state. Consequently, we obtain the standard result that
the resonator’s bath will relax this excited state at rate
κ/2.
By contrast, in the dispersive limit the transmon states
acquire only a small photonic component (and photons
only a small qubit component), which can be obtained
perturbatively from Eq. (3.6),
| n, j ⟩= | n, j ⟩+
√ngj,j+1
ωj,j+1 −ωr
| n −1, j + 1 ⟩
(4.6)
−
√n + 1gj,j+1
ωj−1,j −ωr
| n + 1, j −1 ⟩.
As a result, the spontaneous emission rate for the excited
qubit state | 0, 1 ⟩will acquire the additional Purcell con-
tribution
γ(0,1)
κ
= κg2
01
∆2
0
.
(4.7)
Similarly, in the absence of photons in the cavity the
higher transmon levels will see a Purcell-induced relax-
ation rate of
γ(i,i+1)
κ
= κ
g2
i,i+1
(ωi,i+1 −ωr)2 .
(4.8)
For a cavity with lifetime 1/κ = 160 ns (Q = 104) and
g01/∆0 = 0.1, the Purcell eﬀect leads to a T1 contribution
of 16 µs.
C.
Dielectric losses
Dielectric losses from insulating materials, especially
amorphous SiO2, have recently been marked as a po-
tentially crucial channel of relaxation in superconduct-
ing qubits [13]. While substrates such as crystalline Si
and sapphire oﬀer favorably low loss tangents tan δ =
Re ǫr/ Im ǫr of the order of 10−6 and 10−8 at cryogenic
temperatures, amorphous SiO2 has been found to exhibit
loss tangents as large as 5 × 10−3 [13]. Such dielectric
losses aﬀect the electric ﬁelds associated with the qubits
and cause energy relaxation with a rate proportional to
tan δ.
These ﬁndings clearly call for a cautious choice of ma-
terials when designing superconducting qubits. In addi-
tion, we point out that the participation ratio of the dif-
ferent materials present in the immediate vicinity of the
actual qubit will play a similarly crucial role. In particu-
lar, in the transmon design the shunting capacitance CB
oﬀers the possibility to accumulate a large percentage of
the electric ﬁelds in a well-controlled spatial region with
favorable substrates, as opposed to storing them in the
less well-deﬁned Josephson junction region. As a result,
we expect good performance of the transmon in terms
of robustness with respect to dielectric losses. An ad-
ditional signiﬁcant advantage of the transmon geometry
is that it can be fabricated with single layer processing
with no deposited dielectric layers that might cause large
losses.
D.
Relaxation due to quasiparticle tunneling
The presence of quasiparticles in the system, due to an
overall odd number of electrons or thermal breaking of
Cooper pairs, leads to both relaxation and dephasing in
qubits based on Josephson junctions [44, 45]. Following
the arguments by Lutchyn at el. [45] we may estimate
the resulting decoherence rates for the transmon system.
With the total number of conduction electrons given by
Ne = nV , n and V denoting the conduction electron
density and the metal volume respectively, the number
of quasiparticles may be obtained as
Nqp = 1 + 3
√
2π
2
Ne
√∆kBT
EF
e−∆/kBT ,
(4.9)
valid for temperatures small compared to the supercon-
ducting gap ∆. We have assumed there is thermal break-
ing of Cooper pairs, as well as one unpaired electron,
which could naturally arise if the ﬁnite volume of the
qubit contains an odd number of electrons.
The rate
of tunneling for one quasiparticle across the junction is
given by Γqp = δgT /4πℏ[45], where δ = 1/νV is the
mean level spacing of the reservoir, ν, V its density of
states and volume and gT the junction conductance mea-
sured in units of e2/h. Generalizing the expressions from
[45] to the transmon regime, we obtain for the full relax-
ation rate due to quasiparticle tunneling:
Γ1 = 1/T1 ≃ΓqpNqp
r
kBT
ℏω01
|⟨g, ng ± 1/2 | e, ng ⟩|2
(4.10)
The matrix element is the Franck-Condon factor which
accounts for the shake-up of the transmon collective
mode due to tunneling of one quasiparticle in the sud-
den approximation, and in the EJ/EC ≫1 limit be-
comes independent of ng.
For our rough estimate, we
disregard the issue of possible nonequilibrium quasi-
particle distributions and use typical parameter values
(V = 300 × 5 × 0.1 µm3, gT = 1, T = 20 mK, aluminum:
EF = 11.7 eV, n = 18.1 × 1022 cm−3, ν = 3n/2EF) and
obtain a relaxation time due to quasiparticle tunneling of
the order of T1 ∼1 s. It is important to note that the in-
creased volume of the transmon does not lead to smaller
T1 in the quasiparticle channel. In fact, the matrix el-
ement in Eq. (4.10) leads to an increase of T1 for large
EJ/EC because the quantum ﬂuctuations of the coherent
charge grow larger relative to the charge displacement
caused by the quasiparticle tunneling.
The projected
temperature dependence of the T1 contribution due to
