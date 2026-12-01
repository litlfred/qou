---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-022-65-the-sunset-case
section_title: "The sunset case"
section_number: 6.5
pages: 50-52
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
curves on the Fano surface
P
a
a
a
23
6
4
a
a0 a1
C
C
C
C
C
C
1
2
3
4
6
5
∆ o∆ = D0
a5
coefficients of Laurent polynomial
(15)These are rational and possibly negative numbers, so only “count” anything in the sense of excess
intersection number.
51
we haver =r◦ =ν = 6, di = 1, and
𝓁i
j =



−1, i =j
1, i ≡
(6)
j± 1
0, otherwise.
From this we deduce that
J1 =−D1 +D3 +D4 (=D6), J 2 =D3 +D4,
J3 =D1 +D2, J 4 =D1 +D2−D4 (=D5),
and (using (6.10)) that
˜αi
j =


6 1 2 2 1
1 −1 0 1 1
2 0 0 1 1
2 1 1 0 0
1 1 1 0 −1

.
In (6.14) and (6.22) we have for example
ˆΓ(X◦) = 1 + 1
2
∑
Ci + 3C0 + 360ζ(3)
(2πi)3 p,
ˆξD0 =OD0 + 1
2OC1 +OC2 +OC3 + 1
2OC4− 4Op,
−ˆξCj =OCj−Op =OCj(−1) ;
notice that ˆξD0 is not quite integral. One easily reads oﬀ theNj from ˜αi
j:
type invariants
N0 I Op,{OCk}k⁄=0,OD0
N1 IIa Op,{OCk}k⁄=1,OJ1 +OJ3,OJ1 +OJ4,OJ2
N2 IIb Op,{OCk}k⁄=2,OJ1,OJ2,OJ3−OJ4
N3 IIb Op,{OCk}k⁄=3,OJ1−OJ2,OJ3,OJ4
N4 IIa Op,{OCk}k⁄=4,OJ1 +OJ4,OJ2 +OJ4,OJ3
where k runs from 0 to 4.
This is in some sense incomplete, as the nonsimplicial nature of the Mori cone
R≥0⟨C1,...,C 6⟩⊂ H2(P∆◦, R) (and the dual “Kähler” cone inH2(P∆◦, R)) forces us to
use all 6 {zi} to parametrize the singular 4-
dimensional domain of the B-model VHS, as described in §5.6. But this will not matter
as we presently restrict to the Feynman locus, wherezi =zi+3 (i = 1, 2, 3) andR(1)
0 =
R(4)
0 (cf. (5.19)–(5.18)), sothatthemirrormapzends z↦→R(1)
0 (J1+J4)+R(2)
0 J2+R(3)
0 J3.
This specialization therefore replaces Kähler by the 3-dimensional simplicial “slice”
R≥0⟨J1+J4, J2, J3⟩ = R≥0⟨D2+D3, D3+D4, D1+D2⟩, and Mori by the 3-dimensional
simplicial quotient R≥0⟨C1, C2, C3⟩ in H2 :=H2(P∆◦)/⟨C1−C4⟩. (Note thatC1≡C4
52 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
=⇒ C2 =C5 andC3 =C6; and that working modulo this equivalence,γ(ˆξD0) becomes
integral.) It also replaces N1 and N4 in the table by their sumN1 +N4, which we
compute to be (likeN2 and N3) of type IIb, with invariants
Op,OC0,OC1−OC4,OC2,OC3,OJ1,OJ2−OJ3,OJ4.
We shall also have to deﬁne local Gromov-Witten invariants for classes𝓁1C1 +𝓁2C2 +
𝓁3C3∈H2, writing
N𝓁 :=
∑
k1+k4=𝓁1
˜Nk1,𝓁2,𝓁3,k4∈ Q. (6.32)
Now the statement of Theorem 6.1 for the sunset reads(2πi)R1 =
=
(
R(1)
0 +R(2)
0
)(
R(3)
0 +R(4)
0
)
− 1
2
(
R(1)
0
)2
− 1
2
(
R(4)
0
)2
−
∑
k⁄=0
|k| ˜NkQk,
where|k| :=∑4
i=1ki. The Feynman specialization givesR(1)
0 =R(4)
0 andQ1 =Q4, and
so writingQ𝓁 =Q𝓁1
1 Q𝓁2
2 Q𝓁3 and|𝓁| =∑3
i=1𝓁i, we have the
Corollary 6.3. — On the Feynman locus(∼= (∆∗)3) parametrizing the general-mass
sunset family, we have
(2πi)R1 =R(1)
0 R(2)
0 +R(2)
0 R(3)
0 +R(1)
0 R(3)
0 −
∑
𝓁∈N3\0
|𝓁|N𝓁Q𝓁. (6.33)
A computation of the local Gromov-Witten invariant is given in section 7.3.
