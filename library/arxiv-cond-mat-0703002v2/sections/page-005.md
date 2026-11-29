---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-005
section_title: "Page 5"
section_number: null
pages: 5-5
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 4: (Color online) Comparison of numerically exact and
asymptotic expressions for the charge dispersion and energy
levels. (a) Charge dispersion |ǫm| as a function of the ratio
EJ/EC for the lowest four levels. The solid curves depict the
exact results using Mathieu characteristic values, the dashed
curves represent the asymptotic expansion, Eq. (2.5).
The
right vertical scale gives the charge dispersion in MHz for
a transition frequency of 7 GHz. (b) Energy level diﬀerence
E0m = Em −E0 at ng = 1/2 as a function of the EJ/EC
ratio. Solid curves show the exact results; dashed lines are
based on the asymptotic expression (2.11). The vertical scale
on the right-hand side gives the transition frequencies from
the ground state to level m in GHz, assuming a charging
energy of EC/h = 0.35 GHz. All numerical data are obtained
for ng = 1/2.
the vector potential in quantum mechanics leading to the
Aharonov-Bohm eﬀect.
The comparison between the exact result for the charge
dispersion and the asymptotic expansion is depicted in
Fig. 4(a). The requirements on the largeness of EJ/EC
are seen to become stricter for increasing level index. For
the transmon, we will mainly focus on the lowest two
levels, for which Eq. (2.5) constitutes a very good ap-
proximation when EJ/EC ≥20.
Asymptotically, the
diﬀerential charge dispersion ∂E01/∂ng is dominated by
the contribution from the ﬁrst excited level, so that from
Eqs. (2.3) and (2.5) we have
∂E01
∂ng
≈π ǫ1 sin(2πng)
(2.8)
As a result, the maxima of |∂E01/∂ng| for EJ/EC =
20, 50, and 100 are 7.3×10−2EC, 1.5×10−4EC, and 8.9×
10−8EC respectively. These values should be contrasted
with typical values of conventional CPBs operating in the
limit of EJ/EC ≲1 at the sweet spot ng = 1/2. In that
case, the charge dispersion relation can be approximated
by
E01 =
q
[4EC(2ng −1)]2 + E2
J.
(2.9)
At the sweet spot, the system is only sensitive to second-
order noise, related to the curvature ∂2E01/∂n2
g of the
charge dispersion. This is given by (8EC)2/EJ, which
for EJ/EC = 1 and 0.1 leads to a curvature of 64EC
and 640EC, respectively. A comparison of these numbers
demonstrates the remarkable robustness of the transmon
to charge noise. In Section V, we will return to this point
and translate our results into an estimate for the charge-
noise induced dephasing time. As we will see, the trans-
mon’s dephasing time due to charge noise is exponentially
increased in the parameter EJ/EC. Another consequence
of the drastically reduced charge sensitivity is that mea-
surements of the island charge, see e.g. [28, 29], can-
not be employed to discriminate the qubit states. Even
more, Eq. (2.3) implies that all higher derivatives of the
eigenenergies with respect to oﬀset charge become expo-
nentially small. Thus, more general concepts such as the
quantum capacitance Cq ∼∂E2
i /∂n2
g [30], which works
well at the CPB sweet spot, will fail. This simply reﬂects
the fact that the inability of charge noise to “measure”
the qubit state and hence dephase it also means that a
charge-based qubit readout becomes impossible. Instead,
we propose a dispersive readout via the cavity which we
discuss in Section III B.
C.
Anharmonicity of the transmon
The impressive gain in charge-noise insensitivity by in-
creasing EJ/EC has to be paid by a loss in anharmonic-
ity.
Suﬃcient anharmonicity is required to reduce the
many-level system to a qubit, which ultimately sets a
lower bound on the duration of control pulses. In the
following we show that, in contrast to the charge disper-
sion, the anharmonicity only decreases with a weak power
law. Therefore, we can ﬁnd an EJ/EC range with sig-
niﬁcantly improved charge-noise insensitivity compared
to the CPB as well as a suﬃciently large anharmonicity.
We deﬁne the absolute and relative anharmonicity by
α ≡E12 −E01,
αr ≡α/E01.
(2.10)
Combining Eqs. (2.2) and (2.10), one concludes that the
relative anharmonicity only depends on the eﬀective oﬀ-
set charge and the energy ratio EJ/EC. In the following,
we investigate the anharmonicity evaluated at the charge-
degeneracy point ng = 1/2, so that we can track the full
crossover from the regular CPB regime (operating at the
sweet spot) to the transmon regime [31]. As shown in
Fig. 5(a), αr then scales as 9(EJ/EC)−1 in the small-
EJ/EC limit. For EJ/EC ≈9, it changes sign, indicat-
ing that for larger energy ratios the transition energy E12
becomes smaller than E01. The relative anharmonicity
exhibits a shallow local minimum around EJ/EC ≈17.5
and asymptotically approaches zero for EJ/EC →∞.
The scaling in this limit can be understood in terms of
perturbation theory in (EJ/EC)−1 ≪1 [32]. Expanding
the cosine in Eq. (2.1) around ϕ = 0 up to fourth order,
and treating the resulting quartic term in leading order
perturbation theory, one obtains the following approxi-
