---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-012-4-type-b-and-f4-cases
section_title: "Type B and F4 cases"
section_number: 4
pages: 19-21
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
From the construction in the preceding sections for algebras of ty pe A and C, it is quite
possible to infer the situation in type B and F4. In this section we discuss them without
a proof or concrete realizations of the representations. We shall only be concerned with the
parameter-free part of the intertwiners like R and K which are polynomials of q only. The
minimal and generic situation for the B series takes place for B3. We list the relevant Dynkin
diagrams in Figure 3.
1 2 3 1 2 3 1 2 3 4
Figure 3. Dynkin diagrams of C3 (left), B3 (center) and F4 (right). Enumer-
ation of vertices for F4 agrees with [9] which is opposite to [17].
Type B case. The Weyl group W (B3) is isomorphic to W (C3). Thus we should have the
equivalence (3.7)–(3.9) for the irreducible representations πi = πB
i (i = 1, 2, 3) of the quantized
algebra of functions Aq(SO7), where SO 7 is the Lie group corresponding to B3. Note that
locally in the Dynkin diagrams, the role of the indices 2 and 3 are interch anged between B3 and
C3. From this fact and (3.22), the intertwiner KB satisfying ( πB
3232∆) ◦ KB = KB ◦ (πB
3232 ˜∆)
should be obtained from the type C case K as
KB
1234 = P14P23K1234P23P14 = K4321 ∈ End(Fq ⊗ Fq2 ⊗ Fq ⊗ Fq2 ). (4.1)
Here the second equality just means that its RHS is the standard no tation for the middle object
acting on the tensor components labeled with 1 , 2, 3 and 4.
Now we proceed to the intertwiner RB satisfying ( πB
212∆) ◦ RB = RB ◦ (πB
121 ˜∆). Since the
segment of the Dynkin diagrams between the vertices 1 and 2 are th e same for B3 and C3, we
expect that RB is obtained from the type C case (hence A case) R as
RB = S := R|q→q2 ∈ End(Fq2 ⊗ Fq2 ⊗ Fq2 ). (4.2)
Here the replacement q → q2 reﬂects the squared length of the simple roots attached to the
vertices 1 and 2 compared with 3. It is an opposite of (3.2).
To summarize so far, we conjecture that the intertwiners KB and RB for Aq(SO7) are
obtained from the corresponding objects in Aq(Sp6) by the simple prescriptions (4.1) and (4.2).
20 ATSUO KUNIBA AND MASATO OKADO
Now we consider the 3D reﬂection equations. Due to W (B3) ≃ W (C3), the intertwiners KB
and RB should fulﬁll exactly the same relation as (3.36). In other words, (3 .36) should survive
under the replacement ( R, K) → (RB, KB). Thus we conjecture that
S456S489K9753S269S258K8761K4321 = K4321K8761S258S269K9753S489S456 (4.3)
holds in End( Fq ⊗ Fq2 ⊗ Fq ⊗ Fq2 ⊗ Fq2 ⊗ Fq2 ⊗ Fq ⊗ Fq2 ⊗ Fq2 ). This is a yet independent
relation from (3.36) to be called the 3D reﬂection equation of type B. The previous one (3.36)
is of type C in this context. We have checked (4.3) by computer for several ex amples. For
instance when the both sides act on the monomial |112111111⟩ speciﬁed by the occupation
numbers of q-oscillators, they generate the same vector consisting of 1410 mo nomials.
F4 case. We let Aq(F4) denote the quantized algebra of functions on the Lie group corre -
sponding to F4. Let πi be its irreducible representation attached to the vertex i of the Dynkin
diagram in Figure 3. We expect that it is realized in terms of the q-oscillators as
πi : Aq(F4) → End(Fqi ) with ( q1, q2, q3, q4) = ( q, q, q2, q2).
The qi here is a natural prolongation of (3.2) reﬂecting the squared lengt h of the simple roots.
The Coxeter relations for the simple reﬂections si ∈ W (F4) are given by
s1s2s1 = s2s1s2, s 2s3s2s3 = s3s2s3s2, s 3s4s3 = s4s3s4 (4.4)
in addition to the ‘trivial’ ones s2
i = 1 and sisj = sjsi for |i − j| > 1. Thus one should have
the equivalence between the corresponding tensor products of πi’s [39, 40]. Introduce the three
kinds of intertwiners RF , KF and SF characterized up to normalization by
(π212∆) ◦ RF = RF ◦ (π121 ˜∆) ,
(π3232∆) ◦ KF = KF ◦ (π3232 ˜∆) ,
(π434∆) ◦ SF = SF ◦ (π343 ˜∆) .
(4.5)
From the Dynkin diagrams in Figure 3 and the discussion for type B, it is natural to conjecture
that they are simply related to the preceding ones as
RF = R, KF = K, SF = S. (4.6)
The RHSs have been encountered ﬁrst for type A, C and B and described explicitly in (2.20),
Theorem 3.4 and (4.2), respectively.
What about the identities analogous to the 3D reﬂection equations? We can follow the same
argument as before to derive them from a reduced word for the lon gest element w0 ∈ W (F4)
by reversing it in two ways. The length of w0 is 24 and there are 2144892 reduced expressions
for it. We have picked up
s4s3s4s2s3s4s2s3s2s1s2s3s4s2s3s1s2s3s4s1s2s3s2s1 (4.7)
and reversed the ordering via the Coxeter relations (4.4). By repr esenting the procedure in
terms of the intertwiners (4.6) we ﬁnd that the consistency is expr essed as
S14,15,16S9,11,16K16,10,8,7K9,13,15,17S4,5,16R7,12,17S1,2,16R6,10,17S9,14,18K1,3,5,17
× S11,15,18K18,12,8,6S1,4,18S1,8,15R7,13,19K1,6,11,19K4,12,15,19R3,10,19S4,8,11K1,7,14,20
× S2,5,18R6,13,20R3,12,20S1,9,21K2,10,15,20S4,14,21K21,13,8,3S2,11,21S2,8,14R6,7,22
× K2,3,4,22S5,15,21K11,13,14,22R10,12,22K2,6,9,23R3,7,23R19,20,22K16,17,18,22R10,13,23K5,12,14,23
× R3,6,24K16,19,21,23K4,7,9,24R17,20,23K5,10,11,24R12,13,24R17,19,24K18,20,21,24S5,8,9R22,23,24
= product in reverse order .
(4.8)
Here we have already applied the properties R−1 = R (2.23) and Ri,j,k = Rk,j,i (2.31). Each side
consists of 16 R’s, 16 S’s and 18 K’s (3 of them having decreasing order of indices) amounting to
50 factors in total. So things get monstrous somewhat as is usual f or exceptional Lie algebras,
and a physical interpretation seems formidable for (4.8). However it should be emphasized that
TETRAHEDRON AND 3D REFLECTION EQUATIONS 21
its validity is a corollary of [39, 40] provided that R, K and S are really the intertwiners RF , KF
and SF for Aq(F4) characterized by (4.5). This last point, i.e. (4.6) is the only conject ural
aspect in (4.8). Again we have conﬁrmed it by computer in several ex amples, which are limited
however considerably to small ones. For instance when the both sid es act on the monomial
|111101101010101102110101⟩, they both generate the same vector consisting of 533 monomials
at least mod q6Z[q].
Besides the conjecture, we close with two questions which are yet t o be answered. First, can
any other consistency relation involving R, K and S, say those stemming from other reduced
expressions, be attributed to (4.8)? For Aq(Sp6) the analogous question had a positive answer.
See the remark after (3.35). Second, can (4.8) be attributed to a composition of the tetrahedron
equations of R, S and the 3D reﬂection equations of type C (3.36) and type B (4.3)? We hope
to report on these issues together with Dn, E6,7,8 and G2 cases in a separate publication.
