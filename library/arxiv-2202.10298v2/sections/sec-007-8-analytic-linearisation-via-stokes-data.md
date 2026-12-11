---
doc_id: arxiv-2202.10298v2
doc_title: "STOKES PHENOMENA, POISSON–LIE GROUPS AND"
section_id: sec-007-8-analytic-linearisation-via-stokes-data
section_title: "Analytic linearisation via Stokes data"
section_number: 8
pages: 23-25
source_pdf: 2202.10298v2.pdf
source_sha256: dca0d4c435cc5baa
toc_source: outline
doc_brief: "STOKES PHENOMENA, POISSON–LIE GROUPS AND — Let g be a complex semisimple Lie algebra, b± ⊂g a pair of opposite Borel subalgebras, and r ∈b−⊗b+ the corresponding solution of the classical Yang–Baxter"
---
Let G be a complex reductive group, and B± ⊂G a pair of opposite Borel
subgroups intersecting along the maximal torus H. Let g, b±, h be the Lie algebras
of G, B±, and H respectively, Φ ⊂h∗the corresponding root system, and Φ± ⊂Φ
the set of positive and negative roots, so that b± = h L
α∈Φ± gα. Fix an invariant
inner product (·, ·) on g, and let r ∈b+ ⊗b−be the corresponding canonical
24
V. TOLEDANO LAREDO AND X. XU
element (see (2.3)).
Then, (g, r) is a quasitriangular Lie bialgebra, and G and
G∗= B−×H B+ are dual Poisson–Lie groups.
Moreover, the homomorphisms
L, R : G∗→G deﬁned in 1.12 correspond to the ﬁrst and second projection,
respectively.
Let A ∈hreg, and consider the connection
∇= d −
 A
z2 + B
z

dz
Set hR = {t ∈h|α(t) ∈R, α ∈Φ}, and let C = {t ∈h| α(t) > 0, α ∈Φ+} ⊂hR
reg
be the fundamental chamber corresponding to Φ+. Note that the rays ±ιR>0 are
admissible if A ∈hR
reg + ιhR ⊂hreg. Moreover, by 2.6, the Stokes matrices S±
corresponding to r = −ιR>0 lie in B±(A, r) = B∓if A ∈−C + ιhR. Let
S : g →G∗
B →

S−1
+ · e−ιπ[B], S−· eιπ[B]
be the Stokes map deﬁned in 2.9.
Let ν : g∗→g be the identiﬁcation determined by (·, ·), and set ν∨= −ν/2πι.
Theorem. If A ∈−C, the map S ◦ν∨: g∗→G∗is a Poisson map.
Proof. Since S ◦ν∨is complex analytic, it is suﬃcient to prove that its formal
Taylor series at 0 is a Poisson map.
Set µ = −A ∈C, and let J+ = J+(µ) the diﬀerential twist deﬁned in 3.11. By
Theorem 3.12, J+ ∈1 + ℏ
2j+ + ℏ2U⊗2, where j+ −j21
+ = r −r21, and J+ kills the KZ
associator ΦKZ.
Write Ω= Ω0 + P
α∈Φ Ωα, where Ω0 = P
i ti ⊗ti, with {ti}, {ti} dual bases of h
with respect to (·, ·), and Ωα = xα ⊗x−α, with x±α ∈g±α such that (xα, x−α) = 1.
Then, one can show that log J+ is a Lie series in the variables ℏΩ0, ℏΩα. Since
the subspace An = {x ∈U⊗n| ℏx ∈(U′)⊗n} is a Lie algebra for any n ≥1, and
ℏΩ0, ℏΩα ∈A2, it follows that log J+ ∈A2.
Since J+ lies in U′ ⊗U ∩U ⊗U′ by 3.11, we may apply Theorem 7.3 to the pair
(ΦKZ, J+). Let + ∈U ⊗U′/U ⊗U′ = G[[g∗]]+ be the semiclassical limit of J+, and
e+ ∈G[[g∗]]+ the map λ →+(λ)−1 · eν(λ) · +(λ). By Theorem 6.3
e+(λ) = bC−(−ν(λ)/2πι; −µ) · eν(λ) · bC−(−ν(λ)/2πι; −µ)−1
=

bC−(ν∨(λ); A) · e2πιν∨(λ) · bC−(ν∨(λ); A)−1−1
=

bS−(ν∨(λ); A) · e2πι[ν∨(λ)] · bS+(ν∨(λ); A)
−1
=

bS+(ν∨(λ); A)−1 · e−πι[ν∨(λ)]
·

bS−(ν∨(λ); A) · eπι[ν∨(λ)]−1
= L( bS(ν∨(λ); A)) · R( bS(ν∨(λ); A))−1
where the the third equality follows from the monodromy relation (Proposition 2.8),
and the ﬁfth from the deﬁnition of the Stokes map, as well as the assumption that
A ∈−C, so that S±(B; A) ∈N±(A, r) = N∓.
It follows that the composition β−1 ◦e+ is equal to bS ◦ν∨, and is therefore a
Poisson map by Theorem 7.3.
□
STOKES PHENOMENA, POISSON–LIE GROUPS AND QUANTUM GROUPS
