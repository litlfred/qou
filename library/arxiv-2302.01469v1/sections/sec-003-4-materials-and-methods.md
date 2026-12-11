---
doc_id: arxiv-2302.01469v1
doc_title: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures"
section_id: sec-003-4-materials-and-methods
section_title: "Materials and Methods"
section_number: 4
pages: 13-36
source_pdf: 2302.01469v1.pdf
source_sha256: 5be0952970fb1840
toc_source: outline
doc_brief: "Ultraviolet superradiance from mega-networks of tryptophan in biological architectures — 10 sections: Front matter; Simulations and Quantum Yield Meas; Discussion"
---
Materials and Methods
Protein Structural Models
We created computer models of these realistic biological geometries using atomic coordinates
of proteins downloaded from the Protein Data Bank (PDB). We extracted the Trp coordinates
(positions and orientations) from each PDB ﬁle to create tables of transition dipole moment
coordinates as in Ref. (32), choosing the well-known 1La peak excitation at 280 nm as our
transition dipole moment of interest (2).
We used the Trp transition dipole coordinates obtained for each structure to deﬁne matrix
elements of the radiative Hamiltonian given in Eq. 5 (see SI and Fig. S8 for further details).
13
The complex eigenvalues of Eq. 6 in the SI contain information on the emission spectra {Ej}
and linewidths {Γj} in the single-excitation limit (32)). We simulated these resonances by
diagonalizing the matrix in Eq. 6 for each Trp arrangement (see SI). These spectra allowed
us to predict optical enhancements due to collective quantum optical interactions in the Trp
networks found in a variety of prototypical cellular structures, organelles, and appendages.
Tubulin (Fig. 1a) was modeled using PDB entry 1JFF, and tubulin dimers were assembled
into a virtual microtubule (Fig. 1b) according to the protocol given in Appendix A of Ref. (32):
aligning the (would-be) outer microtubule surface with the y axis (by rotating it -55.38◦in the
yz plane transverse to the microtubule longitudinal x axis), optimizing the tubulin orientation
(i.e., rotating each dimer 11.7◦around the β-tubulin Trp346 Cδ2 atom in the yz plane and then
translating the dimer 0.3 nm in the z direction), before translating each dimer 11.2 nm in the
y direction, and successively rotating it by multiples of −27.69◦in the yz plane (about the
origin around the x axis) while successively shifting each dimer by multiples of 0.9 nm in the x
direction.
Larger microtubule architectures were built virtually from arrangements of individual mi-
crotubules that were constructed as described above. Microtubule bundles (from model axons
as shown in Fig. 1d and Fig. S6) were prepared in hexagonal arrangements by placing adjacent
microtubules 50 nm apart center-to-center, reﬂecting the mean separation between adjacent tau-
mediated microtubules in experimentally observed neuronal axons (49). The model centriole as
shown in Fig. 1c and Fig. S5 was created from an initial triplet of microtubules centered 100 nm
from the origin along the y axis—with the microtubules in this triplet centered at (x, y, z) co-
ordinates (0, 87, -22.5167), (0, 100, 0), and (0, 113, 22.5167) in nm—before each triplet was
rotated in increments of 40◦around the origin in the yz plane. The idealized (1JFF) model ax-
oneme was constructed as ten pairs of microtubules, with each microtubule pair spaced 26 nm
apart center-to-center. One microtubule pair is centered at the origin, and the remaining nine
14
pairs are spaced evenly (40◦apart) and centered at a distance of 98 nm from the origin as shown
in Fig. S4.
Prediction of Quantum Yield
The ﬂuorescence quantum yield (QY) is the ratio of the number of emitted photons (per time
and volume unit) relative to the number of absorbed ones. Equivalently, the QY can be deﬁned
in terms of the radiative decay rate Γ and the non-radiative decay rate Γnr: QY= Γ/(Γ +
Γnr), where Γnr represents all the physical and chemical processes involved in the interaction
between the chromophore network and the surrounding protein(s) or solvent. Typically we
can write, Γnr = ΓIC + ΓISC + Γreact, where ΓIC is the internal conversion rate constant; ΓISC
is the intersystem crossing rate constant, and Γreact is the rate constant due to quenching or
photochemical reactions.
The effective Hamiltonian ˆHeﬀfrom Eq. 6 in the SI is the starting point for our QY predic-
tions. To consider the effects of non-radiative processes in our model, we replace the diagonal
part of ˆHeﬀwith a new decay rate γ′ = γ+γnr. Here γnr represents the decay rate of a single Trp
due to non-radiative processes. Then, the new eigenvalues of ˆHeﬀare given by E′
j = E′
j −i Γ′
j
where Γ′
j = Γj + Γnr,j. The QY is a dimensionless quantity that takes values between 0 and
1. When Γ ≫Γnr, QY →1, but if the excited state depopulation is dominated by quenching
processes, external conversion, or intersystem crossing, Γnr ≫Γ and QY →0.
For the particular case of the Trp chromophore, the radiative decay rate γ = 0.00273 cm−1
corresponds to a radiative lifetime τ = 1.9 ns (32). At room temperature its quantum yield in
water is estimated to be QY ≈0.13 (31), although in different proteins the Trp QY has been
observed to vary from about one-tenth this value to nearly a factor of three times it (7). Using
Eq. 1 with the replacements Γ →γ and Γnr →γnr allows us to calculate the Trp non-radiative
decay rate in water as γnr ≈0.0183 cm−1.
15
Thermal average. Consider P(t) as the probability that an excitation is found in the chro-
mophore network at time t, while 1 −P(t) would be the probability that the excitation has left
the network. Let us denote as Pk(t) the probability that the chromophore system is decribed by
the eigenstate |ER
k ⟩at time t. Assuming thermal equilibrium, Pk(t) = P(t) exp(−Ek/kBT)/Z.
Here kB = 0.695 cm−1 K−1 stands for the Boltzmann constant, T is the temperature, and
Z = PN
j=1 exp(−Ej/kBT) is the partition function.
Due to the non-Hermitian nature of ˆHeﬀ, the probability P(t) = PN
k=1 Pk(t) at thermal equi-
librium is not conserved ( ˙P(t)̸ = 0). Instead it satisﬁes the following master equation, ˙P(t) =
−⟨Γ⟩thP(t), where the thermal average for the decay rate is given by ⟨Γ⟩th = PN
j=1 Γj exp(−Ej/kBT)/Z.
Because γj for each Trp is assumed equal to all others, and our model neglects the formation of
additional non-radiative channels with increasing Trp network size, we consider ⟨Γnr⟩th →γnr
and arrive at the following deﬁnition for the QY at thermal equilibrium:
⟨QY⟩th =
⟨Γ⟩th
⟨Γ⟩th + ⟨Γnr⟩th
.
(2)
Measurement of Quantum Yield
Steady-state ﬂuorescence spectroscopy was performed with a Shimadzu RF-5301PC spectroﬂu-
orophotometer. Conventional absorption spectra were taken with a Shimadzu UV-3600 UV-Vis
spectrophotometer. For the measurements we used UV-grade glass cuvettes with a pathlength
of 1 cm.
Samples. Tubulin protein in the form of α −β tubulin heterodimers and pre-formed mi-
crotubules (taxol-stabilized and lyophilized) extracted from porcine brain were purchased from
Cytoskeleton, Inc. The microtubules exhibit an average length of 2 µm. For tubulin and trypto-
phan (Sigma-Aldrich) solutions we used a self-prepared BRB80 buffer (80 mM PIPES pH 6.9,
2 mM MgCl2, and 0.5 mM EGTA, pH 6.9). Microtubules were stabilized in solution by adding
20 µM taxol (Cytoskeleton, Inc.) to the BRB80 buffer. The proteins are delivered as powders in
16
1 mg vials (TuD) and 0.5 mg vials (MTs). However, the vials contain a bit more than 1 mg and
0.5 mg, respectively, according to the manufacturer. Moreover, around 5 mg of sucrose plus
1 mg Ficoll is added to the vials. Hence, it was not possible for us to prepare solutions with
exact concentrations. We used ∼0.33 mg/ml tubulin protein and microtubules for steady-state
spectroscopy. Tyrosine was measured in ultrapure water solution and cysteine in 1 mM HCl.
The absorption background by the solvents was subtracted.
Absorption and emission spectra. Steady-state absorption and emission spectra of micro-
tubules (MTs), tubulin protein (α−β tubulin heterodimers, TuD) and tryptophan (Trp) in phys-
iological BRB80 buffer are shown in Figs. S1 and S3. They reveal a ﬁrst absorption band with
a maximum around 280 nm for all three systems. The MTs solution exhibits a strong scatter-
ing background (Fig. S3d), which needed to be subtracted. Assuming Rayleigh-like scattering
(∝λ−4), we ﬁtted the background from 307 to 800 nm. The extrapolated curve for wavelengths
λ < 307 nm was subtracted from the raw spectrum. The corrected spectrum agrees qualitatively
well with the TuD spectrum for wavelengths above ∼270 nm. The upper limit for the MT quan-
tum yield is determined from the corrected spectrum (by subtracting the ﬁt, resulting in a lower
sample absorbance as in Eq. 3), and the lower limit for the MT quantum yield is determined
from the raw data without correction.
The normalized ﬂuorescence spectra upon excitation at 280 nm show that Trp ﬂuorescence
has its maximum at 355 nm, while for TuD and MTs the absorption-emission Stokes shifts
are signiﬁcantly smaller than for Trp, and almost identical for both (ﬂuorescence maxima at
∼327 nm). We attribute it to a reduced chromophore-solvent interaction due to the protein
environment. The full-width half-maximum (FWHM) intensity values of TuD and MTs are
experimentally identical (∼5.5·103 cm−1) and are broader than for Trp (4.9·103 cm−1).
TuD consist of 8 Trp, 35 tyrosine (Tyr), and 20 or 21 cysteine amino acids that can form up to
10 cystine (Cys) residues linked in pairs by disulﬁde bonds, even though most of these are too far
17
apart to form such a bridge. In order to roughly estimate the molar absorption coefﬁcient of the
protein at ∼280 nm, we simulated the absorption spectrum of TuD by adding the contributions
of the Trp (5.6·103 M−1 cm−1, 49% contribution), Tyr (1.3·103 M−1 cm−1, 50% contribution),
and Cys residues (125 M−1 cm−1, 1% contribution), i.e., the number of the respective residues
multiplied with their respective molar absorption coefﬁcients at ∼280 nm (50). This yields a
molar absorption coefﬁcient of tubulin of 92·103 M−1 cm−1. The reconstructed spectrum is
in good agreement with the experimental one down to 270 nm (see Fig. S3c). However, the
experimental spectrum is slightly broadened, probably by inhomogeneous contributions. The
other amino acids from the protein’s backbone have negligible contributions (≪1%) to the
molar absorption coefﬁcient in this range. The deviations below 270 nm are presumably due to
contributions of the more than 800 remaining amino acids of the protein backbone including,
e.g., phenylalanine (43 residues) or alanine (80 residues).
Among these amino acids, Trp and Tyr exhibit the strongest ﬂuorescence quantum yields
(Trp 13% and Tyr 14% in H2O (30)). The ﬂuorescence maximum of TuD is blueshifted by
2.2·103 cm−1 with respect to Trp and redshifted by 2.9·103 cm−1 with respect to Tyr (see
Fig. S3b). Hence, reconstruction of the TuD ﬂuorescence spectrum by adding the spectra of
the two components, even with optimized weights, fails.
Observation of ﬂuorescence quantum yields. Fluorescence quantum yields (QYs) were de-
termined according to the standard reference formula (30),
QYs = (Fsarn2
s)/(Frasn2
r) QYr.
(3)
The subscripts s and r represent the examined sample and the reference, respectively. F is
the integrated ﬂuorescence area, and n is the refractive index of the respective solution. The
absorption factors a are determined by a = 1−10−A, with A the optical density at the absorption
wavelength of the absorption band. The QY of Trp in H2O (∼13%) was used as reference (31,
18
51). We adjusted the concentrations of the samples to approximately equal optical densities
in the absorption maxima of the various samples. In order to minimize statistical errors, the
spectra of ﬁve freshly prepared solutions for each sample were averaged.
The QY of Trp in the BRB80 buffer (12.4 ± 1.1%) does not deviate signiﬁcantly from its
value in H2O. Tubulin exhibits a QY of 6.8 ± 0.4%, which is reduced with respect to Trp. This
indicates the contribution of other chromophores to the absorption band on the one hand and
the dominant Trp ﬂuorescence on the other hand. Lacking knowledge of the exact contribution
of scattering to the optical density of the MTs solution at 280 nm, we can only give a range or
average for the quantum yield of MTs. By subtracting the extrapolated ﬁt from the raw data, we
estimate 12.0 ± 1.0% as an upper limit of the MT QY. Its lower limit is given by employing the
MT absorption without any corrections of scattering and yields 10.3 ± 0.8%.
In order to determine the QY generated by the Trp residues in the TuD and in MTs, we
weighted the absorption spectrum by its contribution from Trp, which is 49% at 280 nm. There-
fore, the QY for TuD grows to 10.6 ± 0.6% and for MTs we get 19.5 ± 2.8% for its upper limit
and 15.7 ± 1.3% for its lower limit (Table 1 of the main text and Table S2). TuD still exhibits a
reduced QY with respect to Trp, but the MT QY from Trp is clearly enhanced.
In order to minimize error due to overlapping absorption by other residues, we also evalu-
ated the QY at 295 nm (instead of the absorption maximum at 280 nm) excitation, where the
absorption of amino acids other than Trp is negligible. The values are also given in Table S2,
and they conﬁrm the trends obtained for 280 nm excitation.
References and Notes
1. I. Cervenka, L. Z. Agudelo, J. L. Ruas, Science 357, eaaf9794 (2017).
2. S. Schenkl, F. van Mourik, G. van der Zwan, S. Haacke, M. Chergui, Science 309, 917
19
(2005).
3. J. Leonard, et al., Proceedings of the National Academy of Sciences 106, 7718 (2009).
4. J. R. Tusell, P. R. Callis, Journal of Physical Chemistry B 116, 2586 (2012).
5. X. Li, et al., Nature Communications 11, 4316 (2020).
6. X. Li, et al., Nature Communications 13, 93 (2022).
7. P. R. Callis, T. Liu, Journal of Physical Chemistry B 108, 4248 (2004).
8. C. Consani, G. Aub¨ock, F. v. Mourik, M. Chergui, Science 339, 1586 (2013).
9. W. Lu, J. Kim, W. Qiu, D. Zhong, Chemical Physics Letters 388, 120 (2004).
10. J. Xu, et al., Journal of Physical Chemistry B 119, 4230 (2015).
11. J. T. Vivian, P. R. Callis, Biophysical Journal 80, 2093 (2001).
12. C.-P. Pan, P. L. Mui˜no, M. D. Barkley, P. R. Callis, Journal of Physical Chemistry B 115,
3245 (2011).
13. K. K. Khan, et al., European Journal of Biochemistry 244, 361 (1997).
14. C. Lin, D. Top, C. C. Manahan, M. W. Young, B. R. Crane, Proceedings of the National
Academy of Sciences 115, 3822 (2018).
15. G. Lee, et al., Science Advances 7, eabe4334 (2021).
16. T. G. Zaremba, T. R. LeBon, D. B. Millar, R. M. Smejkal, R. J. Hawley, Biochemistry 23,
1073 (1984).
20
17. Y. A. Krasylenko, A. I. Yemets, Y. B. Blume, Plant Signaling and Behavior 8, e24031
(2013).
18. G. Albrecht-Buehler, Cell 12, 333 (1977).
19. G. Albrecht-Buehler, Proceedings of the National Academy of Sciences 89, 8288 (1992).
20. G. Albrecht-Buehler, Cell Motility and the Cytoskeleton 27, 262 (1994).
21. G. Albrecht-Buehler, Experimental Cell Research 236, 43 (1997).
22. R. J. Usselman, et al., Scientiﬁc Reports 6, 38543 (2016).
23. M. Cifra, P. Posp´ıˇsil, Journal of Photochemistry and Photobiology B: Biology 139, 2
(2014).
24. F. Zapata, et al., Journal of Photochemistry and Photobiology B: Biology 216, 112141
(2021).
25. T. I. Quickenden, R. N. Tilbury, Journal of Photochemistry and Photobiology B: Biology
8, 169 (1991).
26. R. N. Tilbury, T. I. Quickenden, Luminescence 7, 245 (1992).
27. P. Kurian, T. Obisesan, T. J. Craddock, Journal of Photochemistry and Photobiology B:
Biology 175, 109 (2017).
28. F. C. Spano, S. Mukamel, Journal of Chemical Physics 91, 683 (1989).
29. F. C. Spano, J. R. Kuklinski, S. Mukamel, Journal of Chemical Physics 94, 7534 (1991).
30. J. R. Lakowicz, Principles of Fluorescence Spectroscopy (Springer, 2006).
31. R. F. Chen, Analytical Letters 1, 35 (1967).
21
32. G. Celardo, M. Angeli, T. Craddock, P. Kurian, New Journal of Physics 21, 023005 (2019).
33. F. C. Spano, S. Mukamel, Journal of Chemical Physics 91, 683 (1989).
34. G. L. Celardo, G. G. Giusteri, F. Borgonovi, Physical Review B 90, 075113 (2014).
35. G. L. Celardo, P. Poli, L. Lussardi, F. Borgonovi, Physical Review B 90, 085142 (2014).
36. N. C. Ch´avez, F. Mattiotti, J. M´endez-Berm´udez, F. Borgonovi, G. L. Celardo, European
Physical Journal B 92, 1 (2019).
37. E. Faraji, et al., hal.archives-ouvertes.fr/hal-03679348 (2022).
38. I. Nardecchia, et al., Physical Review X 8, 031061 (2018).
39. Z. Zhang, G. S. Agarwal, M. O. Scully, Physical Review Letters 122, 158101 (2019).
40. K. Azizi, M. Gori, U. Morzan, A. Hassanali, P. Kurian, arXiv:2210.14912 (2022).
41. P. Solano, P. Barberis-Blostein, F. K. Fatemi, L. A. Orozco, S. L. Rolston, Nature Commu-
nications 8, 1 (2017).
42. J.-H. Kim, S. Aghaeimeibodi, C. J. Richardson, R. P. Leavitt, E. Waks, Nano Letters 18,
4734 (2018).
43. P. Solano, et al., Advances In Atomic, Molecular, and Optical Physics (Elsevier, 2017),
vol. 66, pp. 439–505.
44. D. Wu, et al., Nature 484, 214 (2012).
45. A. P. Kalra, et al., arXiv:2208.10628 (2022).
46. A. Ilina, et al., Proceedings of the National Academy of Sciences 119, e2212343119 (2022).
Publisher: Proceedings of the National Academy of Sciences.
22
47. M. Chergui, Proceedings of the National Academy of Sciences 119, e2216527119 (2022).
48. M. ´A. Oliva, et al., International Journal of Molecular Sciences 23, 3448 (2022).
49. J. Chen, Y. Kanai, N. Cowan, N. Hirokawa, Nature 360, 674 (1992).
50. C. N. Pace, F. Vajdos, L. Fee, G. Grimsley, T. Gray, Protein Science 4, 2411 (1995).
51. A. M. Brouwer, Pure and Applied Chemistry 83, 2213 (2011).
52. N. Moiseyev, Non-Hermitian Quantum Mechanics (Cambridge University Press, 2011).
53. R. H. Dicke, Physical Review 93, 99 (1954).
54. S. De Boer, D. A. Wiersma, Chemical Physics Letters 165, 45 (1990).
55. H. Fidder, J. Knoester, D. A. Wiersma, Chemical Physics Letters 171, 529 (1990).
56. M. O. Ara´ujo, I. Kreˇsi´c, R. Kaiser, W. Guerin, Physical Review Letters 117, 073002 (2016).
57. C. Bradac, et al., Nature Communications 8, 1 (2017).
58. T. Brandes, Physics Reports 408, 315 (2005).
59. M. Scheibner, et al., Nature Physics 3, 106 (2007).
60. G. Rain`o, et al., Nature 563, 671 (2018).
61. J. P. Philbin, et al., arXiv:2104.06452 (2021).
62. I. Cherniukh, et al., Nature 593, 535 (2021).
63. G. Findik, et al., Nature Photonics 15, 676 (2021).
64. M. O. Scully, A. A. Svidzinsky, Science 325, 1510 (2009).
23
65. M. Gull`ı, et al., New Journal of Physics 21, 013019 (2019).
66. E. Akkermans, A. Gero, R. Kaiser, Physical Review Letters 101, 103602 (2008).
67. J. Grad, G. Hernandez, S. Mukamel, Physical Review A 37, 3835 (1988).
68. L. H. Fornander, B. Feng, T. Beke-Somfai, B. Nord´en, Journal of Physical Chemistry B
118, 9247 (2014).
69. B. Valeur, G. Weber, Photochemistry and Photobiology 25, 441 (1977).
70. P. R. Callis, Methods in Enzymology 278, 113 (1997).
71. J. R. Lombardi, Journal of Physical Chemistry A 103, 6335 (1999).
72. T. Renger, R. A. Marcus, Journal of Chemical Physics 116, 9997 (2002).
73. T. Ishikawa, Cold Spring Harbor Perspectives in Biology 9, a028076 (2017).
74. J. L¨owe, H. Li, K. Downing, E. Nogales, Journal of Molecular Biology 313, 1045 (2001).
75. M. Ma, et al., Cell 179, 909 (2019).
76. E. A. Nigg, T. Stearns, Nature Cell Biology 13, 1154 (2011).
77. M. Winey, E. O’Toole, Philosophical Transactions of the Royal Society B: Biological Sci-
ences 369, 20130457 (2014).
78. P. W. Baas, A. N. Rao, A. J. Matamoros, L. Leo, Cytoskeleton 73, 442 (2016).
79. A. Prokop, Journal of Cell Biology 219 (2020).
80. The project was supported by The Guy Foundation Family Trust. This research used re-
sources of the Argonne Leadership Computing Facility, which is a DOE Ofﬁce of Science
24
User Facility supported under Contract DE-AC02-06CH11357. This research used molec-
ular graphics and analyses performed with UCSF Chimera, developed by the Resource for
Biocomputing, Visualization, and Informatics at the University of California, San Francisco,
with support from NIH P41-GM103311. We would also like to acknowledge insightful dis-
cussions with Patrik Callis.
25
Supplementary Material
S1
Non-Hermitian Open Quantum Systems
Table S1: Evolution of Hermitian vs non-Hermitian systems
Hermitian case
non-Hermitian case
• Schr¨odinger equation
i d
dt|ψ(t)⟩= ˆH|ψ(t)⟩
( ˆH† = ˆH)
i d
dt|ψ(t)⟩= ˆHeﬀ|ψ(t)⟩
( ˆH†
eﬀ̸ = ˆHeﬀ)
ˆHeﬀ= ˆH0 −i
2 ˆΓ
( ˆH†
0 = ˆH0 and ˆΓ is a real and symmetric matrix)
• Evolution operator
|ψ(t)⟩= ˆU(t)|ψ(0)⟩
|ψ(t)⟩= ˆU(t)|ψ(0)⟩
with the unitary ˆU(t) = exp(−i ˆHt) i.e. ˆU ˆU † = ˆU † ˆU = 1
with the non-unitary ˆU(t) = exp(−i ˆHeﬀt) i.e. ˆU ˆU† = ˆU† ˆU = 1e−Γt
• Inner product
⟨ψ(t)|ψ(t)⟩= 1
⟨ψ(t)|ψ(t)⟩= P
m CR
m CL
me−Γmt
⟨ψ(t)| = ⟨ψ(0)| ˆU † = ⟨ψ(0)|ei ˆHt
⟨ψ(t)| = ⟨ψ(0)| ˆU†(t)
with CR
m = ⟨ψ(0)|ER
m ⟩and CL
m = ⟨EL
m|ψ(0)⟩
• Evolution of an ensemble ˆϱ
ˆϱ(t) = ˆU(t)ˆϱ(0) ˆU †(t)
ˆϱ(t) = ˆU(t)ˆϱ(0) ˆU†(t)
with ˆϱ(0) = P
α wα |ψ(0)⟩⟨ψ(0)| and P
α wα = 1
with ˆϱ(0) = P
α wα |ψ(0)⟩⟨ψ(0)| and P
α wα = 1
properties: ∀t , (i) tr(ˆϱ) = 1, (ii) ˆϱ† = ˆϱ and (iii) ˆϱ > 0
properties: for t̸ = 0, (i) tr(ˆϱ)̸ = 1, (ii) ˆϱ† = ˆϱ and (iii) ˆϱ > 0
• Liouville equation
d
dt ˆϱ(t) = −i[ ˆH, ˆϱ]
d
dt ˆϱ(t) = −i[ ˆH0, ˆϱ] −i
2(ˆΓˆϱ + ˆϱˆΓ)
The dynamics of the chromophore network are governed by the time-dependent Schr¨odinger
equation
d|ψ(t)⟩
dt
= −i
¯h
ˆHeﬀ|ψ(t)⟩,
(4)
which results in a non-unitary evolution given the non-Hermitian nature of the Hamiltonian
ˆHeﬀfrom Eq. 6 in the SI. If we denote as {|ER
j ⟩} the right eigenvectors of ˆHeﬀ, ˆHeﬀ|ER
j ⟩=
Ej|ER
j ⟩with the complex eigenvalue Ej = Ej −iΓj/2. As the set of right eigenvectors form an
orthonormal basis for the Hilbert space, then the state of the system for t > 0 can be written
as a linear combination of those states: |ψ(t)⟩= P
j CL
j e−iEjt/¯h|ER
j ⟩, where CL
j = ⟨EL
j |ψ(0)⟩,
26
Figure S1: Absorption and ﬂuorescence spectra for tryptophan (Trp), tubulin dimers
(TuD), and microtubules (MT) in aqueous solution. Comparison between experimental data
(purple dots) and numerical estimates (solid curves). Two line shapes, Lorentzian (blue) and
Gaussian (yellow), are considered for the numerical estimates. The homogeneous broadening
is introduced by the parameter σ.
|ψ(0)⟩is the initial state, and ⟨EL
j | is the left eigenvector corresponding to |ER
j ⟩. Since the
Hamiltonian is symmetric, the left eigenvectors ⟨EL
j | are deﬁned as the transpose of the right
eigenvectors |ER
j ⟩.
Since the standard inner product used in Hermitian systems, where ⟨ψ(t)| is precisely de-
ﬁned as the conjugate transpose of the respective |ψ(t)⟩, is not applicable here, it is neces-
sary to introduce an alternative deﬁnition, commonly known as the Euclidean inner product
(or sometimes the “c-product” (52)). The time evolution of the initial ⟨ψ0| is then given by
⟨ψ(t)| = P
j⟨EL
j |CR
j eiE∗
j t, with CR
j = ⟨ψ0|ER
j ⟩such that ⟨ψ(t)|ψ(t)⟩= P
j CR
j CL
j e−Γjt. This
deﬁnition allow us to calculate the time average of any observable we wish to study. In Table S1
of the SI we list some of the main differences between Hermitian and non-Hermitian systems.
27
sample
abs
max
(nm)
ﬂuo
max
(nm)
FWHM ﬂuo
@
280
nm
(×103 cm−1)
FWHM ﬂuo
@
295
nm
(×103 cm−1)
QY-Trp
@
280
nm
(%)
QY-Trp
@
295
nm
(%)
microtubules (MT)
277±0.5
327±0.5
5.5 ± 0.1
5.4 ± 0.1
17.6∗± 2.1
14.7∗± 1.6
tubulin dimers (TuD)
277±0.5
328±0.5
5.6 ± 0.1
5.6 ± 0.1
10.6 ± 0.6
10.9 ± 1.3
tryptophan (Trp)
278±0.5
355±0.5
4.9 ± 0.1
5.0 ± 0.1
12.4 ± 1.1
11.4 ± 1.1
Table S2: Steady-state spectroscopy data from tryptophan networks in protein architec-
tures. Summary of experimental measurements obtained from steady-state spectroscopy of
tryptophan, tubulin dimers, and microtubules in BRB80 aqueous buffer solution (see Fig. S1
for complete spectra). Abbreviations: Absorption maximum (abs max), ﬂuorescence maximum
(ﬂuo max), ﬂuorescence quantum yield for Trp contributions at 280 nm (QY-Trp @ 280 nm),
ﬂuorescence quantum yield at 295 nm (QY-Trp @ 295 nm), and ﬂuorescence bandwidths at full-
width half-maximum for excitation at 280 nm (FWHM ﬂuo @ 280 nm) and 295 nm (FWHM
ﬂuo @ 295 nm), respectively. Fluorescence QY is determined from excitation either at 280
nm, where contributions from other amino acids have been subtracted, or at 295 nm, where
only tryptophan absorbs and the contributions from other residues can be neglected. Note the
statistically signiﬁcant increases in the QY from tubulin to microtubules, in qualitative agree-
ment with Fig. 2a and consistent with what one would expect in the presence of superradiance.
The ∗indicates an average of upper and lower limit values for microtubules, which have been
corrected for the scattering background.
28
S2
Superradiance phenomena and model of tryptophan quan-
tum optical networks
It is well known in quantum optics that organized networks of quantum two-level systems
can exhibit a phenomenon called superradiance, also known as superﬂuorescence. In 1954,
Dicke (53) predicted this behavior, which involves a collection of identical light emitters spon-
taneously emitting intense coherent radiation. Since then, superradiance has been observed
in various physical systems such as molecular aggregates (54, 55), cold atoms (56), diamond
nanocrystals (57), semiconductor quantum dot ensembles (58, 59), and more recently in both
nanocrystal superlattices (60–62) and hybrid perovskite thin ﬁlms (63).
Typically, the probability density that a single excited chromophore emits a photon is expo-
nentially distributed and is characterized by a decay rate γ. If there are N emitters, all in the
excited state, superradiance theory predicts cooperative emission with ∼N 2 times higher peak
intensity than that of a single emitter. If the incident radiation is so weak that only one excita-
tion is present, single-excitation superradiance (64) can result. The hallmark of this cooperative
quantum effect, where a single excitation is coherently shared by N emitters, is a decay rate
that scales proportionally with Nγ.
The analysis of the coupling of the tryptophan network with the electromagnetic ﬁeld in
the single-excitation limit can be effectively made with a radiative Hamiltonian widely used in
quantum optics, which allows treatment of systems whose size is much larger than the absorbed
wavelength (64). Superradiant states can assist photon absorption at speciﬁc frequencies and
enhance excitation transfer to or along other aggregates due to supertransfer processes (32,65).
Moreover, the presence of superradiant (short-lived, bright) states always comes together with
the presence of subradiant (long-lived, dark) states, which can be used to store the absorbed
excitation energy.
29
The tryptophan (Trp) networks we consider are modeled as an ensemble of N two-level
systems, each characterized by a transition dipole (⃗µn). The interaction of a network of two-
level systems with the electromagnetic ﬁeld is described by the effective Hamiltonian (28,29,66)
ˆHeﬀ= ˆH0 + ˆ∆−i
2
ˆΓ ,
(5)
where ˆH0 represents the sum of the excitation energies of each Trp chromophore, and ˆ∆and
−i ˆΓ/2 represent the coupling matrices between chromophores induced by interaction with the
electromagnetic ﬁeld. The non-Hermiticity in the term i ˆΓ/2 arises from the fact that the pho-
toexcitation can be lost to the ﬁeld leading to non-unitary evolution (i.e., spontaneous emission).
The effective Hamiltonian in Eq. 5 has been widely used to model light-matter interactions
in the limit of a single excitation, which is reasonable given the biological milieu of ultraweak
photon emissions. We consider the primary contribution to the spectra due to the collective
interactions between all pairs of Trp choromophores contained in these aggregates (32), such
that ˆHeﬀmay be expanded as
ˆHeﬀ=
N
X
n=1

