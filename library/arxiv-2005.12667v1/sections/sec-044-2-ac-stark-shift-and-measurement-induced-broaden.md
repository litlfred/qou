---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-044-2-ac-stark-shift-and-measurement-induced-broaden
section_title: "AC-Stark shift and measurement-induced broadening"
section_number: 2
pages: 39-41
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
In the above discussion, we have implicitly assumed that
the amplitude of the measure tone is such that the intra-
cavity photon population is vanishingly small, ⟨ˆa†ˆa⟩→
0. As is made clear by Eq. (126), increase in photon
population leads to a qubit frequency shift by an average
value of 2χ⟨ˆa†ˆa⟩. Figure 25(a) shows this ac-Stark shift
in the steady-state qubit population as a function of
spectroscopy frequency for three diﬀerent probe drive
powers. Taking advantage of the dependence of the qubit
frequency on measurement power, prior knowledge of the
value of χ allows one to infer the intra-cavity photon
number as a function of input pump power from such
9 Diﬀerent quantities associated with the dephasing time are used
in the literature, the three most common being T2, T ∗
2 and T echo
2
.
While T2 corresponds to the intrinsic or “natural” dephasing time
of the qubit, T ∗
2 ≤T2 accounts for inhomogeneous broadening.
For example, for a ﬂux-tunable transmon, this broadening can be
due to random ﬂuctuations of the ﬂux treading the qubit’s SQUID
loop. A change of the ﬂux over the time of the experiment needed
to extract T2 results in a qubit frequency shifts, something that
is measured as a broadening of the qubit’s intrinsic linewidth.
Notably, the slow frequency ﬂuctuations can be cancelled by
applying a π-pulse midway through a Ramsey fringe experiment.
The measured dephasing time is then known as T echo
2
and is
usually longer than T ∗
2 with its exact value depending on the
spectrum of the low-frequency noise aﬀecting the qubit (Martinis
et al., 2003). The method of dynamical decoupling which relies
on more complex pulse sequences can be used to cancel higher-
frequency components of the noise (Bylander et al., 2011).
−1
0
1
2
3
4
5
0.0
0.1
0.2
0.3
Pe
0
20
40
60
80
δq/2π (MHz)
0.00
0.01
0.02
Pe
2χ ˆn
2χ
|n = 0
|1
|2
|3
|4
|5
|6
|7
FIG. 25 Excited state population as a function of the qubit
drive frequency. (a) Dispersive regime with χ/2π = 0.1 MHz
and (b) strong dispersive limit with χ/2π = 5 MHz. The
resolved peaks correspond to diﬀerent cavity photon numbers.
The spectroscopy drive amplitude is ﬁxed to ΩR/2π = 0.1
MHz and the damping rates to γ1/2π = κ/2π = 0.1 MHz. In
panel (a) the measurement drive is on resonance with the bare
cavity frequency, with amplitude ϵ/2π = (0, 0.2, 0.4) MHz for
the light blue, blue and dark blue line, respectively. In panel
(b) the measurement drive is at the pulled cavity frequency
ωr −χ with amplitude ϵ/2π = 0.1 MHz.
measurements (Schuster et al., 2005).
However, care
must be taken since the linear dependence of the qubit
frequency on power predicted in Eq. (107) is only valid
well inside the dispersive regime or, more precisely, at
small ¯n/ncrit. We come back to this shortly.
As is apparent from Fig. 25(a), in addition to causing a
frequency shift of the qubit, the cavity photon population
also causes a broadening of the qubit linewidth. This can
be understood simply by considering again the form of
ˆHdisp in Eq. (126). Indeed, while in the above discus-
sion we considered only the average qubit frequency shift,
2χ⟨ˆa†ˆa⟩, the actual shift is rather given by 2χˆa†ˆa such
that the full photon-number distribution is important.
As a result, when the cavity is prepared in a coherent
state by the measurement tone, each Fock state |n⟩of the
coherent ﬁeld leads to its own qubit frequency shift 2χn.
In the weak dispersive limit corresponding to χ/κ small,
the observed qubit lineshape is thus the result of the
inhomogeneous broadening due to the Poisson statistics
of the coherent state populating the cavity. This eﬀect
becomes more apparent as the average measurement pho-
ton number ¯n increases and results in a crossover from a
Lorentzian qubit lineshape whose linewidth scales with
¯n to a Gaussian lineshape whose linewidth rather scales
as √¯n (Gambetta et al., 2006; Schuster et al., 2005).
This square-root dependence can be traced to the co-
herent nature of the cavity ﬁeld. For a thermal cavity
ﬁeld, a ¯n(¯n + 1) dependence is rather expected and ob-
served (Bertet et al., 2005; Kono et al., 2017).
This change in qubit linewidth due to photon shot
noise in the coherent measurement tone populating the
cavity can be interpreted as the unavoidable dephas-
ing that a quantum system undergoes during measure-
ment.
Using a polaron-type transformation familiar
from condensed-matter theory, the cavity can be inte-
grated out of the qubit-cavity master equation and, in
this way, the associated measurement-induced dephas-
ing rate can be expressed in the dispersive regime as
γm(t) = 2χIm[αg(t)α∗
e(t)], where αg/e(t) are the time-
dependent coherent state amplitudes associated with the
two qubit states (Gambetta et al., 2008). In the long time
limit, the above rate can be expressed in the more intuitive
form γm = κ|αe −αg|2/2, where αe −αg is the distance
between the two steady-state pointer states (Gambetta
et al., 2008). Unsurprisingly, measurement-induced de-
phasing is faster when the pointer states are more easily
distinguishable and the measurement thus more eﬃcient.
This last expression can also be directly obtained from
the entangled qubit-pointer state Eq. (108) whose coher-
ence decay, at short times, at the rate γm under photon
loss (Haroche and Raimond, 2006).
Using the expressions Eqs. (109a) and (109b) for the
pointer states amplitude, γm can be expressed as
γm =
κχ2(¯ng + ¯ne)
δ2r + χ2 + (κ/2)2 ,
(128)
with ¯nσ = |ασ|2 the average cavity photon number given
that the qubit is state σ. The distinction between ¯ng
and ¯ne is important if the measurement drive is not
symmetrically placed between the two pulled cavity fre-
quencies corresponding to the two qubit states. Taking
δr = ωr −ωd = 0 and thus ¯ng = ¯ne ≡¯n for a two-level
system, the measurement-induced dephasing rate takes,
in the small χ/κ limit, the simple form γm ∼8χ2¯n/κ.
Thus as announced above, the qubit linewitdth scales
with ¯n. With the cautionary remarks that will come be-
low, measuring this linewidth versus the drive power is
thus another way to infer ¯n experimentally.
So far, we have been concerned with the small χ/κ limit.
However, given the strong coupling and high-quality fac-
tor that can be experimentally realized in circuit QED,
it is also interesting to consider the opposite limit where
χ/κ is large. A ﬁrst consequence of this strong disper-
sive regime, illustrated in Fig. 25(b), is that the qubit
frequency shift per photon can then be large enough
to be resolved spectroscopically (Gambetta et al., 2006;
Schuster et al., 2007). More precisely, this occurs if 2χ is
larger than γ2 + (¯n + n)κ/2, the width of the nth photon
peak (Gambetta et al., 2006). Moreover, the amplitude
of each spectroscopic line is a measure of the probabil-
ity of ﬁnding the corresponding photon number in the
cavity. Using this idea, it is possible, for example, to
experimentally distinguish between coherent and thermal
population of the cavity (Schuster et al., 2007). This
strong dependence of the qubit frequency on the exact
photon number also allows for conditional qubit-cavity
logical operations where, for example, a microwave pulse
is applied such that qubit state is ﬂipped if and only if
there are n photons in the cavity (Johnson et al., 2010).
Although challenging, this strong dispersive limit has also
been acheived in some cavity QED experiments (Gleyzes
et al., 2007; Guerlin et al., 2007). This regime has also
been acheived in hybrid quantum systems, for example
in phonon-number resolving measurements of nanome-
chanical oscillators (Arrangoiz-Arriola et al., 2019; Sletten
et al., 2019) and magnon-number resolving measurements
(Lachance-Quirion et al., 2017).
We now come back to the question of inferring the
intra-cavity photon number from ac-Stark shift or qubit
linewidth broadening measurements. As mentioned previ-
ously, the linear dependence of the ac-Stark shift on the
measurement drive power predicted from the dispersive
Hamiltonian Eq. (107) is only valid at small ¯n/ncrit. In-
deed, because of higher-order corrections, the cavity pull
itself is not constant with ¯n but rather decreases with in-
creasing ¯n (Gambetta et al., 2006). This change in cavity
pull is illustrated in Fig. 26(a) which shows the eﬀective
resonator frequency given that the qubit is in state σ as a
function of drive amplitude, ωrσ(n) = Eσ,n+1−Eσ,n, with
Eσ,n+1 the dressed state energies deﬁned in Eq. (38) (Bois-
sonneault et al., 2010). At very low drive amplitude, the
cavity frequency is pulled to the expected value ωr ±χ de-
pending on the state of the qubit. As the drive amplitude
increases, and with it the intra-cavity photon number,
the pulled cavity frequency goes back to its bare value ωr.
Panels (b) and (c) show the pulled frequencies taking into
account three and six transmon levels, respectively. In
contrast to the two-level approximation and as expected
from Eq. (40), in this many-level situation the symmetry
that was present in the two-level case is broken and the
pulled frequencies are not symmetrically placed around
ωr. We note that this change in eﬀective cavity frequency
is at the heart of the high-power readout already discussed
in Sec. V.C.2.
Because of this change in cavity pull, which can be
interpreted as χ itself changing with photon numbers, the
ac-Stark shift and the measurement-induced dephasing
do not necessarily follow the simple linear dependence
expected from ˆHdisp. For this reason, it is only possible to
safely infer the intra-cavity photon number from measure-
ment of the ac-Stark shift or qubit linewidth broadening
at small photon number. It is worth nothing that, in some
cases, the reduction in cavity pull can move the cavity
frequency closer to the drive frequency, thereby leading
to an increase in cavity population. For some system
parameters, these two nonlinear eﬀects – reduction in
cavity pull and increase in cavity population – can partly
compensate each other, leading to an apparent linear de-
6.99
7.00
7.01
ωri/2π (GHz)
(a)
(b)
(c)
0
20
40
60
2 levels
0
20
40
60
20log( /1 MHz)
3 levels
30
40
50
6 levels
FIG. 26 Change of eﬀective resonator frequency ωrσ with
increasing measurement drive power for the diﬀerent states σ
of the transmon qubit (dotted blue line: ground state, full red
line: ﬁrst excited state and dashed gray line: second excited
state). The horizontal green dashed line is the bare resonator
frequency. (a) Two-level artiﬁcial atom, (b) taking into account
three levels of the transmon and (c) 6 levels of the transmon.
The system parameters are chosen such that (ω01, ω12, g)/2π =
(6, 5.75, 0.1) GHz. Adapted from Boissonneault et al. (2010).
pendence of the qubit ac-Stark with power (Gambetta
et al., 2006). We can only repeat that care must be taken
when extracting the intra-cavity photon number in the
dispersive regime.
