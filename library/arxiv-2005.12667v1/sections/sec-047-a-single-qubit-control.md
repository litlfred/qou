---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-047-a-single-qubit-control
section_title: "A Single-qubit control"
section_number: null
pages: 42-44
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Arbitrary single-qubit rotations can be realized in an
NMR-like fashion with voltage drives at the qubit fre-
quency (Blais et al., 2007, 2004). One approach is to
drive the qubit via one of the resonator ports (Wallraﬀ
et al., 2005). Because of the large qubit-resonator de-
tuning, a large fraction of the input power is reﬂected
at the resonator, something that can be compensated by
increasing the power emitted by the source. The reader
will recognize that this approach is very similar to a qubit
measurement but, because of the very large detuning, with
δr ≫χ such that αe −αg ∼0 according to Eq. (110). As
illustrated in Fig. 19, this far oﬀ-resonance drive therefore
causes negligible measurement-induced dephasing (Blais
et al., 2007). We also note that in the presence of multiple
qubits coupled to the same resonator, it is important that
the qubits be suﬃciently detuned in frequency from each
other to avoid the control drive intended for one qubit to
inadvertently aﬀect the other qubits.
Given this last constraint, an often more convenient
approach, already illustrated in Fig. 13, is to capacitively
couple the qubit to an additional transmission line from
which the control drives are applied.
Of course, the
coupling to this additional control port must be small
enough to avoid any impact on the qubit relaxation time.
Following Sec. IV.F, the amplitude of the drive as seen
by the qubit is given by ε = −i√γβ, where β is the
amplitude of the drive at the input port, and γ is set by the
capacitance between the qubit and the transmission line.
A small γ, corresponding to a long relaxation time, can be
compensated by increasing the drive amplitude |β|, while
making sure that any heating due to power dissipation
close to the qubit does not aﬀect qubit coherence. Design
guidelines for wiring, an overview of the power dissipation
induced by drive ﬁelds in qubit drive lines, and their eﬀect
on qubit coherence is discussed, for example, in Krinner
et al. (2019).
Similarly to Eq. (84), a coherent drive of time-
dependent amplitude ε(t), frequency ωd and phase φd
on a transmon is then modeled by
ˆH(t) = ˆHq + ℏε(t)

ˆb†e−iωdt−iφd + ˆbeiωdt+iφd

,
(129)
where ˆHq = ℏωqˆb†ˆb −EC
2 (ˆb†)2ˆb2 is the transmon Hamil-
tonian. Going to a frame rotating at ωd, ˆH(t) takes the
simpler form
ˆH′ = ˆH′
q + ℏε(t)

ˆb†e−iφd + ˆbeiφd

