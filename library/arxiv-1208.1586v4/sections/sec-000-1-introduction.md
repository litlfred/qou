---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-4
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
The tetrahedron equation [43, 44] is the 3-dimensional (3D) analog ue of the Yang-Baxter
equation [2]. It has been well recognized by now that quantum group s [11, 15] provide a
comprehensive framework for the algebraic aspect of the latter. The tetrahedron equation is
more challenging but many eﬀorts and results continue to emerge un til today. See [3, 23, 32,
5, 30, 21, 24, 12, 18, 25, 37, 19, 36, 35, 20, 7, 6, 29] for example . In this paper we study
the tetrahedron equation and its generalizations based on repres entation theory of quantized
algebra of functions. Let us brieﬂy review this approach which is see mingly long forgotten, to
motivate our work.
Let g be a classical simple Lie algebra and G be the corresponding Lie group. The quantized
algebra of functions on G or q deformation of the coordinate ring of G is the Hopf algebra dual
to the quantized universal enveloping algebra Uq(g). We denote it by Aq(G) in this paper and
assume that q is generic unless otherwise stated. It has been studied from a varie ty of viewpoints.
See [11, 34, 33, 41, 39, 40] for example. The simplest one is Aq(SL2) = ⟨t11, t12, t21, t22⟩ with
the relations
t11t21 = qt21t11, t 12t22 = qt22t12, t 11t12 = qt12t11, t 21t22 = qt22t21,
[t12, t21] = 0 , [t11, t22] = ( q − q−1)t21t12, t 11t22 − qt12t21 = 1. (1.1)
It has the irreducible representation in terms of the q-oscillator acting on the Fock space [41].
See (2.4)–(2.6). Irreducible representations of Aq(G) for general G were classiﬁed by Soibelman
[39, 40]. Associated with each vertex i of the Dynkin diagram, Aq(G) has an irreducible
representation πi which factors through the projection to Aq(SL2) corresponding to i. The
representations π1, . . . , πn (n = rank G) play the role of fundamental representations. General
irreducible representations are in one to one correspondence with elements of the Weyl group
W (G) = ⟨s1, . . . , sn⟩ up to some “torus degrees of freedom”. More concretely if w = si1 · · · sir ∈
W (G) is a reduced expression by the simple reﬂections, the correspond ing irreducible Aq(G)
module is realized as the tensor product of the fundamental ones a s πi1 ⊗ · · · ⊗ πir . A crucial
consequence of this claim is the equivalence πi1 ⊗ · · · ⊗ πir ≃ πj1 ⊗ · · · ⊗ πjr for arbitrary
2 ATSUO KUNIBA AND MASATO OKADO
reduced expressions w = sj1 · · ·sjr . In particular it ensures the existence of a unique (up to
normalization) isomorphism between such tensor products, which w e call the intertwiner.
In [18] Kapranov and Voevodsky found an application of these resu lts for type A to the
tetrahedron equation. The Coxeter relations s2s1s2 = s1s2s1 and s3s2s3 = s2s3s2 in W (SL4)
imply the equivalence of the irreducible Aq(SL4) modules π2 ⊗ π1 ⊗ π2 ≃ π1 ⊗ π2 ⊗ π1 and
π3 ⊗ π2 ⊗ π3 ≃ π2 ⊗ π3 ⊗ π2, therefore the existence of unique (up to normalization) intertwin ers
Φ (i) satisfying
(π2 ⊗ π1 ⊗ π2) ◦ Φ (1) = Φ (1) ◦ (π1 ⊗ π2 ⊗ π1),
(π3 ⊗ π2 ⊗ π3) ◦ Φ (2) = Φ (2) ◦ (π2 ⊗ π3 ⊗ π2).
(1.2)
On the other hand the two reduced expressions of the longest elem ent s1s2s3s1s2s1 = s3s2s3s1s2s3
lead to the equivalence π1 ⊗ π2 ⊗ π3 ⊗ π1 ⊗ π2 ⊗ π1 ≃ π3 ⊗ π2 ⊗ π3 ⊗ π1 ⊗ π2 ⊗ π3. Up to trans-
position of components, the intertwiner for this can be construct ed as the composition of the
form Φ (2)Φ (1)Φ (2)Φ (1) in two ways, which parallel the transformations of the reduced exp res-
sions using the Coxeter relations. See (2.37) for the precise descr iption. Since the intertwiner
is unique, it enforces the consistency condition of the form Φ (2)Φ (1)Φ (2)Φ (1) = Φ (2)Φ (1)Φ (2)Φ (1)
up to transposition operators (cf. (2.38)). It turns out that Φ (1) and Φ (2) yield essentially the
same matrix acting on the tensor cube of the Fock space. Regardin g them as the 3D R matrix,
the consistency condition is nothing but the tetrahedron equation .
The discovery by Kapranov and Voevodsky was rephrased in [22], b ut did not seem to have
plentiful citations in the mathematical physics community working on the tetrahedron equation,
possibly due to some unfortunate misprints. However in retrospec t, it was oﬀering a proper
quantum group theoretical framework for the ideas being develop ed independently at about
the same time in several guises called local Yang-Baxter equation, t etrahedral Zamolodchikov
algebra and quantum Korepanov equation, etc [32, 24, 25, 20]. In particular the 3D R matrix
obtained relatively recently by Bazhanov, Sergeev and Mangazeev [7, 6] can be identiﬁed with
the intertwiner that follows from the Kapranov-Voevodsky appro ach. See (2.29). The essence
of the strategies in the works [32, 24, 25, 20, 7, 6] may roughly be s tated as upgrading the
equality in the Yang-Baxter relation to a transformation ϕ of some triple product
S1S2S1 = S2S1S2 =⇒ ϕ : S1S2S1 ↦− →S′
2S′
1S′
2 (1.3)
and to produce a solution of the tetrahedron equation from ϕ. A similar idea was considered
as “vectorization of triangle equations” in [18, sec.6.9]. The intertwin ing relation (1.2) is a
realization of it as ϕ = Ad(Φ (i)). From this viewpoint the prescription (1.3) is traced back to
the transformations of reduced expressions of the Weyl group e lements by means of the cubic
Coxeter relation. The 3D R matrix and the conventional 2D quantum R matrices are thus put
on a parallel footing. They are pinned as the intertwiners for Aq modules and Uq modules,
respectively. The representations of Aq do not have the variety like the highest weight modules
for Uq. However their intertwiners are known to generate a broad class o f 2D quantum R
matrices in some cases [7, 29].
Weyl group Factorized scattering in 3D
reduced expressions multi-string states
cubic Coxeter relation 3D R (scattering amplitude)
the longest element tetrahedron equation
The story in type A digested so far naturally motivates us to explore the general G case.
It may also be viewed as the 3D analogue of Cherednik’s generalization of the Yang-Baxter
equation along the classical Coxeter systems [10]. Our aim in this pape r is to launch such a
result for those G having a double arrow in the Dynkin diagrams mainly along type C, i.e.
G = Sp 2n. We introduce the quantized algebra of functions Aq(Sp2n) following [34]. The n = 3
TETRAHEDRON AND 3D REFLECTION EQUATIONS 3
case already covers the generic situation on which we shall focus. I rreducible representations
πi(i = 1, 2, 3) are presented in terms of the qi-deformed oscillators, where ( q1, q2, q3) = ( q, q, q2)
reﬂecting the squared lengths of the three simple roots of Sp 6. The Coxeter relations in the Weyl
group W (Sp6) = ⟨s1, s2, s3⟩ include s1s2s1 = s2s1s2 and s2s3s2s3 = s3s2s3s2. Accordingly we
have the equivalence of the tensor product representations
π1 ⊗ π2 ⊗ π1 ≃ π2 ⊗ π1 ⊗ π2, π 2 ⊗ π3 ⊗ π2 ⊗ π3 ≃ π3 ⊗ π2 ⊗ π3 ⊗ π2. (1.4)
The problem is to construct their intertwiners explicitly and formulat e a generalization of the
tetrahedron equation that should emerge as a consistency condit ion among them. We ﬁnd that
the former in (1.4) leads to essentially the same intertwiner R (or Φ as in (2.14)) as type A. The
intertwiner for the latter is a new object, which will be denoted by K (or Ψ as in (3.21)). We
present its explicit formula in Theorem 3.4. The R and K act on tensor cube and tensor quartet
of the Fock space, respectively. However they are locally ﬁnite with respect to the natural basis
of the Fock space, i.e. they are decomposed into direct sums of ﬁnit e dimensional matrices
speciﬁed by conserved quantities. The consistency condition involv ing R and K is derived from
the longest element of W (Sp6). The result takes the form RRKRRKK = KKRRKRR . See
(3.35) and (3.36). We call it the 3D reﬂection equation as it is a natura l 3D analogue of the
2D reﬂection equation going back to [10, 38, 26]. The physical meanin g of it is a factorization
condition of 3 strings scattering in 3D with boundary reﬂections, wh ere the R and K stand
for the amplitudes of 3 string scattering and reﬂection at the boun dary respectively. Such a
3D system was originally considered by Isaev and Kulish [14] who prop osed the “tetrahedron
reﬂection equation”. It turns out that our 3D reﬂection equation coincide exactly with the
constant version (spectral parameter-free case) of their tet rahedron reﬂection equation 1. Our
Theorem 3.4 yields the ﬁrst ever solution to it.
There is another persistent theme in this paper. We have seen that the R and K are
intertwiners corresponding to the Coxeter relations ( sisj)mij = 1 with mij = 3 and mij = 4,
respectively. They are quantum objects controlled by the quantum algebra Aq(G). We shall
establish that the both R and K possess polynomial matrix elements in q and form a triad with
their birational and combinatorial counterparts. They all satisfy tetrahedron and 3D reﬂection
equations in the respective setting. The combinatorial ones are bij ections among ﬁnite sets,
which arise either at q = 0 of the quantum R and K or by the tropicalization (ultradiscretization)
of the birational R and K. These features are quite analogous to the quantum R matrices in
2D (cf. [27, 13]) and have been summarized in Table 1. The birational R and K are the maps
(2.42) and (3.40) characterized by the identities (2.43), (3.38) and (3.39) among the generators
Gi(x), Xi(x), Yi(x) of the unipotent subgroup of G. These matrix identities are related to the
independence of Schubert cells Xw for Weyl group elements w on the reduced expressions.
Soibelman’s theory on Aq(G) forms a quantum analogue of this aspect as stressed in [39, 40].
We note that the combinatorial 3D R has eﬀectively appeared already in [31]. The birational
3D R has also been encountered in various contexts. See for example [8 , 42] and [35, 20], where
in the latter reference the tetrahedron equation for them has be en called functional tetrahedron
equation.
quantum combinatorial birational
3D R R (2.20) R (2.32) R (2.42)
3D K K (Th.3.4) K (Th.3.5) K (3.40)
Table 1. Triad of 3D R and 3D K
The layout of the paper is as follows. In Section 2 we begin by reviewing the type A case
following the idea of the paper [18] in 1994. See also [22]. It may be viewe d as a formulation
1 The authors are indebted to A. Isaev for a comment on this poin t.
4 ATSUO KUNIBA AND MASATO OKADO
of many parallel ideas and results in [24, 25, 20, 7, 6] in terms of the r epresentation theory of
Aq(SLn) [41, 39, 40]. We point out in (2.29) the coincidence of the intertwiner in [18] (up to
misprints) and the 3D R in [7, 6]. Another observation which appears new is the polynomiality
of the 3D R in q (Remark 2.6), which leads to the combinatorial 3D R. The triad of quantum,
birational and combinatorial R’s are formulated in a uniﬁed perspective and summarized in
Table 1.
In Section 3 we deal with type C case. We obtain the intertwiner K corresponding to
the quartic Coxeter relation and show that it also forms the triad wit h the birational and
combinatorial counterparts. We formulate the 3D reﬂection equa tion involving R and K and
argue the relation with the physical setting of the tetrahedron re ﬂection equation by Isaev and
Kulish [14].
In Section 4 we present the intertwiners and their consistency con ditions for type B and F4
cases on conjectural basis. They are natural candidates indicat ed from the results on type C.
The type B case yields the second (conjectural) solution of the same 3D reﬂec tion equation.
Appendix A gives the list of intertwining relations for K. Appendices B and C contain the
technical details of the proofs of Theorem 3.4 and Theorem 3.5.
