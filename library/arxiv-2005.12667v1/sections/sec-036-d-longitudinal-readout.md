---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-036-d-longitudinal-readout
section_title: "d Longitudinal readout"
section_number: null
pages: 34-34
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
An alternative approach to qubit
readout is based on the Hamiltonian ˆHz of Eq. (63) with
its longitudinal qubit-oscillator coupling gz(ˆa† + ˆa)ˆσz. In
contrast to the dispersive Hamiltonian which leads to
a rotation in phase space, longitudinal coupling gener-
ates a linear displacement of the resonator ﬁeld that is
conditional on the qubit state. As a result, while under
the dispersive evolution there is little information gain
about the qubit state at short times [see the poor pointer
state separation at short times in Fig. 18(a)], ˆHz rather
generates the ideal dynamics for a measurement with a
180◦out-of-phase displacements of the pointer states αg
and αe. It is therefore expected that this approach can
lead to much shorter measurement times than is possible
with the dispersive readout (Didier et al., 2015a).
Another advantage is that ˆHz commutes with the mea-
sured observable, [ ˆHz, ˆσz] = 0, corresponding to a QND
measurement. While the dispersive Hamiltonian ˆHdisp
also commutes with ˆσz, it is not the case for the full
Hamiltonian Eq. (32) from which ˆHdisp is perturbatively
derived. As already discussed, this non-QNDness leads
to Purcell decay and to a breakdown of the dispersive
approximation when the photon populations is not signif-
icantly smaller than the critical photon number ncrit. On
the other hand, because ˆHz is genuinely QND it does not
suﬀer from these problems and the measurement photon
number can, in principle, be made larger under longitudi-
nal than under dispersive coupling. Moreover, given that
ˆHz leads to displacement of the pointer states rather than
to rotation in phase space, single-mode squeezing can also
be used to increase the measurement SNR (Didier et al.,
2015a).
Because the longitudinal coupling can be thought of
as a cavity drive of amplitude ±gz with the sign being
conditional on the qubit state, ˆHz leads in steady-state
to a pointer state displacement ±gz/(ωr + iκ/2), see
Eq. (110). With ωr ≫gz, κ in practice, this displacement
is negligible and cannot realistically be used for qubit
readout.
One approach to increase the pointer state
separation is to activate the longitudinal coupling by
modulating gz at the resonator frequency (Didier et al.,
2015a). Taking gz(t) = ˜gz cos(ωrt) leads, in a rotating
frame and after dropping rapidly oscillating terms, to the
Hamiltonian
˜Hz = ˜gz
2 (ˆa† + a)ˆσz.
(119)
Under this modulation, the steady-state displacement now
becomes ±˜gz/κ and can be signiﬁcant even for moderate
modulation amplitudes ˜gz.
Circuits realizing the longitudinal coupling with trans-
mon or ﬂux qubits have been studied (Billangeon et al.,
2015a,b; Didier et al., 2015a; Kerman, 2013; Richer and
DiVincenzo, 2016; Richer et al., 2017). Another approach
to realize these ideas is to strongly drive a resonator
dispersively coupled to a qubit (Blais et al., 2007; Das-
sonneville et al., 2020). Indeed, the strong drive leads to
a large displacement of the cavity ﬁeld ˆa →ˆa + α which
on the dispersive Hamiltonian leads to
χˆa†ˆaˆσz →χˆa†ˆaˆσz + αχ(ˆa† + ˆa)ˆσz + χα2ˆσz,
(120)
where we have assumed α to be real for simplicity. For χ
small and α large, the second term dominates therefore
realizing a synthetic longitudinal interaction af amplitude
gz = αχ. In other words, longitudinal readout can be
realized as a limit of the dispersive readout where χ
approaches zero while α grows such that χα is constant.
A simple interpretation of this observation is that, for
strong drives, the circle on which the pointer states rotate
due to the dispersive interaction has a very large radius α
such that, for all practical purposes, the motion appears
linear.
A variation of this approach which allows for larger
longitudinal coupling strengh was experimentally realized
by Touzard et al. (2019) and Ikonen et al. (2019) and
relies on driving the qubit at the frequency of the res-
onator. This is akin to the cross-resonance gate discussed
further in Sec. VII.B.3 and which leads to the desired
longitudinal interaction, see the last term of Eq. (144). A
more subtle approach to realize a synthetic longitudinal
interaction is to drive a qubit with a Rabi frequency ΩR
while driving the resonator at the sideband frequencies
ωr ± ΩR. This idea was implemented by Eddins et al.
(2018) who also showed improvement of qubit readout
with single-mode squeezing. Importantly, because these
realizations are based on the dispersive Hamiltonian, they
suﬀer from Purcell decay and non-QNDness. Circuits
realizing dispersive-like interactions that are not derived
from a Jaynes-Cummings interaction have been studied
(Dassonneville et al., 2020; Didier et al., 2015a).
