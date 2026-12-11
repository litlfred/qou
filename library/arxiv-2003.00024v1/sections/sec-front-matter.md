---
doc_id: arxiv-2003.00024v1
doc_title: "New material platform for superconducting transmon qubits with coherence times exceeding 0.3 milliseconds"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-8
source_pdf: 2003.00024v1.pdf
source_sha256: c213effe738e7b95
toc_source: outline
doc_brief: "New material platform for superconducting transmon qubits with coherence times exceeding 0.3 milliseconds — 21 sections: Front matter; Supplemental Information; Fabrication procedure"
---
New material platform for superconducting transmon
qubits with coherence times exceeding 0.3
milliseconds
Alex P. M. Place1∗, Lila V. H. Rodgers1∗, Pranav Mundada1,
Basil M. Smitham1, Mattias Fitzpatrick1, Zhaoqi Leng2,
Anjali Premkumar1, Jacob Bryon1, Sara Sussman2,
Guangming Cheng3, Trisha Madhavan1, Harshvardhan K. Babla1,
Berthold J¨ack2, Andr´as Gyenis1, Nan Yao3,
Robert J. Cava4, Nathalie P. de Leon1, Andrew A. Houck1†
1Department of Electrical Engineering, Princeton University, Princeton, NJ 08544, USA.
2Department of Physics, Princeton University, Princeton, NJ 08544, USA.
3Princeton Institute for Science and Technology of Materials,
Princeton University, Princeton, NJ 08544, USA.
4Department of Chemistry, Princeton University, Princeton, NJ 08544, USA.
∗These authors contributed equally to this work.
†To whom correspondence should be addressed; E-mail: aahouck@princeton.edu.
The superconducting transmon qubit is a leading platform for quantum com-
puting and quantum science. Building large, useful quantum systems based
on transmon qubits will require signiﬁcant improvements in qubit relaxation
and coherence times, which are orders of magnitude shorter than limits im-
posed by bulk properties of the constituent materials. This indicates that re-
laxation likely originates from uncontrolled surfaces, interfaces, and contam-
inants. Previous efforts to improve qubit lifetimes have focused primarily on
1
arXiv:2003.00024v1  [quant-ph]  28 Feb 2020
designs that minimize contributions from surfaces. However, signiﬁcant im-
provements in the lifetime of two-dimensional transmon qubits have remained
elusive for several years. Here, we fabricate two-dimensional transmon qubits
that have both lifetimes and coherence times with dynamical decoupling ex-
ceeding 0.3 milliseconds by replacing niobium with tantalum in the device. We
have observed increased lifetimes for seventeen devices, indicating that these
material improvements are robust, paving the way for higher gate ﬁdelities in
multi-qubit processors.
Steady progress in improving gate ﬁdelities for superconducting qubits over the last two
decades has enabled key demonstrations of quantum algorithms (1–3), quantum error correc-
tion (4–6), and quantum supremacy (7). These demonstrations have relied on either improving
coherence through microwave engineering to avoid losses associated with surfaces and inter-
faces (8–10) and to minimize the effects of thermal noise and quasiparticles (11–14), or by
realizing fast gates using tunable coupling (15, 16). By contrast, little progress has been made
in addressing the microscopic source of loss and noise in the constituent materials. Speciﬁcally,
the lifetime (T1) of the two-dimensional (2D) transmon qubit has not reliably improved beyond
100 µs since 2012 (17,18), and to date the longest published T1 is 114 µs (19), consistent with
other recent literature reports (20–22).
The lifetimes of current 2D transmons are believed to be limited by microwave dielectric
losses (23–25). However, the expected loss tangent of the bulk constituent materials should
allow for signiﬁcantly longer lifetimes. For example, high-purity bulk sapphire has a loss tan-
gent less than 10−9 (26,27), which would enable T1 to exceed 30 ms. This suggests that losses
are dominated instead by uncontrolled defects at surfaces and interfaces, or by material con-
taminants. Here we demonstrate that a signiﬁcant improvement over the state of the art in
2D transmon qubits can be achieved by using tantalum as the superconductor in the capacitor
2
and microwave resonators, replacing the more commonly used niobium. We hypothesize that
the complicated stoichiometry of oxides at the niobium surface (28,29) leads to additional mi-
crowave loss, and that the insulating oxide of tantalum (30, 31) reduces microwave loss in the
device. We observe a time-averaged T1 exceeding 0.3 ms in our best device and an average T1
of 0.23 ms averaged across all devices, a signiﬁcant improvement over the state of the art.
To fabricate qubits (32), we deposit tantalum on sapphire substrates by sputtering while
heating the substrate to around 500◦C to ensure growth of the α phase (33, 34). We then use
photolithography and a wet chemical etch to deﬁne the capacitor and resonator of the device,
followed by electron beam lithography and electron beam evaporation of aluminum and alu-
minum oxide to form Josephson junctions (Fig. 1A). Between most key steps of the fabrication
process, we use solvent and piranha cleaning to reduce contamination introduced during fab-
rication. The transmon is capacitively coupled to a lithographically-deﬁned cavity (Fig. 1B),
allowing us to dispersively measure the state of the qubit (35). To determine T1, we excite the
qubit with a π-pulse and measure its decay over time at a temperature between 9 and 20 mK. In
our best device, we measure a peak T1 of 0.36 ± 0.01 ms (Fig. 1C). We verify that the deposited
tantalum ﬁlm is in the BCC α phase by measuring resistance as a function of temperature. The
observed superconducting critical temperature (Tc) is around 4.3 K, which is consistent with the
intended phase (Fig. 1D) rather than the tetragonal β phase which has a Tc below 1K (36,37).
We observe reproducible, robust enhancement of T1 across all devices fabricated with this
process. The lifetime of a given qubit ﬂuctuates over time, with a standard deviation of around
7% of the mean (Fig. 2A). Results for eight devices are presented in Fig. 2B, with the time-
averaged T1 ranging from 0.15 ms to 0.30 ms, and an average T1 of 0.23 ms across all devices,
qualitatively exceeding the T1 of prior 2D transmon devices. The time-averaged coherence
time, T2,Echo, in our best device is 0.20 ± 0.03 ms (a trace is shown in Fig. 2C). We can extend
the coherence time using a Carr-Purcell-Meiboom-Gill (CPMG) pulse sequence (38) (Fig. 2D),
3
and we achieve a time-averaged T2,CPMG of 0.38 ± 0.11 ms in our best device (Fig. 2A). The
spectral noise density extracted from dynamical decoupling measurements is consistent with
1/f noise (Fig. S12).
In addition to the eight qubits presented in Fig. 2, we present data on a total of 23 transmon
qubits that were fabricated using different geometries, materials and fabrication processes in
the supplementary text (Table S1). We note that switching from niobium to tantalum alone
increased the average T1 for a Purcell-ﬁltered qubit to 150 µs (Device 2a), already a signiﬁcant
improvement over the best published 2D transmon lifetime. To study the impact of heating the
substrate during deposition, we made a device from niobium sputtered at 500◦C (Device Nb2).
This resulted in a T1 of 79 ± 1 µs, an improvement over our previous niobium devices, but
not comparable to tantalum-based devices. This indicates that thermal cleaning of the substrate
may play a role in enhancing T1, but does not completely explain our improved coherence.
Iterative improvements to processing, including the use of wet etching to pattern the tan-
talum layer and the introduction of additional cleaning steps, further improved qubit lifetimes
to the levels reported in Fig. 2 (Devices 11-18). Speciﬁcally, a piranha cleaning process (32)
was introduced to clean particulates and contaminants from the substrate surface. Removal of
particulates can be veriﬁed using atomic force microscopy (AFM), and the signal due to adven-
titious carbon measured by x-ray photoelectron spectroscopy (XPS) is attenuated after cleaning.
In addition, we ﬁnd that the introduction of an optimized wet etch process to pattern the tan-
talum resulted in improved edge morphology compared with reactive ion etching. Of the ten
devices measured prior to the optimized wet etch, none had a T1 in excess of 200 µs; of the eight
patterned with the optimized wet etch and fabricated with our substrate cleaning procedure, six
had a T1 greater than 200 µs. We speculate that metal residue and poor edge morphology may
limit qubit lifetimes (32).
Because the crystal structure of thin tantalum ﬁlms sensitively depends on deposition param-
4
eters (33,36), we present detailed characterization of the deposited tantalum ﬁlms. Microscopy
and spectroscopy of the deposited tantalum conﬁrms the BCC structure of the ﬁlm and re-
veals that it is highly oriented. Scanning transmission electron microscopy (STEM) of a ﬁlm
cross section reveals a columnar structure, with the growth direction oriented along the [110]
axis (Fig. 3A). We conﬁrm that the ﬁlms are oriented over a larger area using x-ray diffrac-
tion (XRD) measurements (32). Atomic-resolution STEM reveals that the individual columnar
grains are single-crystal, with the front growth face perpendicular to either the ⟨100⟩or ⟨111⟩
directions (Fig. 3B). The different orientations result from the underlying three-fold symmetry
of the sapphire c-plane surface (39). A top-down plane view cross-sectional STEM shows that
the grains range in size from around 5 to 50 nm (Fig. 3C). Elemental analysis using energy
dispersive spectroscopy (EDS) shows that there is no oxide growth between the grains, and the
image contrast observed in Fig. 3C arises from diffraction contrast due to interfacial defects at
grain boundaries (32).
We also study properties of the native tantalum oxide in our devices using photoelectron
spectroscopy to probe large areas and electron microscopy to directly image the oxide layer in
a small cross section. XPS shows a set of four peaks with binding energy between 20 and 30
eV, assigned to the Ta 4f core ionization. The two lower binding energy peaks are spin-orbit
split peaks associated with Ta metal, while the two higher binding energy peaks are consistent
with Ta2O5 (Fig. 3D) (40,41). The small peaks at higher binding energies likely correspond to
5p photoelectron emission from the metal and oxide (42). The relative intensity of the Ta and
Ta2O5 peaks indicates that the oxide is approximately 2 nm thick, given an inelastic mean free
path of electrons in tantalum of 2 nm at 1480 eV (43). This is consistent with measurements
of the oxide thickness using angle-resolved XPS (32,43). High-resolution STEM also veriﬁes
that there is a 2-3 nm thick amorphous layer at the surface of the ﬁlm (32). We observe that
the apparent oxide thickness and composition are similar across different depositions and are
5
robust to processing steps, including lithography and piranha etching (32).
We directly image the interface between the sapphire surface and the sputtered tantalum
using integrated differential phase contrast imaging (iDPC) under STEM (Fig. 3E). The inter-
face shows an atomically sharp boundary with clear evidence of epitaxial growth, in which the
tantalum atomic layer is directly grown on top of the oxygen atomic layer in the sapphire. The
interfacial dislocations likely result from the 12.6% lattice mismatch between the [¯112] axis of
tantalum and the [11¯20] axis of sapphire (32), as well as atomic layer steps in the sapphire that
are evident in the STEM image.
We have demonstrated that tantalum 2D transmon qubits exhibit longer T1 and T2 than
the previous state of the art with remarkable consistency. Building on these relatively simple
materials improvements, there are several areas of future exploration. First, T2,Echo is shorter
than T1 for all tantalum devices measured. Combining our devices with recent improvements
in shielding (44) and ﬁltering (45) will allow us to explore the microscopic mechanisms for
decoherence. Additionally, ongoing work includes more systematic characterization of the ef-
fects of speciﬁc material properties on microwave losses. In particular, we are exploring the
impact of tantalum grain size, oxide thickness, and heteroepitaxial growth interface quality on
T1 and T2. Furthermore, it has been well-established that multi-qubit devices suffer from sig-
niﬁcant variation between qubits (21), as well as variation over time in the same qubit (46).
An interesting question is how particular material choices quantitatively affect these variations,
and whether judicious material choice can narrow the distribution of device properties. Finally,
although we have observed a large improvement over niobium-based devices, we note that sev-
eral groups employ all-aluminum qubits (8, 22). We plan to explore the role of contamination
and interfaces in the coherence of all-aluminum qubits, as well as the possibility of fabricating
all-tantalum qubits.
More broadly, our results demonstrate that systematic materials improvements are a pow-
6
erful approach for rapid progress in improving quantum devices. We have recently employed
similar targeted materials techniques to improve spin coherence of shallow nitrogen vacancy
centers in diamond (47), and we note that many other quantum platforms are also limited by
noise and loss at surfaces and interfaces, including trapped ions (48,49), shallow donors (50,51),
and semiconductor quantum dots (52). Our general approach may allow for directed, rational
improvements in these broad classes of systems as well.
Acknowledgements
This work was supported by the Army Research Ofﬁce (HIPS W911NF1910016), the National
Science Foundation (MRSEC DMR-1420541 and RAISE DMR-1839199), and the Air Force
Ofﬁce of Scientiﬁc Research (FA9550-18-1-0334). A.P.M.P. and L.V.H.R. were supported by
the National Defense Science and Engineering Graduate Fellowship. M.F. was supported by
an appointment to the Intelligence Community Postdoctoral Research Fellowship Program at
Princeton University by the Oak Ridge Institute for Science and Education (ORISE) through an
interagency agreement between the U.S. Department of Energy and the Ofﬁce of the Director
of National Intelligence (ODNI). A.P. acknowledges support from the National Science Foun-
dation Graduate Research Fellowship Program. B.J. acknowledges support from a postdoctoral
fellowship through the Alexander-von-Humboldt foundation. We thank Paul Cole, Eric Mills,
Roman Akhmechet, Bert Harrop, and Joe Palmer for useful discussions relating to fabrication.
We also acknowledge help from Daniel Gregory, John Schrieber, and Austin Ferrenti regard-
ing materials characterization. We thank Jeff Thompson for helpful discussions. Devices were
fabricated in the Princeton University Micro/Nano Fabrication Laboratory and the Quantum
Device Nanofabrication Laboratory. Microscopy and analysis relied on Princetons Imaging and
Analysis Center.
7