,
(130)
where ˆH′
q = ℏδqˆb†ˆb −EC
2 (ˆb†)2ˆb2 with δq = ωq −ωd the
detuning between the qubit and the drive frequencies.
1 mm
Qubits
Flux lines
Charge
lines
Feedline
Coupling
resonators
Readout
resonators
Purcell
filters
FIG. 27
False colored optical microscope image of a four-transmon device. The transmon qubits are shown in yellow, the
coupling resonators in cyan, the ﬂux lines for single qubit tuning in green, the charge lines for single-qubit manipulation in
pink, and a common feedline for multiplexed readout in purple, with transmission line resonators for dispersive readout (red)
employing Purcell ﬁlters (blue). Adapted from Andersen et al. (2019).
Truncating to two levels of the transmon as in Eq. (34),
ˆH′ takes the form
ˆH′ = ℏδq
2 ˆσz + ℏΩR(t)
2
[cos(φd)ˆσx + sin(φd)ˆσy] ,
(131)
where we have introduced the standard notation ΩR =
2ε for the Rabi frequency.
This form of ˆH′ makes it
clear how the phase of the drive, φd, controls the axis of
rotation on the qubit Bloch sphere. Indeed, for δq = 0,
the choice φd = 0 leads to rotations around the X-axis
while φd = π/2 to rotations around the Y -axis. Since
any rotation on the Bloch sphere can be decomposed
into X and Y rotations, arbitrary single-qubit control is
therefore possible using sequences of on-resonant drives
with appropriate phases.
Implementing a desired gate requires turning on and oﬀ
the drive amplitude. To realize as many logical operations
as possible within the qubit coherence time, the gate time
should be as short as possible and square pulses are opti-
mal from that point of view. In practice, however, such
pulses suﬀer from important deformation as they propa-
gate down the ﬁnite-bandwidth transmission line from the
source to the qubit. Moreover, for a weakly anharmonic
multi-level system such as a transmon, high-frequency
components of the square pulse can cause unwanted tran-
sitions to levels outside the two-level computational sub-
space.
This leakage can be avoided by using smooth
(e.g. Gaussian) pulses, but this leads to longer gate times.
Another solution is to shape the pulse so as to remove
the unwanted frequency components. A widely used ap-
proach that achieves this is known as Derivative Removal
by Adiabatic Gate (DRAG). It is based on driving the
two quadratures of the qubit with the envelope of the
second quadrature chosen to be the time-derivative of
the envelope of the ﬁrst quadrature (Gambetta et al.,
2011b; Motzoi et al., 2009). More generally, one can cast
the problem of ﬁnding an optimal drive as a numerical
optimization problem which can be tackled with optimal
control approaches such as the GRadient Ascent Pulse
Engineering (GRAPE) (Khaneja et al., 2005).
Experimental results from Chow et al. (2010) compar-
ing the error in single-qubit gates with and without DRAG
are shown in Fig. 28. At long gate times, decoherence
is the dominant source of error such that both Gaussian
and DRAG pulses initially improve as the gate time is
reduced. However, as the pulses get shorter and their
frequency bandwidth become comparable to the trans-
mon anharmonicity, leakage leads to large errors for the
Gaussian pulses. In contrast, the DRAG results continue
to improve as gates are made shorter and are consistent
with a two-level system model of the transmon. These
observations show that small anharmonicity is not a fun-
damental obstacle to fast and high-ﬁdelity single-qubit
gates. Indeed, thanks to pulse shaping techniques and
long coherence times, state of the art single-qubit gate
errors are below 10−3, well below the threshold for topo-
logical error correcting codes (Barends et al., 2014; Chen
et al., 2016).
While rotations about the Z axis can be realized by
concatenating the X and Y rotations described above,
several other approaches are used experimentally. Work-
ing in a rotating frame as in Eq. (131) with δq = 0, one
alternative method relies on changing the qubit transition
0.001
0.01
0.1
Error per gate
25
20
15
10
Total gate length (ns)
6
4
2
1
 Benchmarking with Gaussian pulses
 Three-level simulation
 Benchmarking with DRAG pulses
 Two-level simulation
 
3
Pulse width  (ns)
σ
FIG. 28
Single-qubit gate errors extracted from randomized
benchmarking for Gaussian and DRAG pulses as a fonction
of total gate time and pulse width σ for Gaussian pulses.
The experimental results (symbols) are compared to numerical
simulations (lines) with two or three transmon levels. Adapted
from Chow et al. (2010).
frequency such that δq̸ = 0 for a determined duration. In
the absence of drive, ΩR = 0, this leads to phase accu-
mulation by the qubit state and therefore to a rotation
about the Z axis. As discussed in Sec. II.E, fast changes
of the qubit transition frequency are possible by, for exam-
ple, applying a magnetic ﬁeld to a ﬂux-tunable transmon.
However, working with ﬂux-tunable transmons is done at
cost of making the qubit susceptible to dephasing due to
ﬂux noise. To avoid this, the qubit transition frequency
can also be tuned without relying on a ﬂux-tunable device
by applying a strongly detuned microwave tone on the
qubit. For ΩR/δq ≪1, this drive does not lead to Rabi
oscillations but induces an ac-Stark shift of the qubit fre-
quency due to virtual transition caused by the drive (Blais
et al., 2007). Indeed, as shown in Appendix B.4, to second
order in ΩR/δq and assuming for simplicity a constant
drive amplitude, this situation is described by the eﬀective
Hamiltonian
ˆH′′ ≃1
2

ℏωq −EC
2
Ω2
R
δ2q

ˆσz.
(132)
The last term can be turned on and oﬀwith the amplitude
of the detuned microwave drive and can therefore be used
to realize Z rotations.
Finally, since the X and Y axis in Eq. (131) are de-
ﬁned by the phase φd of the drive, a particularly simple
approach to realize a Z gate is to add the desired phase
oﬀset to the drive ﬁelds of all subsequent X and Y rota-
tions and two-qubit gates. This so-called virtual Z-gate
can be especially useful if the computation is optimized to
use a large number of Z-rotations (McKay et al., 2017).
