---
doc_id: arxiv-physics-0406015v1
doc_title: "Relativistic and Radiative Energy Shifts for Rydberg State s"
section_id: sec-004-radiative-lifetime-asymptotics-for-rydberg-state
section_title: "Radiative Lifetime: Asymptotics for Rydberg States"
section_number: null
pages: 3-6
source_pdf: physics-0406015v1.pdf
source_sha256: af132b6f673eb9bf
toc_source: outline
doc_brief: "Relativistic and Radiative Energy Shifts for Rydberg State s — 8 sections: Front matter; Introduction; Relativistic and Radiative Effects"
---
To a good approximation, the lifetime of a highly-excited hydrogenic s tate does not depend on the spin of the
electron, and it is only the principal quantum number and the orbital angular momentum which enter into the
leading-order (nonrelativistic) expression for the decay rate of e xcited hydrogenic states.
We denote the (leading-order) decay width of a state with principal quantum number n and orbital angular mo-
mentuml by the symbol Γ( n,l ). Here, we are particularly interested in states with n =l + 1, and our goal is to study
the dependence of the lifetime on the bound-state quantum numbe rs. For the manifold of states with n =l + 1, based
on the formalism introduced in [27], we obtain the following general exp ression,
Γ(n,n − 1) = 2α
3
(Zα)4m
n5
{ n2n+1(n − 1)2n− 2
(n − 1/2)4n− 1
}
(4a)
= 2α
3
(Zα)4m
n5 ×
{
1 + 1
n + 7
8n2 + 35
48n3
+ 229
384n4 + 233
480n5 + O(n− 6)
}
. (4b)
The asymptotic expansion (4b) about large n works surprisingly well, even at low principal quantum number. For
n = 2, the ﬁrst few terms listed in (4b) reproduce the exact formula ( 4a) to within 5 % accuracy. For n = 40, the
diﬀerence is less than 10 − 10 in relative units. Equation (4b) implies that the lifetime of circular Rydb erg states with
l =n − 1 scales eﬀectively as n5, in contrast to the familiar n3-scaling which is valid for ﬁxed l, but varying n.
Based on the well-behaved asymptotic structure of the leading non -relativistic contribution to Im ⟨ψ|Σ ren|ψ⟩ for
high quantum numbers, we now turn our attention to the real part Re⟨ψ|Σ ren|ψ⟩.
D. Self–Energy
Vacuum-polarization eﬀects are negligible for high- l circular Rydberg states [the radial component of the wave
function scales as (Zαmr)l for small r]. The dominant radiative correction to hydrogenic energy levels is giv en by the
(one-photon) self energy
,
which is a process in which the bound electron (double line) emits and re -absorbs a photon (wavy line); this eﬀect
shifts the energies predicted by the Dirac equation.
We now turn to the investigation of the energy shift ∆ ESE, which is deﬁned in Eq. (2) and corresponds to the
above diagram. The semi-analytic expansion of F (nlj,Zα ) about Zα = 0 for a general atomic state with quantum
numbersn, l and j gives rise to the expression [28]
F (nlj,Zα ) = A41(nlj) ln[(Zα)− 2] +A40(nlj) + O(Zα). (5)
The Zα-expansion is semi-analytic, i.e., it involves powers of Zα and of ln[( Zα)− 2]. The A coeﬃcients have two
indices, the ﬁrst of which denotes the power of Zα [including those powers contained in Eq. (2)], while the second
index denotes the power of the logarithm ln[( Zα)− 2].
0.01 0.02 0.03 0.04 0.05
l/Minus 1
/Minus 4. /Multiply 10/Minus 6
/Minus 2. /Multiply 10/Minus 6
0
2. /Multiply 10/Minus 6
4. /Multiply 10/Minus 6
Relative error
FIG. 2: (color online.) Relative diﬀerence between the Beth e logarithm values presented in Tab. I and the asymptotic
formula (9), for circular Rydberg states ( l = n − 1) in the range 20 < n≤ 60. Since zero is contained in all the error bars,
the Bethe logarithms in Tab. I are fully consistent with the a pproximation (9). The error bars in the ﬁgure correspond to t he
uncertainty in the numerical coeﬃcients of Eq. (9).
The coeﬃcient A41(nlj) assumes a value of 4 /3 for S states and vanishes for all non- S states. The general formula
for A40 reads (see, e.g., [29, 30])
A40 = 10
9 δl0 − 1 −δl0
2κ (2l + 1) − 4
3 lnk0(n,l ), (6)
whereκ = 2 (l −j) (j +1/2). The Bethe logarithm ln k0(n,l ) is an inherently nonrelativistic quantity, whose expression
in natural units reads
lnk0(n,l ) = n3
2(Zα)4m (7)
×
⟨
φ
⏐⏐⏐⏐
pi
m (HS −En) ln
[ 2 |HS −En|
(Zα)2m
] pi
m
⏐⏐⏐⏐φ
⟩
.
Here,HS is the nonrelativistic Coulomb Schr¨ odinger Hamiltonian,pi is theith Cartesian component of the momentum
operator, En and φ are respectively the (nonrelativistic) energy and the wave-funct ion of a state with the quantum
numbers (n,l ), and the summation over Cartesian coordinates ( i = 1, 2, 3) is implicit.
Bethe logarithms have been studied for all hydrogenic states with n ≤ 20, by various authors and with increasing
accuracy due to advances in the algorithms used and in the computin g technology available [20, 31, 32, 33, 34, 35, 36,
37, 38]. While the calculational diﬃculties (numerical convergence pr operties of the involved hypergeometric functions)
increase as the principal quantum number increases, the evaluatio n of the hydrogenic nonrelativistic Bethe logarithm
can be regarded as an easy computational task from the perspec tive of our current understanding of bound states, and
of modern computer technology. In the current work, we employ t he technique previously discussed in [23, 39], where
the relevant matrix element of the hydrogenic wavefunction [41] is expressed in terms of hypergeometric functions 2F1,
which are then suitably integrated. For high energies of the virtual photon, we found it useful to employ the combined
nonlinear-condensation transformation [40, 42] in order to accele rate the convergence of the series representation of
these hypergeometric functions.
One of the results we have obtained reads
lnk0(n = 20,l = 19) = −0.000 008 084 977 837 087 891(1) , (8)
a value which conﬁrms the result obtained previously in Ref. [20] for t his state. The error is due to the uncertainty in
the ﬁnal integration over the virtual photon energy. While the num erical accuracy of this result is merely of academic
interest, we found it useful to verify the accuracy of our comput ational method against the basis-set techniques
employed in [20, 38].
TABLE I: Values of the Bethe logarithm for circular Rydberg s tates (for which
l = n − 1), in the range 20 < n ≤ 60. According to Eqs. (5) and (6), the Bethe
logarithm ln k0 contributes signiﬁcantly to the radiative correction to th e energy of
hydrogenic states. All explicit results found here agree wi th a previously published
expansion [23, Eq. (37)], as well as with the new asymptotic e xpansion (9), as is
shown in Fig. 2 (within the numerical uncertainties in the as ymptotic coeﬃcients).
n lnk0(n,n − 1) n lnk0(n,n − 1)
21 − 0. 69410 65660 642(1) × 10− 5 41 − 0. 08782 81749 454(1) × 10− 5
22 − 0. 60031 18198 591(1) × 10− 5 42 − 0. 08158 06567 501(1) × 10− 5
23 − 0. 52267 98437 374(1) × 10− 5 43 − 0. 07591 18687 638(1) × 10− 5
24 − 0. 45787 44770 701(1) × 10− 5 44 − 0. 07075 63248 884(1) × 10− 5
25 − 0. 40335 28104 402(1) × 10− 5 45 − 0. 06605 72331 309(1) × 10− 5
26 − 0. 35715 36036 972(1) × 10− 5 46 − 0. 06176 51782 987(1) × 10− 5
27 − 0. 31774 78119 539(1) × 10− 5 47 − 0. 05783 70279 429(1) × 10− 5
28 − 0. 28393 14416 323(1) × 10− 5 48 − 0. 05423 50198 720(1) × 10− 5
29 − 0. 25474 77154 839(1) × 10− 5 49 − 0. 05092 59980 293(1) × 10− 5
30 − 0. 22942 98276 714(1) × 10− 5 50 − 0. 04788 07701 395(1) × 10− 5
31 − 0. 20735 83589 839(1) × 10− 5 51 − 0. 04507 35657 214(1) × 10− 5
32 − 0. 18802 92605 357(1) × 10− 5 52 − 0. 04248 15771 656(1) × 10− 5
33 − 0. 17102 95447 205(1) × 10− 5 53 − 0. 04008 45698 251(1) × 10− 5
34 − 0. 15601 86575 648(1) × 10− 5 54 − 0. 03786 45496 597(1) × 10− 5
35 − 0. 14271 40813 819(1) × 10− 5 55 − 0. 03580 54790 517(1) × 10− 5
36 − 0. 13088 01169 928(1) × 10− 5 56 − 0. 03389 30330 782(1) × 10− 5
37 − 0. 12031 90769 194(1) × 10− 5 57 − 0. 03211 43898 736(1) × 10− 5
38 − 0. 11086 43219 585(1) × 10− 5 58 − 0. 03045 80498 130(1) × 10− 5
39 − 0. 10237 47182 006(1) × 10− 5 59 − 0. 02891 36791 317(1) × 10− 5
40 − 0. 09473 01966 836(1) × 10− 5 60 − 0. 02747 19743 302(1) × 10− 5
In Tab. I, we present accurate numerical values for the Bethe log arithm (7) of circular Rydberg states, for 21 ≤
n ≤ 60. These values are in agreement with the truncated asymptotic e xpansion found in Ref. [23, Eq. (37)]. This
asymptotic expansion had been derived on the basis of numerical da ta reported in Ref. [20], where the range 1 ≤n ≤ 20
had been covered. Based on the numerical data of Tab. I, which co ver a wider range of principal quantum numbers
as compared to Ref. [20], we obtain the following improved asymptotic s for the Bethe logarithm of circular Rydberg
states:
l3 × lnk0(l + 1,l ) ≃ − 0.05685281(3) + 0.0248208(6)
l + 0.03814(2)
l2 − 0.1145(5)
l3 + 0.166(3)
l4 − 0.22(2)
l5 , (9)
where terms of order l− k with k ≥ 6 are neglected. The algorithm described in the Appendix of [23] was used
for obtaining the coeﬃcients of this asymptotic expansion. All the c oeﬃcients in (9) separately are in very good
agreement with those found previously [23, Eq. (37)]. The Bethe log arithm values in Tab. I are fully consistent with
the above truncated expansion: they fall inside the error bars of (9), as is illustrated in Fig. 2. Furthermore, the
“expectation” values for the coeﬃcients of formula (9) correctly “predict” about seven digits of the actual numerical
value of the Bethe logarithm in Tab. I, as illustrated in Fig. 2. Based on the very good consistency of the asymptotic
expansion with the actual numerical data (Fig. 2), we conjecture that the “expectation” values of the expansion (9)
give the Bethe logarithm of all circular Rydberg states with n> 20 with a relative precision better than 10 − 6, as can
be expected from Fig. 2. Furthermore, we would like to conjecture here that the expansion (9) not only represents a
“polynomial ﬁt” to the numerical data, but that it represents the true asymptotic expansion of the Bethe logarithm
for high quantum numbers.
ForS states, based on data available for principal quantum numbers n ≤ 20 (see Ref. [20]), we obtain the following
asymptotic expansion as a function of the principal quantum numbe r n,
lnk0(n,l = 0) ≃ 2.72265434(5) + 0.000000(5)
n + 0.55360(5)
n2 − 0.5993(5)
n3 + 0.613(7)
n4 − 0.60(5)
n5 , (10)
where terms of order n− k with k ≥ 6 are neglected. By a reasoning similar to the one above, we expect t he
expansion (10), with the “expectation” values employed for the co eﬃcients, to give the Bethe logarithm of all S states
with n> 10 to better than 2 · 10− 7 in relative units.
Finally, for high-n P states, we obtain
lnk0(n,l = 1) ≃ − 0.0490545(1) + 0.000000(5)
n + 0.20530(15)
n2 − 0.599(5)
n3 + 1.45(10)
n4 − 3(1)
n5 . (11)
where again terms of order n− k withk ≥ 6 are neglected. We expect Eq. (11) to reproduce the exact Beth e Logarithms
of all P states for n> 10 to a relative accuracy better than 5 · 10− 5.
