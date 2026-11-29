---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-014
section_title: "Page 14"
section_number: null
pages: 14-14
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
realizing the ﬂux bias line with a coplanar waveguide, it
is natural to displace the line in order to maximize cou-
pling to the SQUID loop. The resulting mutual induc-
tance can be estimated and we obtain values of the order
of M ′ = 10Φ0/A. Using realistic numbers for the Joseph-
son coupling, charging energy, and the environmental
impedance [EJ = 20 GHz, EC = 0.35 GHz, R = 50Ω]
we obtain relaxation times of the order of 70 ms. There-
fore, relaxation due to ﬂux coupling is unlikely to limit
the performance of the transmon system. This can be
explained by the smallness of the eﬀective coupling η,
which for the parameters above is of the order of 10−6.
F.
Coupling to spurious modes, balancing, and
other noise sources
It is a common phenomenon that measured relaxation
(and dephasing) times tend to be shorter than theoret-
ically predicted, indicating that the microscopic origin
of decoherence is not yet well understood in all cases
and that additional, unknown noise channels participate.
Various candidates for this can be discussed, such as cou-
pling to spurious resonator modes and pinning and un-
pinning of vortices etc.
In addition, phonon emission
due to bulk and interface piezoelectricity in solid-state
qubits has recently been pointed out as another possible
source for energy relaxation [46]. While bulk piezoelec-
tricity can be avoided by selecting materials with inver-
sion symmetry, interface piezoelectricity will always be
present. With a Rayleigh velocity of vR = 4.92 nm/ps
for surface acoustic waves (SAWs) in Si [47], one obtains
acoustic wavelengths of the order of λR ∼1 µm at typi-
cal qubit frequencies. Consequently, there is a signiﬁcant
mismatch between the acoustic wavelength and the over-
all lateral size of the transmon, λR ≪30 µm. This makes
an eﬃcient coupling to surface acoustic wave modes less
likely. In addition, well-deﬁned mesas with step heights
exceeding the evanescent wave depth will act as mirrors
for SAWs, which may be further exploited in the de-
vice design to minimize coupling to SAW modes.
An
accurate estimate of this coupling will require a detailed
modeling of the transmon’s capacitor shapes. Thus, ob-
taining quantitative estimates for the decoherence rates
in these additional channels may not always be simple.
Ultimately, the experiment will determine whether they
play any role in decohering the transmon qubit.
We ﬁnally emphasize that the design shown schemat-
ically in Fig. 1(b) may require special care due to the
possibility of imbalance in the coupling to the transmis-
sion line resonator. Due to its location between bottom
line and center pin, the transmon will tend to couple to
a spurious slotline mode of the resonator in which bot-
tom and top line are out of phase. It is important to note
that this issue is eliminated by a design with top/bottom
symmetry. Alternatively, a tailoring of the relevant ca-
pacitances in the spirit of a Wheatstone bridge can com-
pensate for the problem, thus eﬀectively balancing the
asymmetry between top and bottom line that is induced
by the geometric layout.
V.
ESTIMATES FOR THE TRANSMON’S
DEPHASING TIME (T2)
Generally, the origin of qubit dephasing can be un-
derstood in terms of ﬂuctuations of the qubit transition
frequency due to its coupling to the environment. This
can be described as noise in the external parameters λi
of the Hamiltonian. In the present case of the transmon,
prominent noise sources are the charge ﬂuctuations as
well as the ﬂuctuations in the critical current and the
magnetic ﬂux. We ﬁrst review the general formalism ap-
propriate to the treatment of small ﬂuctuations around
the controlled dc value of the external parameters and
turn to the investigation of the individual noise channels
in the subsequent subsections.
Formally, the qubit Hamiltonian may be written as
ˆHq = 1
2
X
u=x,y,z
hu({λi})ˆσu,
(5.1)
and each external parameter can be decomposed into its
(controlled) dc value and ﬂuctuations around it, λi =
λ(0)
i
+δλi. Following Refs. [48] and [15], the case of weak
ﬂuctuations can be addressed by a Taylor expansion with
respect to δλi. To lowest order we have
ˆHq = ℏω01
2
ˆσz + 1
2
X
j
X
u=x,y,z
∂hu({λi})
∂λj
δλj ˆσu + O(δλ2),
(5.2)
where all derivatives are evaluated at the dc values λ(0)
i
.
The ﬂuctuations δλi generally result in two distinct ef-
fects: (i) For suﬃciently low frequencies, the ﬂuctuations
in the σz component can be treated within the adiabatic
approximation. In this case, they cause random shifts
of the transition frequency of the qubit, leading to pure
dephasing (time scale T2).
(ii) Higher frequencies will
break the adiabatic approximation and induce transitions
between qubit states (energy relaxation, time scale T1).
Here, we focus on the dephasing aspect (i), i.e. we con-
sider low-frequency noise in the σz component.
It is convenient to deﬁne T2 via the law for the decay of
the oﬀ-diagonal density matrix elements, which is given
by
ρ01(t) = eiω01t D
e−i
R t
0 dt′v(t′)E
,
(5.3)
where v(t) = P
j
∂hz({λi})
ℏ∂λj
δλj. Assuming Gaussian noise,
it is straightforward to carry out the noise average, and
the result can be expressed in terms of the noise power
Sv(ω) =
Z ∞
−∞
dτ⟨v(0)v(τ)⟩e−iωτ =
X
j
∂hz({λi})
ℏ∂λj
Sλj(ω),
(5.4)