¯hω0 −iγ
2

|n⟩⟨n| +
N
X
m, n=1;m̸=n

Ωmn −iΥmn
2

|m⟩⟨n| ,
(6)
where E0 = ¯hω0 is the excitation energy and γ = 4µ2k3
0/3 is the spontaneous emission rate of
the Trp transition dipole moment µ = |⃗µ|. The angular wavenumber is k0 = 2π/λ, where λ is
the wavelength of the incident light required to bring the Trp chromophore from the ground state
to the excited state. Matrix elements Ωmn and Υmn represent the couplings between the N enu-
merated Trp transition dipoles in the network, induced by interaction with the electromagnetic
ﬁeld (32,67):
Ωm,n
= 3γ
4
n
−[ˆµm · ˆµn −(ˆµm · ˆrmn)(ˆµn · ˆrmn)] cos(k0rmn)
k0rmn
+
[ˆµm · ˆµn
−3(ˆµm · ˆrmn)(ˆµn · ˆrmn)]
h sin(k0rmn)
(k0rmn)2 + cos(k0rmn)
(k0rmn)3
io
(7)
30
Υm,n
= 3γ
2
n
[ˆµm · ˆµn −(ˆµm · ˆrmn)(ˆµn · ˆrmn)] sin(k0rmn)
k0rmn
+
[ˆµm · ˆµn
−3(ˆµm · ˆrmn)(ˆµn · ˆrmn)]
h cos(k0rmn)
(k0rmn)2 −sin(k0rmn)
(k0rmn)3
io
.
(8)
Here ˆµm =⃗µm/µm is the unit dipole moment of the mth Trp, and ˆrmn = (⃗rn −⃗rm)/rmn, where
rmn = |⃗rn −⃗rm| stands for the distance between the mth and nth Trps.
The eigenvalues of the complex symmetric matrix in Eq. 6 can be decomposed into real and
imaginary parts, which respectively designate the excitation energies {Ej} and decay rates {Γj}
of the ﬂuorescent ensemble the matrix describes. Unlike Hermitian operators used to represent
systems of bound states, Eq. 6 describes a set of scattering resonances. The values for the
physical parameters considered in our analysis are (32):
• λ = 280 nm (E0 = 35714 cm−1) as the Trp peak excitation wavelength (energy),
• k0 = 2πE0 = 2.24 × 10−3 ˚A−1 as the angular wavenumber,
• µ = 6 Debye as the strength of the transition dipole between the ground state and the ﬁrst
excited state, with µ2 ≈181224 ˚A
3 cm−1 (for the conversion, see (32) and for further
information on transition dipole states, see below), and
• γ = 4µ2k3
0/3 = 2.73 × 10−3 cm−1, where γ/¯h is the radiative decay rate of a single Trp
molecule, corresponding to the radiative lifetime τ ≈1.9 ns (for the conversion, see (32)).
Microtubule structures are comprised mainly of the tubulin dimer (Fig. 1), which gives the
structures their characteristic spiral-cylindrical shape. Formed from a pair of subunits denoted
α and β, tubulin proteins house a diversity of chromophores, such as tryptophan, tyrosine,
and phenylalanine residues. The internal structure of these chromophores, in the form of their
aromatic moieties, confer upon them quantum optical properties such as their well-characterized
transition dipole moments. Thus, these chromophores can be considered like small two- or
31
three-level systems that absorb light of a certain wavelength and emit it, generally at a different
wavelength.
When ordered networks of these chromophores interact with the electromagnetic ﬁeld, their
transition dipoles may synchronize coherently to give rise to superradiance. To characterize this
behavior in protein systems as large as the functional axonemes (Fig. S4), centrioles (Fig. S5),
and neuronal microtubule bundles (Fig. S6) described in this work, appropriate simpliﬁcation
of the quantum degrees of freedom must be performed. First, our model only includes tryp-
tophan (Trp) chromophores in each protein structure, because its primary electronic transition
dipole moment is considerably larger than that of all other amino acids. Second, assuming
that the intensity of the incident light is sufﬁciently weak, we only consider the limit of the
single-excitation manifold. Third, we do not consider any higher electronic transition dipole
moments nor the vibronic transitions (0-1, 0-2, etc.) of Trp, for reasons described in the next
section. This allows us to describe the interaction between the chromophore network and the
electromagnetic ﬁeld by means of the non-Hermitian effective Hamiltonian in Eq. 6, similar
to the tight-binding Hamiltonians typically used in solid-state physics and for photosynthetic
light-harvesting complexes (65).
S3
Clariﬁcation between the 1La and 1Lb transition dipoles
The 1La and 1Lb transition dipoles of cyclic aromatics take their nomenclature from the geo-
metric orientation of the dipole moments with respect to the aromatic plane, where the dipole
vectors representing the transitions are centered in the plane such that the 1La vector overlaps
with the atoms, whereas the 1Lb vector overlaps with the bonds (Fig. S2). While this geometric
deﬁnition of 1La and 1Lb is unambiguous in more benzene-like aromatics such as tyrosine (Tyr)
and phenylalanine (Phe), the meaning is obscured in indoles such as tryptophan (Trp) where the
orthogonal (perpendicular) dipole moments 1La and 1Lb are angled so that neither one clearly
32
corresponds to a respective “atom” or “bond” axis.
Figure S2:
Panel A shows protein backbone and Tyr amino acid residue, alongside panel B
showing chemical structure formula of Tyr residue with directions of 1La and 1Lb transition
dipole moments. Reproduced from (68).
To avoid confusion associated with the aforementioned geometrical ambiguity in Trp, we
consider two orthogonal excited states of tryptophan that consist of a larger transition dipole
moment that is about twice the strength of the associated smaller one. For the purpose of
modeling absorption, we concern ourselves with the 0–0 (purely electronic) transitions rather
than the vibronic ones: The 0–0 transition of the larger transition dipole occurs at ∼300 nm
(according to Valeur and Weber (69)), and the 0–0 transition of the smaller one occurs at ∼290
nm. One should take notice from Valeur and Weber (69) in their Figure 6 that the size of the
1Lb peak is about half that of the 1La value at that wavelength (∼290 nm), suggesting that the
1Lb transition dipole strength is about half that of 1La (70,71).
Use of the terms 1La and 1Lb to describe these transitions in Trp persists in the literature,
despite the ambiguity of the subscripts in Trp. To clarify this, we may generally consider the
1La electronic transition to be more broadened than the 1Lb transition in polar solvents be-
cause of the larger 1La transition dipole moment that induces a lowering of the 1La energy (71).
To include vibronic transitions (0–1, 0–2, etc.), the 1La spectrum will have portions that are
both lower and higher in energy than that of the 1Lb spectrum because of this signiﬁcant line-
broadening effect.
33
On a related note, it is necessary to distinguish the transition spectra of isolated indole
from the spectra of the Trp residue itself. For example, Callis [Figure 6 in Ref. (70)] validated
calculations for indole 1La and 1Lb spectra in a polar solvent matrix, by comparing these data
to results from Valeur and Weber (69)—but only after re-scaling and translating his calculated
values to account for the spectral differences between Trp and indole proper. Thus, Figures
5 and 6 from Valeur and Weber (69) provide actual representations of tryptophan spectra; in
particular, the 0–0 transition of 1La (not the peak) is red-shifted with respect to that of 1Lb.
S4
Absorption and emission spectra
The absorption spectrum indicates the amount of incident electromagnetic radiation absorbed
by the chromophores in the network, between a range of energies or frequencies. Following the
work of Renger and Marcus (72), we can deﬁne the linear absorption spectrum as the real part of
a Fourier-Laplace transform of the dipole-dipole correlation function, which can be expressed
as a function of the energy as
A(E) = A
X
j
ΓjDj(E)
(9)
where Γj is the decay rate corresponding to the jth eigenstate of the ˆHeﬀ, Dj(E) is known as
the lineshape function, and A is a normalization factor. Under the assumption of Markovian
behavior, there is insufﬁcient time for the excitation of vibrational quanta, and a Lorentzian
lineshape function centered at Ej is obtained:
Dj(E) =
σ
(E −Ej)2 + σ2 .
(10)
On the other hand, in the strong coupling regime a Gaussian lineshape is expected:
Dj(E) = exp[−(E −Ej)2/2σ2].
(11)
The parameter σ measured in units of cm−1 is associated with the homogeneous broadening of
the on-site chromophore energies. These analytical lineshapes are compared with experimental
34
Figure S3: Steady-state absorption and ﬂuorescence spectra of whole proteins and recon-
struction from primary constituents in aqueous solution. a) Normalized ﬂuorescence spectra
(dash-dotted) of MTs (blue), TuD (green) and Trp (orange). Absorption spectra (solid) are nor-
malized to the peak absorption maxima. All spectra are corrected by subtracting background
due to solvent absorption scattering. b) Normalized ﬂuorescence spectra of TuD (solid green)
and its primary ﬂuorescent constituents Trp (dash-dotted orange) and Tyr (dash-dotted violet).
c) Reconstruction of the molar absorption coefﬁcient at 280 nm of TuD (solid black) by adding
different contributions of Trp (8 residues, dash-dotted orange), Tyr (35 residues, dash-dotted
violet) and Cys (10 residues, dash-dotted brown). The measured absorption spectrum of TuD
from a) is added for comparison (solid green). d) Fit of the scattering background of the MTs
solution according to a Rayleigh-like model ∝λ−4 (green dashed). The MTs mean spectrum
(blue) was used for determination of the lower limit of the QY, and the background-subtracted
spectrum MTs-ﬁt (black dashed) was used for the upper limit of the QY. The mean tubulin
spectrum (red) is plotted for comparison.
35
steady-state absorption and ﬂuorescence spectra for Trp, tubulin dimers, and microtubules in
Fig. S1. Additional details on the experimental steady-state spectra are catalogued in Table S2
and in Fig. S3.
Conversely, the ﬂuorescence spectrum indicates the amount of electromagnetic radiation
emitted by the chromophores in the network. The expression for the ﬂuorescence emission
intensity is obtained by multiplying each lineshape by the corresponding Boltzmann factor
I(E) = A′ X
j
e−Ej/kBT
Z
ΓjDj(E),
(12)
where the partition function Z = P
l exp[−(El)/kBT], and A′ is a distinct normalization factor.
Here the temperature T is measured in Kelvin (K), and kB is Boltzmann’s constant.
Table S3: Synopsis of superradiant and subradiant features of tryptophan networks (of size N)
in biological structures, where τj = (2πc Γj)−1 and MT = microtubule. (Analytical ﬁts for
superradiance have been used for the ﬁrst two entries, hence subradiance data is not available.)
Protein Structure,
Length in nm
max(Γj)
Nγ
τsuper (ps)
min
 Γj
γ
!
τsub (s)
91-MT Axon, 320 (ﬁt)
0.012
0.428
N/A
N/A
61-MT Axon, 320 (ﬁt)
0.016
0.479
N/A
N/A
Centriole, 400
0.028
0.495
4.6 × 10−8
0.042
61-MT Axon, 224
0.020
0.547
3.6 × 10−10
5.4
37-MT Axon, 320
0.026
0.602
2.3 × 10−10
8.5
91-MT Axon, 152
0.017
0.636
2.6 × 10−10
7.5
Axoneme (1JFF), 320
0.031
0.754
2.8 × 10−10
6.9
19-MT Axon, 320
0.032
0.769
9.9 × 10−10
2.0
7-MT Axon, 640
0.039
0.856
1.4 × 10−10
13.9
7-MT Axon, 320
0.071
0.941
2.8 × 10−9
0.69
Axoneme (6U42), 320
0.010
2.64
1.0 × 10−8
0.19
1 Microtubule, 320
0.119
3.93
7.8 × 10−8
0.025
