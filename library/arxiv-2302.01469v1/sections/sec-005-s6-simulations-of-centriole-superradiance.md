---
doc_id: arxiv-2302.01469v1
doc_title: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures"
section_id: sec-005-s6-simulations-of-centriole-superradiance
section_title: "S6 Simulations of centriole superradiance"
section_number: null
pages: 38-42
source_pdf: 2302.01469v1.pdf
source_sha256: 5be0952970fb1840
toc_source: outline
doc_brief: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures — 10 sections: Front matter; Simulations and Quantum Yield Meas; Discussion"
---
Simulations of centriole superradiance
Dynamic organization of the MT network is coordinated in vertebrate cells from the centrosome
(76), which is comprised of two perpendicular centrioles (77) in most eukaryotes. The centriole
(Fig. 1c) is one of the largest (protein-based) structures of the cell, exhibiting a cartwheel-like
arrangement of microtubules that can be as large as 250 nm in diameter and up to 500 nm in
length in vertebrates (77). It is a pinwheel-shaped, barrel-like organelle that coordinates cellular
orientation and division processes.
We modeled a prototype centriole of increasing length as an array of nine microtubule
triplets, where each simulated microtubule was generated from the structure of tubulin PDB
entry 1JFF (74) following past work (32). We numerically solved the spectrum of each centri-
olar Trp arrangement to predict the enhancement factors max(Γj/γ) shown in the top panel of
Fig. S5. We found the maximum superradiant enhancement increased with growing length until
saturating at max(Γj/γ) ≈4000, in the realistic length scale of vertebrate centrioles. This large
superradiant enhancement is identiﬁed with a state in the lowest band of excitonic eigenstates
of the Hamiltonian of Eq. 5, as displayed in the center panel of Fig. S5 for a 320-nm centriole
Trp architecture, where the variation in the energies spans about E0 ± 100 cm−1.
We developed an analytical approximation for the quantum state with the largest value of
Γ (i.e., the most superradiant) state of each centriole, modeled as a weighted superposition of
the most superradiant states of a set of 104 nm (13-spiral) microtubule segments, using the
expression
|φcent
0
⟩∝
N
X
n
M
X
m
cm,n |φseg
m,n⟩,
(13)
where |φcent
0
⟩is the bi-orthogonally normalized (52) estimate of the most superradiant centriole
state, M = 27 is the number of microtubules comprising a centriole, and N is the number
of 104-nm microtubule segments comprising the length of the centriole (e.g., N = 2 for a
38
Figure S5: Prediction of superradiant states in the centriole and the robustness of super-
radiance to on-site disorder in centriolar tryptophan architectures. Top panel shows red
superradiance data points max(Γj/γ) calculated from numerical diagonalization of the radia-
tive Hamiltonian in Eq. 6 for a model centriole Trp architecture, approximated by the curve
f cent
1JFF(ℓ) =
λnD
ℓ0 [2nD tanh(ℓ/2nSℓ0) −1], where ℓdenotes the centriole length along its lon-
gitudinal axis (in nm), ℓ0 = 8 nm denotes the longitudinal length of a single tubulin spiral,
λ = 280 nm is the excitation wavelength, nD = 8 is the number of Trp transition dipoles (1La)
per tubulin dimer, and nS = 13 is the number of dimers per tubulin spiral. Blue stars represent
the approximate predicted values for the brightest state given by Eq. 13. The top panel inset
shows the centriole cross-section as point dipoles representing the Trp transition states. Center
panel shows the spectrum of a 320 nm-long centriole containing 112320 Trp dipoles, plotted
on linear and semi-log (inset) scales. Bottom panel shows superradiance data points with static
disorder for model centrioles of lengths {ℓ}. The bottom panel inset shows the spectrum for
a 256 nm-long centriole containing 89856 Trp dipoles at W = 200 cm−1 (i.e., commensurate
with kBT at a temperature T ≈288 K).
39
208 nm-long centriole). The indices m, n thus designate the locations of each segment state
|φseg
m,n⟩, in effect deﬁning the 27N microtubule segments making up the centriole. The real-
valued coefﬁcients are deﬁned as
cm,n = sin
 π n
