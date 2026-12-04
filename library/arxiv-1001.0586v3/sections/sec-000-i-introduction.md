---
doc_id: arxiv-1001.0586v3
doc_title: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗"
section_id: sec-000-i-introduction
section_title: "I Introduction"
section_number: null
pages: 1-3
source_pdf: arxiv-1001.0586v3.pdf
source_sha256: d04fd8d4f8c696ae
toc_source: outline
doc_brief: "Dense Crystalline Dimer Packings of Regular Tetrahedra Elizabeth R. Chen ∗ — 15 sections: Front matter; I Introduction; II Analytical construction"
---
The problem of the packing of tetrahedra, which has modern-day applications to such
wide-ranging topics as metamaterials with novel optical properties, nanomaterials [1–3], and
virus formation, hails back to the early Greeks [4]. Aristotle, in discussing the assignment
of geometrical ﬁgures to “heavenly bodies”, mistakenly believed that regular tetrahedra
(“pyramids”) tile (Euclidean) space perfectly. Nearly 1800 years later, Johannes M¨ uller
(aka Regiomontanus, 1436-1476) contradicted Aristotle’s claim [5, 6]. 400 years after M¨ uller,
Minkowski showed that the densest lattice packing of any convex body must satisfy certain
constraints [7] and mistakenly argued that the densest lattice packing of tetrahedra (i.e. one
tetrahedron per unit cell) had density φ = 9
38 [8]. In 1900, Hilbert posed the problem of the
densest lattice packing of regular tetrahedra as a special case of the 18th of his famous list
of problems [9]. Gr¨ omer conjectured [10], and Hoylman later proved [11], that the densest
lattice packing of a single tetrahedron is φ = 18
49.
In 1972, Stanislaw Ulam conjectured that spheres would have the lowest maximum pack-
ing density of all convex bodies, including tetrahedra [12]. That density is φsphere = π√
18 =
0.740480... [13]. In 2000, Betke and Henk developed an eﬃcient computer algorithm to
compute the densest lattice packing of any convex body, and applied it to the Archimedean
solids [14]. Conway and Torquato [15] used Betke and Henk’s algorithm to compute the
packing density of tetrahedra derived from the densest lattice packing of icosahedra, and
∗Electronic address: bethchen@umich.edu
†Electronic address: engelmm@umich.edu
‡Electronic address: sglotzer@umich.edu; Department of Materials Science and Engineering, University of
Michigan, Ann Arbor Michigan 48109, USA
arXiv:1001.0586v3  [cond-mat.stat-mech]  25 Jul 2010
also examined other promising packings. All of them packed worse than spheres, with a
maximum packing fraction φ≈ 0.7175. This led them to suggest the tantalizing possibility
that the Ulam conjecture might, in fact, fail for tetrahedra. They further proposed that
tetrahedra might have the lowest packing density of all convex bodies. Motivated by this,
Chaikin and coworkers [16] performed experiments on tetrahedral dice packed in spheri-
cal and cylindrical containers. They reported random packings with densities as high as
0.75± 0.03 [16] and 0.76± 0.02 [17], with the error arising from the rounded dice vertices
and edges [17].
In 2008, Chen proposed a packing of nonamers (nine tetrahedra forming two pentago-
nal dipyramids that share one tetrahedron) arranged in layers, whose density ( φ≈ 0.7786)
clearly exceeded, for the ﬁrst time, the maximum packing density of spheres [18]. Since
Chen’s publication, a ﬂurry of activity has resulted in successively higher and higher pack-
ing densities for tetrahedra. It was soon demonstrated that the nonamer crystal could be
numerically compressed to slightly higher packing densities (φ = 0.7837 [19] and φ = 0.7820
[20]). The ﬁrst disordered (i.e. non-periodic) packing of tetrahedra to exceed the maximum
packing density of spheres was reported by Haji-Akbari et al. [19, 21]; they obtained a
packing density of φ = 0.7858 using Monte Carlo simulation of systems of 8000 tetrahedra
compressed from random initial conditions. Their disordered packing contains a preponder-
ance of pentagonal dipyramids, arranged randomly and thus diﬀerently than in the Chen
structure, along with other motifs such as icosahedra.
Previously, all dense ordered packings proposed for tetrahedra were based on analytical
construction (or numerical compressions thereof). Haji-Akbari et al. showed, using MC
simulations of initially random systems containing up to nearly 22,000 tetrahedra, that at
packing densities φ> 0.5 an equilibrium ﬂuid of hard tetrahedra spontaneously transforms
to a dodecagonal quasicrystal, which can be compressed to φ = 0.8324 [21]. By numerically
constructing and then compressing four unit cells of a periodic quasicrystal approximant
with an 82-tetrahedron unit cell, they obtained a packing density as high as φ = 0.8503.
Motivated by a numerical search, Kallus, Elser and Gravel [22] found a one-parameter
family of dimer cluster packings obtained via an analytical construction with a density of
φ = 100
117 = 0.854700... , exceeding the density of the quasicrystal approximant. Each dimer
cluster contains two face-sharing tetrahedra, and is equivalent to a triangular dipyramid
(or bipyramid). Two dimers comprise a single unit cell. Torquato and Jiao generalized the
analytical construction of Kallus et al. to a two-parameter family of packings, and obtained
an even denser packing with φ = 12250
14319 = 0.855506... [23].
In this paper, we further generalize the Kallus et al. and Torquato-Jiao family of dimer
cluster packings to consider a three-parameter family of packings. We obtain a maximum
packing density ofφ = 4000
4671 = 0.856347... as the optimal solution within the three-parameter
family and show that the Kallus et al. and Torquato-Jiao packings are special cases of our
more general construction. Furthermore, we present numerical compression simulations of
small systems of tetrahedra using standard isobaric Monte Carlo with variable simulation
cell shape. For systems with 4, 8, 12 and 16 tetrahedra with initially random conﬁgurations,
the analytically predicted dimer crystal with φ = 0.856347 is recovered.
