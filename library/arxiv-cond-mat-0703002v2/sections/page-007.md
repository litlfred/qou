---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-007
section_title: "Page 7"
section_number: null
pages: 7-7
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 6: (Color online) Solutions to the qubit Hamiltonian
(2.1) in the charge basis. Panel (a) shows plots of the prob-
abilities |⟨n | ψm ⟩|2 for the presence of n Cooper pairs when
residing in the transmon eigenstates m = 0 and 1 for three dif-
ferent EJ/EC ratios (ng = 1/2). In the limit EJ/EC ≫1, the
solutions converge to (a discretized version of the) harmonic
oscillator wavefunctions with increasing width. (b) Fluctua-
tions of the number of Cooper pairs n as a function of EJ/EC
for the ﬁrst three transmon levels. Solid lines show numeri-
cal exact results, dashed lines correspond to the asymptotic
solution (2.14). The Cooper pair number in the ground state
(ﬁrst excited state) ﬂuctuates by approximately 1 (2) for an
EJ/EC ratio of 100.
of the transmon are pure charge states.
This is illus-
trated in Fig. 6(a), where the overlap of the transmon
eigenstates with pure charge states is shown.
For in-
creasing EJ/EC, the transmon eigenstates spread over
an increasing number of charge states. However, as de-
rived in Appendix C and depicted in Fig. 6(b), the charge
ﬂuctuations only grow slowly as
p
⟨ˆn2⟩m −⟨ˆn⟩2m ≃

m + 1
2
1/2  EJ
8EC
1/4
,
(2.14)
valid in the large EJ/EC limit.
As an example, for
EJ/EC = 100 the number of Cooper pairs only ﬂuctuates
by approximately 1 and 2 in the ground and ﬁrst excited
state. In conclusion, the transmon is a CPB operated in
the EJ/EC ≫1 regime with charge ﬂuctions of the order
of unity.
E.
Split transmon: The ﬂux degree of freedom and
junction asymmetry
In the previous sections, we have ignored the fact
that the proposed transmon design in fact involves two
Josephson junctions. Strictly speaking, this is only ap-
propriate if the two junctions are identical (i.e. they fea-
ture the same Josephson coupling energy EJ1 = EJ2). In
that case the contributions simply add up and our pre-
vious treatment is valid. However, with current junction
fabrication techniques junction parameters vary and typ-
ically lead to junction asymmetries up to d ≡EJ2−EJ1
EJ1+EJ2 ≃
±10%.
In the following, we discuss the eﬀects of this
asymmetry, which are also known in the context of CPBs;
see e.g. [14].
The case of asymmetric junctions is described by re-
placing the cosine term in the Hamiltonian (2.1) by the
Josephson Hamiltonian
ˆHJ = −EJ1 cos ˆφ1 −EJ2 cos ˆφ2,
(2.15)
where φ1,2 now describe the individual superconducting
phase diﬀerences across the junctions 1 and 2; see e.g.
[27]. The usual argument of ﬂux quantization then leads
to the condition
φ1 −φ2 = 2πn + 2πΦ/Φ0,
(2.16)
with integer n, and Φ, Φ0 = h/2e denoting the magnetic
ﬂux through the SQUID-like ring and the superconduct-
ing ﬂux quantum, respectively.
Deﬁning the eﬀective
phase diﬀerence of the device as ϕ = (φ1 + φ2)/2 and
EJΣ = EJ1 + EJ2, the Josephson Hamiltonian may be
rewritten as
ˆHJ = −EJΣ [cos(πΦ/Φ0) cos ˆϕ + d sin(πΦ/Φ0) sin ˆϕ]
= −EJΣ cos
πΦ
Φ0
 s
1 + d2 tan2
πΦ
Φ0

cos( ˆϕ −ϕ0),
(2.17)
where
the
phase
ϕ0
is
determined
by
tan ϕ0
=
d tan(πΦ/Φ0).
For constant magnetic ﬂux, this phase
can be eliminated by a shift of variables. As a result,
our previous results for the symmetric transmon (d = 0)
translate to the general case by substituting the Joseph-
son energy by
EJ →EJΣ cos
πΦ
Φ0
 s
1 + d2 tan2
πΦ
Φ0

.
(2.18)
Interestingly, for asymmetric junctions the ﬂux depen-
dence of ϕ0 may allow for additional qubit control, not
involving the resonator, by applying ac magnetic ﬁelds.
As with all extra control channels, junction asymmetry
leads to an additional qubit decay channel from ﬂux ﬂuc-
tuations, which we will discuss in Section IV.
III.
CIRCUIT QED FOR THE TRANSMON
In close analogy to the situation of the CPB, embed-
ding the transmon in a superconducting transmission line
resonator opens up the possibility of control and readout
of the qubit state – a scenario that has been termed cir-
cuit QED [19, 34]. We start from the quantum-circuit
Hamiltonian for a transmon attached to a superconduct-
ing transmission line, depicted in Fig. 1(a).
With the
Josephson junctions centered in the transmission line,
