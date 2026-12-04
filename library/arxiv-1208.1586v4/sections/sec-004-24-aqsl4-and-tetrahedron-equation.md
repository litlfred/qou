---
doc_id: arxiv-1208.1586v4
doc_title: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS"
section_id: sec-004-24-aqsl4-and-tetrahedron-equation
section_title: "Aq(SL4) and tetrahedron equation"
section_number: 2.4
pages: 9-11
source_pdf: arxiv-1208.1586v4.pdf
source_sha256: 489a020274ec1316
toc_source: outline
doc_brief: "TETRAHEDRON AND 3D REFLECTION EQUATIONS FROM QUANTIZED ALGEBRA OF FUNCTIONS — Soibelman’s theory of quantized function algebra Aq(SLn) provides a representation theoretical scheme to construct a"
---
i (i = 1, 2, 3)
be its irreducible representations speciﬁed around (2.10) following [1 8]. The tensor products
π212 and π121 are intertwined by the same Φ as the one for Aq(SL3) given in (2.14) and Theorem
2.3. Write it as Φ (1), which involves the parameters µ1 and µ2. It is easy to see that π323 and
π232 is similarly intertwined by Φ (2) obtained from Φ (1) by changing the parameters ( µ1, µ2) to
(µ2, µ3). Thus we have
π212(∆( f )) ◦ Φ (1) = Φ (1) ◦ π121(∆( f )),
π323(∆( f )) ◦ Φ (2) = Φ (2) ◦ π232(∆( f ))
(2.33)
for any f ∈ Aq(SL4). According to (2.14), we set
Φ (1) = R(1)P13, Φ (2) = R(2)P13, (2.34)
where R(1) is (2.19) and R(2) is obtained from it by changing ( µ1, µ2) to ( µ2, µ3). The cumber-
some upper indices can always be forgotten by specializing the param eters to µ1 = µ2 = µ3.
Let w0 ∈ W (SL4) be the longest element of the Weyl group. We pick two reduced exp ressions
say,
w0 = s1s2s3s1s2s1 = s3s2s3s1s2s3, (2.35)
where the two sides are interchanged by replacing si by s4−i and reversing the order. According
to Theorem 2.2, we have the equivalence of the two representation s of Aq(SL4):
π123121 ≃ π323123. (2.36)
Let Pij and Φ (1)
ijk , Φ (2)
ijk be the transposition P (2.8) and the intertwiners Φ (1), Φ (2) that act
on the tensor components speciﬁed by the indices. These compone nts must be adjacent (i.e.
j − i = k − j = 1) to make the relations (2.9) and (2.33) work. With this guideline, on e can
construct the intertwiners for (2.36) by following the transforma tion of the reduced expressions
by the Coxeter relations
s1s3 = s3s1, s 1s2s1 = s2s1s2, s 2s3s2 = s3s2s3.
There are two ways to achieve this. In terms of the indices, they loo k as follows:
123121 Φ (1)
456 123121 P34
123212 Φ (2)
234 121321 Φ (1)
123
132312 P12P45 212321 Φ (2)
345
312132 Φ (1)
234 213231 P23P56
321232 Φ (2)
456 231213 Φ (1)
345
321323 P34 232123 Φ (2)
123
323123 323123 (2.37)
The underlines indicate the components to which the intertwiners giv en on the right are to be
applied. Since (2.36) is irreducible, we get
P34Φ (2)
456Φ (1)
234P12P45Φ (2)
234Φ (1)
456 = Φ (2)
123Φ (1)
345P23P56Φ (2)
345Φ (1)
123P34. (2.38)
Substituting Φ (1)
ijk = R(1)
ijk Pjk and Φ (2)
ijk = R(2)
ijk Pjk 2 into this and sending all the Pij’s through to
the right, we ﬁnd that the products of Pij’s correspond to the longest element in the symmetric
group S6 on the both sides. Thus canceling them out, we obtain
R(2)
356R(1)
246R(2)
145R(1)
123 = R(2)
123R(1)
145R(2)
246R(1)
356 (2.39)
2See (2.34). Indices ijk of R here signify the tensor components and should not be confuse d with those for
the matrix elements (2.18).
10 ATSUO KUNIBA AND MASATO OKADO
for the operators acting on ( Fq)⊗6. When µ1 = µ2 = µ3 hence the upper indices can be removed,
it reproduces a version of the Zamolodchikov tetrahedron equatio n [43, 44]. In particular it
implies that R (2.20) satisﬁes
R356R246R145R123 = R123R145R246R356. (2.40)
This is an equality among polynomials of q and free from the other parameters.
Let us write 123121 → 323123 to stand for the above calculation leading to the tetrahedr on
equation (2.39). There are 16 reduced expressions for w0 in total and one can play the same
game with the other 7 pairs. The result is given by
121321 → 321323 : R(2)
456R(1)
236R(2)
135R(1)
124 = R(2)
124R(1)
135R(2)
236R(1)
456,
123212 → 232123 : ¯R(2)
321R(2)
156R(1)
246R(2)
345 = R(1)
345R(2)
246R(1)
156 ¯R(1)
321,
132132 → 213213 : R(2)
346R(1)
126 ¯R(1)
531 ¯R(2)
542 = ¯R(1)
542 ¯R(2)
531R(2)
126R(1)
346,
132312 → 231213 : R(2)
246R(1)
136 ¯R(1)
521 ¯R(2)
543 = ¯R(1)
543 ¯R(2)
521R(2)
136R(1)
246,
212321 → 321232 : R(1)
234R(2)
135R(1)
126 ¯R(1)
654 = ¯R(2)
654R(2)
126R(1)
135R(2)
234,
213231 → 312132 : R(2)
135R(1)
146 ¯R(1)
652 ¯R(2)
432 = ¯R(1)
432 ¯R(2)
652R(2)
146R(1)
135,
231231 → 312312 : R(2)
134R(1)
156 ¯R(1)
642 ¯R(2)
532 = ¯R(1)
532 ¯R(2)
642R(2)
156R(1)
134,
where the notation ¯R = R−1 has been used to uniform the spacing. Thanks to (2.31), we
have R(1)
ijk = R(1)
kji and R(2)
ijk = R(2)
kji . Using this symmetry it can be checked that all the above
relations reduce to the single tetrahedron equation (2.39).
One can derive similar compatibility conditions for the intertwiners in Aq(SLn) with n ≥ 5.
We expect that they are all attributed to (2.40) in the parameter- free case. For instance for
n = 5, the longest element is of length 10 and the compatibility is express ed as
R123R145R246R356R178R279R389R470R580R690 = product in reverse order ,
where 0 is the abbreviation of 10. This can be derived by using (2.40) ﬁ ve times.
Setting q = 0 in (2.40), we ﬁnd that the combinatorial 3D R in Remark 2.6 also satisﬁes the
tetrahedron equation
R356R246R145R123 = R123R145R246R356. (2.41)
It is an identity of the bijections on subsets of ( Z≥0)6.
Example 2.8. To demonstrate (2.41), we denote a monomial |i1⟩ ⊗ · · · ⊗ |i6⟩ ∈ (Fq)⊗6 simply
by |i1, . . . , i6⟩. Then the monomial, say, |314516⟩ is transformed as in Figure 1. (In this example
i1, . . . , i6 remain less than ten, so they are all speciﬁed by a single digit.)
|314516⟩
R123 ւ ց R 356
|132516⟩ | 311543⟩
R145 ↓ ↓ R 246
|532156⟩ | 351147⟩
R246 ↓ ↓ R 145
|512354⟩ | 151327⟩
R356 ց ւ R 123
|515327⟩
Figure 1. An example of tetrahedron equation (2.41) for combinatorial 3D R.
TETRAHEDRON AND 3D REFLECTION EQUATIONS 11
The ﬁrst SW arrow by R123 is due to Example 2.7. If one keeps q generic and lets (2.40) act
on the same monomial |314516⟩, each side generates 300 monomials.
