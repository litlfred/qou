---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-006
section_title: "Page 6"
section_number: null
pages: 6-6
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 5: (Color online) Relative (a) and absolute (b) anhar-
monicity at the degeneracy point as a function of the ra-
tio EJ/EC.
The solid curves show the exact results from
Eq. (2.2), the dashed curves depict the perturbative result
from Eq. (2.12). (c) Minimum pulse duration τp (blue/gray
line) and dephasing time due to charge ﬂuctuations T2 (black
line, Eq. (5.9)) as a function of EJ/EC. (Arrows indicate the
corresponding axis.)
Starting in the charge regime, an in-
crease of the EJ/EC ratio initially leads to a strong increase
in the minimum pulse duration, which diverges when the an-
harmonicity α crosses zero (“anharmonicity barrier”). Above
the barrier, the operation time scales with a weak power law
∼(EJ/EC)1/2.
At the same time, the inverse charge dis-
persion determining the dephasing time due to charge noise
increases exponentially in (EJ/EC)1/2.
mation for the eigenenergies [see Appendix C for details]:
Em ≃−EJ +
p
8ECEJ

m + 1
2

−EC
12 (6m2 + 6m + 3),
(2.11)
where ωp = √8ECEJ/ℏis also known as the Josephson
plasma frequency. A comparison of this approximation
to the numerically exact result is shown in Fig. 4(b).
The resulting asymptotic expressions for the absolute and
relative anharmonicity are
α ≃−EC,
αr ≃−(8EJ/EC)−1/2,
(2.12)
depicted in Figs. 5(a) and (b) [33].
With these relations and assuming that the transition
frequency has a value of ω01/2π ≈10 GHz typical for
experiments [34], we can estimate the optimal EJ/EC
range. The resulting absolute anharmonicity is given by
α = ℏω01αr. From the frequency spread of a transform-
limited pulse, we can estimate the corresponding mini-
mum pulse duration to be τp ∼|ω01αr|−1. For coherent
control of the system, the pulse duration must remain
small compared to T1 and T2.
If the total dephasing
times for the transmon were of the order of a few hun-
dreds of nanoseconds as in recent experiments on CPBs
[34], reasonable pulse durations would be in the range
of several tens of nanoseconds. It is interesting to note
that signiﬁcantly shorter microwave pulses are diﬃcult to
achieve, so that the large anharmonicity in CPBs cannot
actually be exploited fully. Using a typical pulse length
of 10 ns, we require a minimum anharmonicity of
αmin
r
 ∼(τp ω01)−1 ∼(10 ns×2π×10 GHz)−1 = 1/200π.
(2.13)
Employing Eq. (2.12), we ﬁnd that the energy ratio
should satisfy 20 ≲EJ/EC ≪5 × 104, opening up a
large range with exponentially decreased sensitivity to
charge noise and yet suﬃciently large anharmonicity for
qubit operations. In other words, the transmon regime
is reached without paying any serious penalty, and pulse
generation techniques common for CPB qubits can di-
rectly be transferred to the transmon qubit. This is fur-
ther illustrated in Fig. 5(c), where the inverse charge dis-
persion (determining T2 due to charge noise, see Section
V) and the minimum pulse duration τp are plotted. As
discussed in detail in Section V below, dephasing times
for the transmon are expected to be signiﬁcantly larger as
compared to CPBs. With the projected dephasing times
of the order of 20 µs (most likely limited by critical cur-
rent noise), pulse durations much longer then 10 ns could
be used, making accessible even larger EJ/EC values and
greater charge noise insensitivity.
We emphasize that our considerations regarding τp
provide a rough and simple order-of-magnitude estimate
for the practical EJ/EC range. A more detailed analysis
will also have to take into account exact pulse durations
and shapes [35, 36].
D.
Comparison: transmon and phase qubit
There exist some remarkable similarities between the
transmon and typical phase qubits:
both operate at
EJ/EC ≫1 (transmon: ∼102, phase qubit: ∼104
[12, 17]), so that their relevant energy scale is given to a
good approximation by the plasma oscillation frequency,
and both are well protected against charge noise. Given
these similarities and based on the phase-number uncer-
tainty [37], one might wonder whether the transmon is in
fact more closely related to the phase qubit than to the
CPB. We now show that this is not the case.
Structurally, the Hamiltonians of the CPB and the
transmon are identical, see Eq. (2.1).
For both the
CPB and the transmon the number operator counting
the charge transferred across the junction is well-deﬁned
and the phase is compact, i.e. the phase is restricted
to the interval 0 ≤ϕ < 2π.
Increasing the parame-
ter EJ/EC smoothly maps the CPB into the transmon.
By contrast, in the case of a phase qubit there is a dc
connection between the two sides of the Josephson junc-
tion permitting a current (or equivalently ﬂux) bias, and
making the states with phases ϕ and ϕ + 2π physically
distinct. This topological diﬀerence makes it impossible
to establish a continuous mapping between the transmon
and the phase qubit via adiabatic changes of EJ/EC.
We emphasize that the relationship between transmon
and Cooper pair box does not imply that the eigenstates
