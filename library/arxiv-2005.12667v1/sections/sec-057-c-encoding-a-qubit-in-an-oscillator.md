---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-057-c-encoding-a-qubit-in-an-oscillator
section_title: "C Encoding a qubit in an oscillator"
section_number: null
pages: 51-53
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
So far we have discussed encoding of quantum informa-
tion into the ﬁrst two energy levels of an artiﬁcial atom,
the cavity being used for readout and two-qubit gates.
However, cavity modes often have superior coherence
properties than superconducting artiﬁcial atoms, some-
thing that is especially true for the 3D cavities discussed
in Sec. II.C (Reagor et al., 2016). This suggests that
encoding quantum information in the oscillator mode can
be advantageous. Using oscillator modes to store and
manipulate quantum information can also be favorable
for quantum error correction which is an essential aspect
of scalable quantum computer architectures (Nielsen and
Chuang, 2000).
Indeed, in addition to their long coherence time, oscil-
lators have a simple and relatively well-understood error
model: to a large extent, the dominant error is single-
photon loss. Taking advantage of this, it is possible to
design quantum error correction codes that speciﬁcally
correct for this most likely error. This is to be contrasted
to more standard codes, such as the surface code, which
aim at detecting and correcting both amplitude and phase
errors (Fowler et al., 2012). Moreover, as will become
clear below, the inﬁnite dimensional Hilbert space of a
single oscillator can be exploited to provide the redun-
dancy which is necessary for error correction thereby, in
principle, allowing using less physical resources to protect
quantum information than when using two-level systems.
Finally, qubits encoded in oscillators can be concatenated
with conventional error correcting codes, where the latter
should be optimized to exploit the noise resilience pro-
vided by the oscillator encoding (Grimsmo et al., 2020;
Guillaud and Mirrahimi, 2019; Puri et al., 2019; Tuckett
et al., 2018, 2019a,b).
Of course, as we have already argued, nonlinearity re-
mains essential to prepare and manipulate quantum states
of the oscillator. When encoding quantum information in
a cavity mode, a dispersively coupled artiﬁcial atom (or
other Josephson junction-based circuit element) remains
present but only to provide nonlinearity to the oscillator
ideally without playing much of an active role.
Oscillator encodings of qubits investigated in the con-
text of quantum optics and circuit QED include cat codes
(Cochrane et al., 1999; Gilchrist et al., 2004; Grimm
et al., 2019; Lescanne et al., 2019b; Mirrahimi et al.,
2014; Ofek et al., 2016; Puri et al., 2017; Ralph et al.,
2003), the related binomial codes (Hu et al., 2019; Michael
et al., 2016a), and Gottesman-Kitaev-Preskill (GKP)
codes (Campagne-Ibarcq et al., 2019; Fl¨uhmann et al.,
2019; Gottesman et al., 2001), as well as a two-mode am-
plitude damping code described in (Chuang et al., 1997).
To understand the basic idea behind this approach, we
ﬁrst consider the simplest instance of the binomial code
in which a qubit is encoded in the following two states of
a resonator mode (Michael et al., 2016a)
|0L⟩=
1
√
2 (|0⟩+ |4⟩) ,
|1L⟩= |2⟩,
(154)
with Fock states |n⟩. The ﬁrst aspect to notice is that for
both logical states, the average photon number is ¯n = 2
and, as a result, the likelihood of a photon loss event is
the same for both states. An observer detecting a loss
event will therefore not gain any information allowing
her to distinguish whether the loss came from |0L⟩or
from |1L⟩. This is a necessary condition for a quantum
state encoded using the logical states Eq. (154) to not be
‘deformed’ by a photon loss event. Moreover, under the
action of ˆa, the arbitrary superposition c0|0L⟩+ c1|1L⟩
becomes c0|3⟩+c1|1⟩after normalization. The coeﬃcients
c0 and c1 encoding the quantum information are intact
and the original state can in principle be recovered with a
unitary transformation. By noting that while the original
state only has support on even photon numbers, the
state after a photon loss only has support on odd photon
numbers, we see that the photon loss event can be detected
by measuring photon number parity ˆP = (−1)ˆn. The
parity operator thus plays the role of a stabilizer for this
code (Michael et al., 2016b; Nielsen and Chuang, 2000).
This simple encoding should be compared to directly
using the Fock states {|0⟩, |1⟩} to store quantum infor-
mation. Clearly, in this case, a single photon loss on
c0|0⟩+ c1|1⟩leads to |0⟩and the quantum information
has been irreversibly lost. Of course, this disadvantage
should be contrasted to the fact that the rate at which
photons are lost, which scales with ¯n, is (averaged over the
code words) four times as large when using the encoding
Eq. (154), compared to using the Fock states {|0⟩, |1⟩}.
This observation reﬂects the usual conundrum of quantum
error correction: using more resources (here more pho-
tons) to protect quantum information actually increases
the natural error rate. The protocol for detecting and cor-
recting errors must be fast enough and accurate enough
to counteract this increase. The challenge for experimen-
tal implementations of quantum error correction is thus
to reach and go beyond the break-even point where the
encoded qubit, here Eq. (154), has a coherence time ex-
ceeding the coherence time of the unencoded constituent
physical components, here the Fock states {|0⟩, |1⟩}. Near
break-even performance with the above binomial code
has been experimentally reported by Hu et al. (2019).
The simplest binomial code introduced above is able to
correct a single amplitude-damping error (photon loss).
Thus if the correction protocol is applied after a time
4-qubit code
Simplest binomial code
Code word |0L⟩
1
√
2(|0000⟩+ |1111⟩)
1
√
2(|0⟩+ |4⟩)
Code word |1L⟩
1
√
2(|1100⟩+ |0011⟩)
|2⟩
Mean excitation number ¯n
2
2
Hilbert space dimension
24 = 16
{0, 1, 2, 3, 4} = 5
Number of correctable errors
{ˆI, σ−
1 , σ−
2 , σ−
3 , σ−
4 } = 5
{ˆI, a} = 2
Stabilizers
ˆS1 = ˆZ1 ˆZ2, ˆS2 = ˆZ3 ˆZ4, ˆS3 = ˆ
X1 ˆ
X2 ˆ
X3 ˆ
X4
ˆP = (−1)ˆn
Number of Stabilizers
3
1
Approximate QEC?
Yes, 1st order in γt
Yes, 1st order in κt
TABLE I Comparison of qubit and bosonic codes for amplitude damping. γ and κ are respectively the qubit and oscillator
energy relaxation rates.
interval δt, the probability of an uncorrectable error is
reduced from O(κ δt) to O((κ δt)2), where κ is the cavity
energy decay rate.
To better understand the simplicity and eﬃciency ad-
vantages of bosonic QEC codes, it is instructive to do a
head-to-head comparison of the simplest binomial code
to the simplest qubit code for amplitude damping. The
smallest qubit code able to protect logical information
against a general single-qubit error requires ﬁve qubits
(Bennett et al., 1996; Knill et al., 2001; Laﬂamme et al.,
1996). However, the speciﬁc case of the qubit amplitude-
damping channel can be corrected to ﬁrst order against
single-qubit errors using a 4-qubit code (Leung et al., 1997)
that, like the binomial code, satisﬁes the Knill-Laﬂamme
conditions (Knill and Laﬂamme, 1997) to lowest order
and whose two logical codewords are
|0L⟩=
1
√
2 (|0000⟩+ |1111⟩) ,
(155a)
|1L⟩=
1
√
2 (|1100⟩+ |0011⟩) .
(155b)
This four-qubit amplitude damping code and the single-
mode binomial bosonic code for amplitude damping are
compared in Table VII.C. Note that, just as in the bino-
mial code, both codewords have mean excitation number
equal to two and so are equally likely to suﬀer an excita-
tion loss. The logical qubit of Eq. (155) lives in a Hilbert
space of dimension 24 = 16 and has four diﬀerent physical
sites at which the damping error can occur. Counting
the case of no errors, there are a total of ﬁve diﬀerent
error states which requires measurement of three distinct
error syndromes ˆZ1 ˆZ2, ˆZ3 ˆZ4, and ˆX1 ˆX2 ˆX3 ˆX4 to diag-
nose (where ˆPi refers to Pauli operator ˆP acing on qubit
i). The required weight-two and weight-four operators
have to date not been easy to measure in a highly QND
manner and with high ﬁdelity, but some progress has been
made towards this goal (Chow et al., 2014, 2015; Corcoles
et al., 2015; Rist`e et al., 2015; Takita et al., 2016). In
contrast, the simple bosonic code in Eq. (154) requires
only the lowest ﬁve states out of the (formally inﬁnite)
oscillator Hilbert space. Moreover, since there is only a
single mode, there is only a single error, namely photon
loss (or no loss), and it can be detected by measuring a
single stabilizer, the photon number parity. It turns out
that, unlike in ordinary quantum optics, photon number
parity is relatively easy to measure in circuit QED with
high ﬁdelity and minimal state demolition (Ofek et al.,
2016; Sun et al., 2014). It is for all these reasons that,
unlike the four-qubit code, the bosonic code Eq. (154)
has already been demonstrated experimentally to (very
nearly) reach the break-even point for QEC (Hu et al.,
2019; Ma et al., 2020). Generalizations of this code to pro-
tect against more than a single photon loss event, as well
as photon gain and dephasing, are described in Michael
et al. (2016a).
Operation slightly exceeding break-even has been re-
ported by (Ofek et al., 2016) with cat-state bosonic en-
coding which we describe now. In the encoding used in
that experiment, each logical code word is a superposition
of four coherent states referred to as a four-component
cat code (Mirrahimi et al., 2014):
|0L⟩= N0 (|α⟩+ |iα⟩+ | −α⟩+ | −iα⟩) ,
(156a)
|1L⟩= N1 (|α⟩−|iα⟩+ | −α⟩−| −iα⟩) ,
(156b)
where Ni are normalization constants, with N0 ≃N1 for
large |α|. The Wigner functions for the |0L⟩codeword is
shown in Fig. 31(a) for α = 4. The relationship between
this encoding and the simple code in Eq. (154) can be seen
by writing Eq. (156) using the expression Eq. (85) for |α⟩
in terms of Fock states. One immediately ﬁnds that |0L⟩
only has support on Fock states |4n⟩with n = 0, 1, . . . ,
while |1L⟩has support on Fock states |4n + 2⟩, again
for n = 0, 1, . . . . It follows that the two codewords are
mapped onto orthogonal states under the action of ˆa,
just as the binomial code of Eq. (154). Moreover, the
average photon number ¯n is approximately equal for the
two logical states in the limit of large |α|. The protection
oﬀered by this encoding is thus similar to that of the
binomial code in Eq. (154). In fact, these two encodings
belong to a larger class of codes characterized by rotation
symmetries in phase space (Grimsmo et al., 2020).
We end this section by discussing an encoding that is
−5
0
5
Re β
−5.0
−2.5
0.0
2.5
5.0
Im β
−5
0
5
0.3
0.1
0.0
-0.1
-0.3
Re β
W(β)
FIG. 31 Plot of Wigner function W(β) obtained numerically
for four-component (a) and two-component (b) cat states with
α = 4. Red is positive and blue is negative.
even simpler than Eq. (156), sometimes referred to as a
two-component cat code. In this case, the codewords are
deﬁned simply as |+L⟩= N0(|α⟩+ | −α⟩) and |−L⟩=
N1(|α⟩−| −α⟩(Cochrane et al., 1999; Gilchrist et al.,
2004; Mirrahimi et al., 2014; Puri et al., 2017; Ralph
et al., 2003). The Wigner function for |+L⟩is shown
in Fig. 31(b). The choice to deﬁne the above codewords
in the logical ˆXL basis instead of the ˆZL basis is, of course,
just a convention, but turns out to be convenient for this
particular cat code. In contrast to Eqs. (154) and (156),
these two states are not mapped to two orthogonal states
under the action of ˆa. To understand this encoding, it is
useful to consider the logical ˆZL basis states in the limit
of large |α|
|0L⟩=
1
√
2(|+L⟩+ |−L⟩) = |α⟩+ O(e−2|α|2),
(157a)
|1L⟩=
1
√
2(|+L⟩−|−L⟩) = | −α⟩+ O(e−2|α|2). (157b)
As is made clear by the second equality, for large enough
|α| these logical states are very close to coherent states of
the same amplitude but opposite phase. The action of ˆa
is thus, to a very good approximation, a phase ﬂip since
ˆa|0L/1L⟩∼±|0L/1L⟩.
The advantage of this encoding is that, while photon
loss leads to phase ﬂips, the bit-ﬂip rate is exponentially
small with |α|. This can be immediately understood from
the golden rule whose relevant matrix element for bit ﬂips
is ⟨1L|ˆa|0L⟩∼⟨−α|ˆa|α⟩= αe−2|α|2. In other words, if
the qubit is encoded in a coherent state with many pho-
tons, losing one simply does not do much. This is akin to
the redundancy required for quantum error correction. As
a result, the bit-ﬂip rate (1/T1) decreases exponentially
with |α|2 while the phase ﬂip rate increases only linearly
with |α|2. The crucial point is that the bias between bit
and phase ﬂip error rates increases exponentially with
α, which has been veriﬁed experimentally (Grimm et al.,
2019; Lescanne et al., 2019b). While the logical states
Eq. (157) do not allow for recovery from photon-loss er-
rors, the strong asymmetry between diﬀerent types of
errors can be exploited to signiﬁcantly reduce the qubit
overhead necessary for fault-tolerant quantum computa-
tion (Guillaud and Mirrahimi, 2019; Puri et al., 2019).
The basic intuition behind this statement is that the qubit
deﬁned by Eq. (157) can be used in an error correcting
code tailored to predominantly correct the most likely
error (here, phase ﬂips) rather than devoting ressources
to correcting both amplitude and phase errors (Tuckett
et al., 2018, 2019a,b).
Another bosonic encoding that was recently demon-
strated in circuit QED is the Gottesman-Kitaev-Preskill
(GKP) code (Campagne-Ibarcq et al., 2019). This demon-
stration is the ﬁrst QEC experiment able to correct all
logical errors and it came close to reaching the break-
even point. While all the bosonic codes described above
are based on codewords that obey rotation symmetry in
phase space, the GKP code is instead based on translation
symmetry. We will not describe the GKP encoding in
more detail here, but refer the reader to the review by
Terhal et al. (2020).
