---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-063-2-squeezed-microwave-fields
section_title: "Squeezed microwave fields"
section_number: 2
pages: 56-58
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Operated in the phase-sensitive mode, quantum-limited
ampliﬁers are sources of squeezed radiation. Indeed, for
δ = 0 and ignoring the correction terms, the JPA Hamil-
tonian of Eq. (159) is the generator of the squeezing
transformation
S(ζ) = e
1
2 ζ∗ˆa2−1
2 ζˆa†2,
(160)
which takes vacuum to squeezed vacuum, |ζ⟩= S(ζ)|0⟩.
In this expression, ζ = reiθ with r the squeezing parame-
ter and θ the squeezing angle. As illustrated in Fig. 33(a),
the action of S(ζ) on vacuum is to ‘squeeze’ one quadra-
ture of the ﬁeld at the expense of ‘anti-squeezing’ the
Circulator
Squeezed
vacuum
Transmon in
3D cavity
Pump
Josephson parametric
amplifier
(c)
(a)
(b)
0.0
0.5
1.0
φ/2π
−10
0
10
S (dB)
−2
0
2
Re α
−2
−1
0
1
2
Im α
er
e−r
θ/2
FIG. 33
(a) Wigner function of a squeezed vacuum state
S(ζ)|0⟩with r = 0.75 and θ = π/2.
The white countour
line is an ellipse of semi-minor axis e−r/2 and semi-major
axis er/2. (b) Squeezing level versus φ for r = 0.5, 1.0, 1.5
and θ = π. The horizontal line corresponds to vacuum noise
∆X2
vac = 1/2. (c) Experimental setup used by Murch et al.
(2013b) to prepare a squeezed vacuum state using a Josephson
parametric ampliﬁer and to send, via a circulator (gray box),
this state to a transmon qubit in a 3D cavity (blue box). Panel
c) is adapted from Murch et al. (2013b).
orthogonal quadrature while leaving the total area in
phase space unchanged. As a result, squeezed states, like
coherent states, saturate the Heisenberg inequality.
This can be seen more clearly from the variance of the
quadrature operator ˆXφ which takes the form
∆X2
φ = 1
2

e2r sin2 ˜φ + e−2r cos2 ˜φ

,
(161)
where we have deﬁned ˜φ = φ −θ/2. In experiments, the
squeezing level is often reported in dB computed using
the expression
S = 10 log10
∆X2
φ
∆X2vac
.
(162)
Figure 33(b) shows this quantity as a function of φ. It
reaches its minimal value e−2r/2 at φ = [θ + (2n + 1)π]/2
where the variance ∆X2
φ dips below the vacuum noise
level ∆X2
vac = 1/2 (horizontal line).
Squeezing in Josephson devices was observed already in
the late 80’s (Movshovich et al., 1990; Yurke et al., 1989,
1988), experiments that have been revisited with the devel-
opment of near quantum-limited ampliﬁers (Castellanos-
Beltran et al., 2008; Zhong et al., 2013). Quantum state
tomography of an itinerant squeezed state at the output
of a JPA was reported by Mallet et al. (2011). There,
homodyne detection with diﬀerent LO phases on multiple
preparations of the same squeezed state, together with
maximum likelihood techniques, was used to reconstruct
the Wigner function of the propagating microwave ﬁeld.
Moreover, the photon number distribution of a squeezed
ﬁeld was measured using a qubit in the strong dispersive
regime (Kono et al., 2017). As is clear from the form of
the squeezing transformation S(ζ), squeezed vacuum is
composed of a superposition of only even photon numbers
(Schleich and Wheeler, 1987), something which Kono et al.
(2017) conﬁrmed in experiments.
Thanks to the new parameter regimes that can be
achieved in circuit QED, it is possible to experimentally
test some long-standing theoretical predictions of quan-
tum optics involving squeezed radiation. For example, in
the mid-80’s theorists predicted how dephasing and reso-
nance ﬂuorescence of an atom would be modiﬁed in the
presence of squeezed radiation (Carmichael et al., 1987;
Gardiner, 1986). Experimentally testing these ideas in the
context of traditional quantum optics with atomic systems,
however, represents a formidable challenge (Carmichael,
2019; Turchette et al., 1998). The situation is diﬀerent
in circuits where squeezed radiation can easily be guided
from the source of squeezing to the qubit playing the role
of artiﬁcial atom. Moreover, the reduced dimensionality
in circuits compared to free-space atomic experiments
limits the number of modes that are involved, such that
the artiﬁcial atom can be engineered so as to preferentially
interact with a squeezed radiation ﬁeld.
Taking advantage of the possibilities oﬀered by circuit
QED, Murch et al. (2013a) conﬁrmed the prediction that
squeezed radiation can inhibit phase decay of an (artiﬁcal)
atom (Gardiner, 1986). In this experiment, the role of the
two-level atom was played by the hybridized cavity-qubit
state {|g, 0⟩, |e, 0⟩}. Moreover, squeezing was produced
by a JPA over a bandwidth much larger than the natural
linewitdh of the two-level system, see Fig. 33(c). Accord-
ing to theory, quantum noise below the vacuum level along
the squeezed quadrature leads to a reduction of dephas-
ing. Conversely, along the anti-squeezed quadrature, the
enhanced ﬂuctuations lead to increased dephasing. For
the artiﬁcial atom, this results in diﬀerent time scales for
dephasing along orthogonal axis of the Bloch sphere. In
the experiment, phase decay inhibition along the squeezed
quadrature was such that the associated dephasing time
increased beyond the usual vacuum limit of 2T1. By mea-
suring the dynamics of the two-level atom, it was moreover
possible to reconstruct the Wigner distribution of the itin-
erant squeezed state produced by the JPA. Using a similar
setup, Toyli et al. (2016) studied resonance ﬂuorescence
in the presence of squeezed vacuum and found excellent
agreement with theoretical predictions (Carmichael et al.,
1987). In this way, it was possible to infer the level of
squeezing (3.1 dB below vacuum) at the input of the
cavity.
The discussion has so far been limited to squeezing of a
single mode. It is also possible to squeeze a pair of modes,
which is often referred to as two-mode squeezing. Labeling
the modes as ˆa1 and ˆa2, the corresponding squeezing
transformation reads
S12(ζ) = e
1
2 ζ∗ˆa1ˆa2−1
2 ζˆa†
1ˆa†
2.
(163)
Acting on vacuum, S12 generates a two-mode squeezed
state which is an entangled state of modes ˆa1 and ˆa2. As
a result, in isolation, the state of one of the two entangled
modes appears to be in a thermal state where the role of
the Boltzmann factor exp(−βℏωi), with ωi=1,2 the mode
frequency, is played by tanh2 r (Barnett and Radmore,
2002). In this case, correlations and therefore squeezing is
revealed when considering joint quadratures of the form
ˆX1 ± ˆX2 and ˆP1 ± ˆP2, rather than the quadratures of a
single mode as in Fig. 33(a). In Josephson-based devices,
two-mode squeezing can be produced using nondegenerate
parametric ampliﬁers of diﬀerent types (Roy and Devoret,
2016). Over 12 dB of squeezing below vacuum level be-
tween modes of diﬀerent frequencies, often referred to as
signal and idler in this context, has been reported (Eich-
ler et al., 2014). Other experiments have demonstrated
two-mode squeezing in two diﬀerent spatial modes, i.e. en-
tangled signals propagating along diﬀerent transmission
lines (Bergeal et al., 2012; Flurin et al., 2012).