N + 1

sin
 2 π ⌈m/3⌉
9
!
,
(14)
where ⌈x⌉denotes the ceiling function (i.e., the nearest integer larger than x). Although inexact,
this approach allowed us to validate our ﬁt with an estimate of the complex expectation value of
the approximate superradiant state at a computational cost of O(n2) numerical operations rather
than the usual O(n3) required to perform the full matrix diagonalization of the Hamiltonian in
Eq. 6.
To account for the inﬂuence of structural disorder, we carried out additional centriole sim-
ulations, introducing variability into the values of Trp peak excitation energies to test the en-
semble’s robustness to static disorder (Fig. S5, right panel). We considered disorder in the
on-site energy of each Trp transition dipole using a random uniform distribution of energies
within the range given by E0 ± W/2 for each emitter, introducing W as the disorder parame-
ter. The right panel of Fig. S5 shows the scaling of the normalized superradiant enhancement
max[Γ(W)]/ max[Γ(0)] for Γ(W) = {Γj(W)} as a function of on-site disorder W. The nor-
malization factor 1/ max[Γ(0)] is introduced to allow the direct comparison of enhancements
of centrioles of varying length ℓ. As one can see from the bottom panel of Fig. S5, as the
centriole length increases, a larger value of disorder strength is required to degrade the super-
radiant enhancement by the same amount. This demonstrates that the Trp network can exhibit
cooperative robustness to disorder with increasing network size. The disorder parameter used
to obtain the inset in the right panel of Fig. S5 was W = 200 cm−1, which corresponds to the
Boltzmann energy kBT at approximately 288 K, revealing that order-of-magnitude max(Γj/γ)
enhancements are plausible at physiological temperatures.
40
a)
b)
c)
d)
e)
f)
Figure S6: Neuronal microtubule bundles are predicted to exhibit exceptionally bright
states that saturate in superradiant scaling as they approach micron lengths.
Pan-
els a)-e) show linear-linear scale plots of superradiance data max(Γ/γ) for model ax-
ons (MT bundles in hexagonal honeycomb arrangement) of increasing length compris-
ing NMT ∈{7,19,37,61,91} MTs, in that order.
In each panel a)-e), the main ﬁgure
shows the exact max(Γj/γ) in colored points, approximated by the curve f axon
1JFF(ℓ, NMT) =
nD(NMT/N0)1/d[(λnD/ℓ0) tanh(ℓ/2nSℓ0) −nS], where ℓis the axon length (in nm) and NMT
gives the number of MTs it contains. N0 = 7 is the number of MTs in the smallest hexagonal
bundle, ℓ0 = 8 nm is the length along the longitudinal axis of a single MT spiral, λ = 280 nm is
the excitation wavelength, nD = 8 is the number of Trp 1La transition dipoles per tubulin dimer
shown in Fig. 1a, nS = 13 is the number of tubulin dimers per MT spiral shown in Fig. 1b, and
d = 3 is the spatial dimension. The axon cross-section is shown inset in the upper left of each
panel a)-e), and the complex spectrum (Γ/γ vs. E −E0) for the longest exactly-solved axon
Trp architecture in the lower right of each panel. Panel f) summarizes plots of the superradiance
data max(Γj/γ) and extrapolates to larger length scales using the analytical function above.
The legend of panel f) reﬂects the color scheme exhibited across panels a)-e). Red, orange,
yellow, green, and blue solid curves reﬂect ﬁts for NMT = 7, 19, 37, 61, and 91, respectively,
whereas violet, grey, and black curves predict data for axonal MT bundles with NMT = 127,
169, and 217, respectively.
41
