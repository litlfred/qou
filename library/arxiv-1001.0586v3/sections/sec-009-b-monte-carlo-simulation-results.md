---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-009-b-monte-carlo-simulation-results
section_title: "B Monte Carlo simulation results"
section_number: null
pages: 8-11
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
To obtain suﬃcient statistics, M = 400 compression simulations were run for each value
of N (1000 runs for N = 16). Each run involves 7 million Monte Carlo moves per particle
and results in a ﬁnal density φi, i = 1,...,M for a given N. The maximum numerical
density for a given N is ˆφ = max{φi}. The distribution of φi close to ˆφ indicates the ease
with which we can obtain the optimal packing in simulation. For mostN we ﬁnd a clear gap
separating a set of very dense packings from the rest in the sense that the relative density
variation among the very dense packings is signiﬁcantly smaller than the gap between very
dense and less dense packings. In this case, we denote the simulations corresponding to the
very dense packings as successful.
The maximum numerical densities are given in Table I and their corresponding packings
are depicted in Figure 1. As can be seen from the success rates in the Table, the geometrically
constructed optimal packings for N = 1, 2 are obtained very easily and in every simulation.
The N = 3 packing is three-fold symmetric and, as far as we know, has not yet been
reported in the literature. Its optimal density φ = 2
3 can be calculated analytically. The
structures withN = 4, 8, 12, 16 are the dimer packings discussed in section II D. The packing
with N = 5 consists of imperfect pentamers, i.e. four tetrahedra arranged face-to-face to a
central one. N = 6 is a mixture of dimers and single tetrahedra (monomers), and N = 7 is
#Tetra Maximum Density Success Motifs,
N Numerical, ˆφ Analytical, φ Rate Structural Description
1 0.367346 18 /49 100% 1 monomer [11]
2 0.719486 φ2 100% 2 monomers, transitive [22]
3 0.666665 2 /3 21% 3 monomers, three-fold symmetric
4 0.856347 4000 /4671 80% 2 dimers (positive + negative)
5 0.748096 φ5 22% 1 pentamer, asymmetric
6 0.764058 φ6 11% 2 dimers + 2 monomers
7 0.749304 3500 /4671 15% 2× 2 dimers minus 1 monomer
8 0.856347 4000 /4671 44% 2× 2 dimers, identical to N = 4
9 0.766081 — 1 pentagonal dipyramid + 2 dimers
10 0.829282 φ10 2% 2 pentagonal dipyramids
11 0.794604 — 1 nonamer + 2 monomers
12 0.856347 4000 /4671 3% 3× 2 dimers, identical to N = 4
13 0.788728 4% 1 pentagonal dipyramid + 4 dimers
14 0.816834 3% 2 pentagonal dipyramids + 2 dimers
15 0.788693 — Disordered, non-optimal
16 0.856342 4000 /4671 < 1% 4× 2 dimers, identical to N = 4
... ... ...
8× 82 0.850267 Quasicrystal approximant [21]
TABLE I: Maximum numerical densities ˆφ for packings with small cells, obtained with numer-
ical compression via Monte Carlo compression starting from a random conﬁguration. A data
ﬁle with the packings may be downloaded from the internet at [26]. For comparison, the qua-
sicrystal approximant result with N = 8× 82 is included. Details about the analytical results
φ2 = 9/
(
139− 40
√
10
)
, φ5 = 0.74809657... , φ6 = 11228544/
(
97802181− 132043
√
396129
)
, and
φ10 = 29611698560/
(
23657426736 + 4919428689
√
6
)
are given in Appendix D of Ref. [27].
identical to N = 8 with one complete vacancy (missing tetrahedron).
For larger simulation cells crystalline packings are harder to achieve. TheN = 10 packing
consists of two pentagonal dipyramids, perfect in the sense that four of each set of ﬁve
tetrahedra are arranged face-to-face; the ﬁfth tetrahedron is oriented in such a way to
distribute the (obligatory) gap [15] evenly on its two sides. In the cases N = 9, 11, and
15 we found no clear density gap separating very dense packings from less dense packings.
Either the density gap does not exist, or our simulations were not successful in ﬁnding the
optimal packings. The latter must be the case for N = 15, since a dimer packing with a
vacancy can give a density of φ = 3750
4671 = 0.802825... Instead, the compressions became
trapped in disordered conﬁgurations with a network of pentagonal dipyramids, similar to
that found in previous simulations [21]. It is noteworthy that all packings for N≥ 4 achieve
a density φ>φ sphere.
!!"!#$!
!!"!#$!!!"!#%!!!"!#&!
!!"!##!!!"!#’!!!"!(!
!!"!$! !!"!)! !!"!*!
!!"!#! !!"!+! !!"!&!
!!"!#%!
!!"!&!
!!"!’!
FIG. 1: (color online) Dense packings with up to 16 tetrahedra per cell as obtained from Monte
Carlo simulations. The densest dimer packing is observed for N = 4, 8, 12, 16.
IV. CONCLUSIONS
We have found the densest known packing of tetrahedra with densityφ = 4000
4671. This result
was obtained as the optimal solution of a three-parameter family of dimer packings, which is
a generalization of one-parameter and two-parameter families of packings recently reported
with lower maximum densities. Interestingly, the densest packing is not the most symmetric
one. Isobaric Monte Carlo simulations with variable cell shape starting from random initial
conditions recover the same high packing density within 10 −5 for small systems containing
4, 8, 12, and 16 tetrahedra. We also discovered new candidates for densest packings with 3,
5, 6, and 10 tetrahedra per unit cell. The analytical and numerical results combined suggest
that the packing density reported here could be the highest achievable, at least for small N.
The dimer structures are remarkable in the relative simplicity of the 4-tetrahedron unit
cell as compared to the 82-tetrahedron unit cell of the quasicrystal approximant [21], whose
density is only slightly less than that of the densest dimer packing. The dodecagonal qua-
sicrystal is the only ordered phase observed to form from random initial conﬁgurations of
large collections of tetrahedra at moderate densities. It is thus interesting to note that for
some certain values of N, when the small systems do not form the dimer lattice packing,
they instead prefer clusters (motifs) present in the quasicrystal and its approximant, pre-
dominantly pentagonal dipyramids. This suggests that the two types of packings – the dimer
crystal and the quasicrystal/approximant – may compete, raising interesting questions about
the relative stability of the two very diﬀerent structures at ﬁnite pressure. These questions
will be explored in a forthcoming paper.
