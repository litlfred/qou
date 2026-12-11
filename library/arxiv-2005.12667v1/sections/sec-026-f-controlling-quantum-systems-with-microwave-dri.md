---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-026-f-controlling-quantum-systems-with-microwave-dri
section_title: "F Controlling quantum systems with microwave drives"
section_number: null
pages: 24-25
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
While connecting a quantum system to external trans-
mission lines leads to losses, such connections are nev-
ertheless necessary to control and measure the system.
Consider a continuous microwave tone of frequency ωd
and phase φd applied to the input port of the resonator.
A simple approach to model this drive is based on the
input-output approach of Sec. IV.B. Indeed, the drive
can be taken into account by replacing the input ﬁeld
ˆbin(t) in Eq. (75) with ˆbin(t) →ˆbin(t) + β(t), where
β(t) = A(t) exp(−iωdt−iφd) is the coherent classical part
of the input ﬁeld of amplitude A(t). The resulting term
√κβ(t) in the Langevin equation can be absorbed in the
system Hamiltonian with the replacement ˆHS →ˆHS + ˆHd
where
ˆHd = ℏ

ε(t)ˆa†e−iωdt−iφd + ε∗(t)ˆaeiωdt+iφd
),
(84)
with ε(t) = i√κA(t) the possibly time-dependent ampli-
tude of the drive as seen by the resonator mode. Gener-
alizing to multiple drives on the resonator and/or drives
on the transmon is straightforward.
Moreover, the Hamiltonian ˆHd is the generator of dis-
placement in phase space of the resonator. As a result,
by choosing appropriate parameters for the drive, evolu-
tion under ˆHd will bring the intra-resonator state from
vacuum to an arbitrary coherent state (Carmichael, 2002;
Gardiner and Zoller, 1999)
|α⟩= ˆD(α)|0⟩= e−|α|2/2
∞
X
n=0
αn
√
n!
|n⟩,
(85)
where ˆD(α) is known as the displacement operator and
takes the form
ˆD(α) = eαˆa†−α∗ˆa.
(86)
As discussed in the next section, coherent states play an
important role in qubit readout in circuit QED.
It is important to note that ˆHd derives from Eq. (75)
which is itself the result of a rotating-wave approxi-
mation.
As can be understood from Eq. (20), before
this approximation, the drive rather takes the form
iℏε(t) cos(ωdt + φd)(ˆa† −ˆa). Although ˆHd is suﬃcient
in most cases of practical interest, departures from the
predictions of Eq. (84) can been seen at large drive am-
plitudes (Pietik¨ainen et al., 2017; Verney et al., 2019).
