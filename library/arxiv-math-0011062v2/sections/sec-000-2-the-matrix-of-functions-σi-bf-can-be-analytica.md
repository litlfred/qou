---
doc_id: arxiv-math-0011062v2
doc_title: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000"
section_id: sec-000-2-the-matrix-of-functions-σi-bf-can-be-analytica
section_title: "The matrix of functions Σi( bF) can be analytically continued to the ith ‘supersector’"
section_number: 2
pages: 10-11
source_pdf: math-0011062v2.pdf
source_sha256: 72707817a2c78a2d
toc_source: inferred
doc_brief: "arXiv:math/0011062v2 [math.DG] 10 Nov 2000 — 3 sections: Front matter; The matrix of functions Σi( bF) ca; The monodromy (in the usual sense)"
---
d
Secti := Sect (di −π/2, di+1 + π/2) and then Σi( bF) is asymptotic to bF at 0 within d
Secti.
3) If g ∈G{z} is a germ of a convergent gauge transformation and t ∈T then
Σi(g ◦bF ◦t−1) = g ◦Σi( bF) ◦t−1.
The point is that on Secti there are generally many holomorphic isomorphisms between
∇0 and ∇which are asymptotic to bF and one is being chosen in a canonical way; it is
in fact characterised by property 2). The details of the construction of Σi( bF) will not
be needed. There are basically two equivalent ways to deﬁne Σi( bF): algorithmic (start
with some solution and modify it to obtain the canonical one—see [5, 17]), or summation-
theoretic (the series bF is ‘1-summable’ with sum Σi( bF) on the ith sector —see [4, 20, 21];
the singular directions of the summation operator are (contained in) the set of anti-Stokes
directions). The directions which bound the supersectors, where the asymptoticity may
be lost, are often referred to as Stokes directions.
See for example [19, 24] regarding
asymptotic expansions on sectors.
Thus we can immediately construct many fundamental solutions of ∇:
Deﬁnition 15. The canonical fundamental solution of ∇on Secti is
Φi := Σi( bF)zδ(B)eQ
where (by convention) the branch of log(z) chosen on Sect0 is extended to the other sectors
in a negative sense.
The Stokes matrices are essentially the transition matrices between the canonical funda-
mental solution Φ0 on Sect0 and Φl on the opposite sector Sectl, when they are continued
along the two possible paths in the punctured disk joining these sectors. (In fact these two
Stokes matrices encode all the possible transition matrices between any of the canonical
bases of solutions, although this may not be clear from the deﬁnition below—see [5, 7].)
Some work is required to get these Stokes matrices to be in U+, U−however, and the
standard method is as follows:
Deﬁnition 16. 1) The permutation matrix P ∈G associated to the choice of Sect0 is
deﬁned by (P)ij = δπ(i)j where π is the permutation of {1, . . . , n} corresponding to the
dominance ordering of {eq1, . . . , eqn} along the direction θ bisecting the sector Sect(d1, dl):
π(i) < π(j)
⇐⇒
eqi/eqj →0 as z →0 along θ.
2) The Stokes matrices (S+, S−) of ∇are the unique matrices such that:
• If Φl is continued in a positive sense to Sect0 then Φl = Φ0 · PS−P −1, and
• If Φ0 is continued in a positive sense to Sectl then Φ0 = Φl · PS+P −1M0, where
M0 := exp(2π√−1δ(B)) ∈T is the formal monodromy of ∇; it is the actual monodromy
of the formal normal form ∇0.
3) The exponent of formal monodromy of ∇is δ(B) and the permuted exponent of formal
monodromy is Λ := P −1δ(B)P ∈t.
STOKES MATRICES AND POISSON LIE GROUPS
11
The crucial fact, motivating the deﬁnition of P, is:
Lemma 17. S+ ∈U+ and S−∈U−.
Proof. Observe θ and −θ are the bisecting directions of the two components of the inter-
section d
Sect0 ∩d
Sectl of the supersectors. (Recall from Theorem 4, for each i, Σi( bF) is
asymptotic to bF at 0 when continued within d
Secti.) Thus zδ(B)eQ(PS−P −1)e−Qz−δ(B) =
Σ0( bF)−1Σl( bF) is asymptotic to 1 within the component of d
Sect0 ∩d
Sectl containing −θ.
The exponentials dominate so we must have (PS−P −1)ij = δij unless eqi−qj →0 as z →0
along −θ. This says, equivalently, that S−∈U−. The argument for S+ is the same once
the change in choice of log(z) is accounted for.
Thus we have now deﬁned the desired map eν : Syst∆(A0) →M(A0) taking the Stokes
matrices and (permuted) exponents of formal monodromy. Part 3) of Theorem 4 implies
that the G∆orbits are contained in the ﬁbres of eν so that eν induces a well-deﬁned map
M(A0) →M(A0).
Theorem 5 (See [5, 3]). The induced map M(A0) →M(A0) is bijective.
Proof. For injectivity, suppose two connections ∇1, ∇2 ∈Syst∆(A0) have the same Stokes
matrices and exponent of formal monodromy δ(B). Let bF1, bF2 be the associated formal
isomorphisms (with the same normal form ∇0) and let φi = Σi( bF2) ◦Σi( bF1)−1 for i = 0
and i = l. φi is a holomorphic solution of the connection Hom(∇1, ∇2) asymptotic to
bF2 ◦bF −1
1
at 0 in d
Secti. Since the Stokes matrices are equal, φ0 = φl on both components
of the intersection d
Sect0 ∩d
Sectl and so they ﬁt together to deﬁne an isomorphism φ
between ∇1 and ∇2 on the punctured disc. By Riemann’s removable singularity theorem
it follows that φ extends across 0 (and has Taylor expansion bF2◦bF −1
1 ) and so is the desired
element of G∆. Surjectivity follows from a result of Sibuya (see [5] Section 6, [3] Section
4), together with the (straightforward to prove) fact that any meromorphic connection
germ is gauge equivalent to the germ of a meromorphic connection on the unit disc.
Next we observe how the Stokes matrices encode the local monodromy conjugacy class,
and how they behave under the torus action changing the framing at 0:
Lemma 18. If [(∇, V, g0)] ∈M(A0) has monodromy data (S−, S+, Λ) ∈M(A0) then
