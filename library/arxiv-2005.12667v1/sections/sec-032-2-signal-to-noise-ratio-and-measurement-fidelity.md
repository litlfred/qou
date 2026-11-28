---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-032-2-signal-to-noise-ratio-and-measurement-fidelity
section_title: "Signal-to-noise ratio and measurement fidelity"
section_number: 2
pages: 31-33
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
Except for the last paragraph, the above discussion
concerned the steady-state intra-cavity ﬁeld from which
we can infer the steady-state heterodyne signal. It is,
however, also crucial to consider the temporal response
of the resonator’s output ﬁeld to the measurement drive
since, in the context of quantum computing, qubit readout
should be as fast as possible. Moreover, the probability
of assigning the correct outcome to a qubit measurement,
or more simply put the measurement ﬁdelity, must also
be large. As the following discussion hopes to illustrate,
simultaneously optimizing these two important quantities
requires some care.
As discussed in Sec. V.A, the quadratures ˆXf(t) and
ˆPf(t) are extracted from heterodyne measurement of the
resonator output ﬁeld. Combining these signals and inte-
grating for a time τm, the operator corresponding to this
measurement takes the form
ˆ
M(τm) =
Z τm
0
dt
n
wX(t)
h
VIF ˆXf(t) + ˆVnoise,Xf(t)
i
+wP (t)
h
VIF ˆPf(t) + ˆVnoise,Pf(t)
io
,
(114)
where ˆVnoise,Xf/Pf(t) is the noise in the Xf/Pf quadrature.
The weighting functions wX(t) = |⟨ˆXf⟩e −⟨ˆXf⟩g| and
wP (t) = |⟨ˆPf⟩e −⟨ˆPf⟩g| are chosen such as to increase
the discrimination of the two qubit states (Bultink et al.,
2018; Magesan et al., 2015; Ryan et al., 2015; Walter et al.,
2017). Quite intuitively, because of qubit relaxation, these
functions give less weight to the cavity response at long
times since it will always reveal the qubit to be in its
ground state irrespective of the prepared state (Gambetta
et al., 2007). Moreover, for the situation illustrated in
Fig. 18, there is no information on the qubit state in the
P quadrature. Reﬂecting this, wP (t) = 0 which prevents
the noise in that quadrature from being integrated.
Following Secs. V.A and V.B, the probability distribu-
tion for the outcome of multiple shots of the measurement
of ˆ
M(τm) is expected to be Gaussian and characterized
by the marginal of the Q-function of the intra-cavity
ﬁeld. Using the above expression, the signal-to-noise ratio
(SNR) of this measurement can be deﬁned as illustrated
in Fig. 18(a) for the intra-cavity ﬁeld: it is the separation
of the average combined heterodyne signals corresponding
to the two qubit states divided by the standard deviation
of the signal, an expression which takes the form
SNR2(t) ≡|⟨ˆ
M(t)⟩e −⟨ˆ
M(t)⟩g|2
⟨ˆ
M 2
N(t)⟩e + ⟨ˆ
M 2
N(t)⟩g
.
(115)
Here, ⟨ˆ
M⟩σ is the average integrated heterodyne signal
given that the qubit is in state σ, and ˆ
MN = ˆ
M −⟨ˆ
M⟩
the noise operator which takes into account the added
noise but also the intrinsic vacuum noise of the quantum
states.
In addition to the SNR, another important quantity is
the measurement ﬁdelity (Gambetta et al., 2007; Walter
et al., 2017) 7
Fm = 1 −[P(e|g) + P(g|e)] ≡1 −Em,
(116)
where P(σ|σ′) is the probability that a qubit in
state σ is measured to be in state σ′.
In the sec-
ond equality, we have deﬁned the measurement er-
ror Em which, as illustrated in Fig. 18(a), is simply
the overlap of the marginals Pσ(x) of the Q-functions
for the two qubit states.
This can be expressed
as Em =
R
dxφLO+π/2 min[P0(xφLO+π/2), P1(xφLO+π/2)],
where the LO phase is chosen to minimize Em. Using this
expression, the measurement ﬁdelity is found to be related
to the SNR by Fm = 1 −erfc(SNR/2), where erfc is the
complementary error function (Gambetta et al., 2007). It
is important to note that this last result is valid only if the
marginals are Gaussian. In practice, qubit relaxation and
higher-order eﬀects omitted in the dispersive Hamiltonian
Eq. (107) can lead to distortion of the coherent states and
therefore to non-Gaussian marginals (Gambetta et al.,
2007; Hatridge et al., 2013). Kerr-type nonlinearities that
are common in circuit QED tend to create a banana-
shaped distortion of the coherent states in phase space,
something that is sometimes referred to as bananization
(Boutin et al., 2017; Malnou et al., 2018; Sivak et al.,
2019).
Although we are interested in short measurement times,
it is useful to consider the simpler expression for the long-
time behavior of the SNR which suggests diﬀerent strate-
gies to maximize the measurement ﬁdelity. Assuming
δr = 0 and ignoring the prefactors related to gain and
mixing, we ﬁnd (Gambetta et al., 2008)
SNR(τm →∞) ≃(2ε/κ)
√
2κτm |sin 2φ| ,
(117)
where φ is given by Eq. (113); see (Didier et al., 2015a)
for a detailled derivation of this expression. The reader
can easily verify that the choice χ/κ = 1/2 maximizes
Eq. (117), see Fig. 18(d) (Gambetta et al., 2008). This
ratio is consequently often chosen experimentally (Walter
et al., 2017). While leading to a smaller steady-state SNR,
other choices of the ratio χ/κ can be more advantageous
at ﬁnite measurement times.
In the small χ limit, the factor 2ϵ/κ in SNR(τm →∞)
can be interpreted using Eq. (109b) as the square-root of
7 An alternative deﬁnition known as the assignment ﬁdelity is
1 −1
2[P(e|g) −P(g|e)] (Magesan et al., 2015). This quantity
takes values in [0, 1] while formally Fm ∈[−1, 1]. Negative values
are, however, not relevant in practice. Indeed, because Fm = −1
corresponds to systematically reporting the incorrect value, a
ﬁdelity of 1 is recovered after ﬂipping the measurement outcomes.
the steady-state average intra-cavity measurement photon
number. Another approach to improve the SNR is there-
fore to work at large measurement photon number ¯n. This
idea, however, cannot be pushed too far since increasing
the measurement photon number leads to a breakdown
of the approximations that have been used to derive the
dispersive Hamiltonian Eq. (107). Indeed, as discussed in
Sec. III.C the small parameter in the perturbation theory
that leads to the dispersive approximation is not g/∆
but rather ¯n/ncrit, with ncrit the critical photon number
introduced in Eq. (44). Well before reaching ¯n/ncrit ∼1,
higher-order terms in the dispersive approximation start
to play a role and lead to departures from the expected
behavior. For example, it is commonly experimentally
observed that the dispersive measurement loses its QND
character well before ¯n ∼ncrit and often at measurement
photon populations as small as ¯n ∼1−10 (Johnson et al.,
2011; Minev et al., 2019). Because of these spurious qubit
ﬂips, measurement photon numbers are typically chosen
to be well below ncrit (Walter et al., 2017). While this
non-QNDness at ¯n < ncrit is expected from the discussion
of dressed-dephasing found in Sec. IV.D, the predicted
measurement-induced qubit ﬂip rates are smaller than
often experimentally observed. We note that qubit transi-
tions at ¯n > ncrit caused by accidental resonances within
the qubit-resonator system have been studied in Sank
et al. (2016).
To reach high ﬁdelities, it is also important for the
measurement to be fast compared to the qubit relaxation
time T1. A strategy to speed-up the measurement is to
use a low-Q oscillator which leads to a faster readout rate
simply because the measurement photons leak out more
rapidly from the resonator to be detected. However, this
should not be done at the price of increasing the Purcell
rate γκ to the point where this mechanism dominates qubit
decay (Houck et al., 2008). As discussed in Sec. IV.E, it is
possible to avoid this situation to a large extent by adding
a Purcell ﬁlter at the output of the resonator (Bronn et al.,
2015; Jeﬀrey et al., 2014; Reed et al., 2010b).
Fixing κ so as to avoid Purcell decay and working at the
optimal χ/κ ratio, it can be shown that the steady-state
response is reached in a time ∝1/χ (Walter et al., 2017).
Large dispersive shifts can therefore help to speed up the
measurement. As can be seen from Eq. (43), χ can be
increased by working at larger qubit anharmonicity or,
in other words, larger charging energy EC. Once more,
this cannot be pushed too far since the transmon charge
dispersion and therefore its dephasing rate increase with
EC.
The above discussion shows that QND qubit measure-
ment in circuit QED is a highly constrained problem.
The state-of-the-art for such measurements is currently
of Fm ∼98.25% in τm = 48 ns, when minimizing readout
time, and 99.2% in 88 ns, when maximizing the ﬁdelity, in
both cases using ¯n ∼2.5 intra-cavity measurement pho-
tons (Walter et al., 2017). These results were obtained by
detailed optimization of the system parameters following
the concepts introduced above but also given an under-
standing of the full time response of the measurement
signal |⟨ˆ
M(t)⟩1 −⟨ˆ
M(t)⟩0|. The main limitation in these
reported ﬁdelity was the relatively short qubit relaxation
time of 7.6 µs. Joint simultanteous dispersive readout
of two transmon qubits capacitively coupled to the same
resonator has also been realized (Filipp et al., 2009).
The very small photon number used in these experi-
ments underscores the importance of quantum-limited
ampliﬁers in the ﬁrst stage of the measurement chain,
see Fig. 14. Before the development of these ampliﬁers,
which opened the possibility to perform strong single-shot
(i.e. projective) measurements, the SNR in dispersive mea-
surements was well below unity, forcing the results of these
weak measurements to be averaged over tens of thousands
of repetitions of the experiment to extract information
about the qubit state (Wallraﬀet al., 2005). The advent
of near quantum-limited ampliﬁers (see Sec. VIII.B) has
made it possible to resolve the qubit state in a single-shot
something which has led, for example, to the observa-
tion of quantum jumps of a transmon qubit (Vijay et al.,
2011).
Finally, we point out that the quantum eﬃciency, η, of
the whole measurement chain can be extracted from the
SNR using (Bultink et al., 2018)
η = SNR2
4βm
,
(118)
where βm = 2χ
R τm
0
dt Im[αg(t)αe(t)∗] is related to the
measurement-induced dephasing discussed further in
Sec. VI.B.2. This connection between quantum eﬃciency,
SNR, and measurement-induced dephasing results from
the fundamental link between the rate at which infor-
mation is gained in a quantum measurement and the
unavoidable backaction on the measured system (Clerk
et al., 2010; Korotkov, 2001).
