---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-032-61-hilbert-series-for-a-real-scalar-field-in-d4
section_title: "Hilbert series for a real scalar field in d=4"
section_number: 6.1
pages: 58-61
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
We work ind = 4 dimensions with the EFT of a single real scalar ﬁeld and compute the
Hilbert series for ﬁxed powers ofφ and arbitrary numbers of derivatives. This corresponds
to computing the Hilbert series for the ringsM (S)O(4)×Sn
n,K discussed in sec. 5. Although the
computation is straightforward, the permutation symmetry makes it somewhat diﬃcult;
operationally, the plethystic exponential accounts for this symmetry in the integrand, but
leads to more complicated contour integrals (compare to the next subsection).
We ﬁrst discuss theSO(4) case, and subsequently include parity. As in sec. 5, we use
the momentum weighting scheme eq. (4.38). In this scheme, eq. (4.37) takes the form
H(φ,t ) =
∫
dµSO(4)
1
P (t;x)PE
[
φ(1−t2)P (t;x)
]
+ ∆H, (6.1)
with
P (t;x) = 1
(1−tx1)(1−t/x1)(1−tx2)(1−t/x2),
the measure given by (see eq. (B.16))
dµSO(4) = 1
4
dx1
2πix1
dx2
2πix2
(
1−x1x2
)(
1− 1
x1x2
)(
1− x1
x2
)(
1− x2
x1
)
,
and, as per eq. (4.14),
∆H =−t4 +φt2,
i.e. ∆H only contributes to theφ0 and φ1 terms inH(φ,t ). The basic idea to enumerate
all terms for a ﬁxed power ofφ is to expand the plethystic exponential to orderφn and
then evaluate theSO(4) contour integrals using the residue theorem.
As a concrete example, taken = 4.32 Expanding PE
[
φ(1−t2)P (t;x)
]
toO(φ4) gives
the fourth symmetric product of the argument of the plethystic exponential,
sym4[f(z)] = 1
4!
[
f(z)4 + 6f(z)2f(z2) + 3f(z2)2 + 8f(z)f(z3) + 6f(z4)
]
, (6.2)
where in place off(z) we useφ(1−t2)P (t;x); e.g. the f(z4) term corresponds to
φ4(1−t8)P (t4;x4) =φ4 (1−t8)x4
1x4
2
(1−t4x4
1)(x4
1−t4)(1−t4x4
2)(x4
2−t4).
These factors are then inserted into eq. (6.1) and the contour integrals, taken around|xi| =
1, are evaluated using the residue theorem recalling that|t|< 1.
Carrying out the above procedure, we obtain
H(φ,t )|φ4 =φ4 1
(1−t4)(1−t6) =φ4(1 +t4 +t6 +t10 + 2t12 +... ), (6.3)
32Then = 1, 2,and 3 cases are, of course, easier to compute. The results end up being trivial:H(φ,t )|φ =
φ,H(φ,t )|φ2 =φ2, andH(φ,t )|φ3 =φ3, which is related to the fact that the 1-, 2-, and 3-point amplitudes
are trivial in massless theories.
– 56 –
inagreementwitheq.(5.22b)(recallthat SO(4)andO(4)givethesameresultfor n = 4). In
the expansion above we can begin to read oﬀ the operators in the basis. For example, theφ4,
φ4t4, andφ4t6 terms respectively correspond to the representative operatorsφ4, [(∂µφ)2]2,
and (∂{µ∂ν}φ)2(∂σφ)2. They have momentum space Feynman rules1,st +su +tu, andstu
(up tos +t +u = 0)—i.e. they are the ﬁrst three elements of the ring in eq. (5.22a).
For theO(4) case we also need to include parity (see sec. 4.3 and app. C). Under parity,
we assumeφ is scalar in the strict sense, namely not a pseudo-scalar. The Hilbert series is
HO(4)(φ,t ) = 1
2 (H+(φ,t ) +H−(φ,t )) , (6.4)
where H+ is the parity even contribution given in eq. (6.1).H− takes the form (eq. (4.30)
in the momentum weighting scheme)
H−(φ,t ) =
∫
dµSp(2)
1−t2
P (2)(t;x)PE
[
φP (2)(t;x) + φ2 t2
1−t2P (2)(t2;x2)
]
+ ∆H−, (6.5)
with
P (2)(t,x ) = 1
(1−tx)(1−t/x) , dµSp(2) = 1
2
dx
2πix
(
1−x2)(
1− 1
x2
)
, ∆H− =t4 +φt2.
It is straightforward to check thatH−|φn =H+|φn forn≤ 4, so that in the average eq. (6.4)
we obtain the expected resultHO(4)|φn =HSO(4)|φn for n≤ 4.
Forn> 4 the Hilbert series becomes increasingly more intricate. We write
H(φ,t )
⏐⏐⏐⏐
O(φn)
=φnN (n)(t)
D(n)(t), (6.6)
for some numeratorN (n)(t) and denominatorD(n)(t). These functions are, of course, not
unique since one can always multiply and divide eq. (6.6) by any function oft. A useful
choice (which can always be done) is to bring the denominator to the formD =∏m
i=1(1−tdi)
so that it reﬂects some set of algebraically independent generators (primary invariants) of
degreedi withmthe dimension of the ring.33 Since the rings under consideration are Cohen-
Macaulay, the numerator can be written as a strictly positive sum whose terms reﬂect the
degrees of the secondary invariants, see eq. (5.33).
Table 1 gives the Hilbert series forn = 5, 6, 7, 8 (for which a straightforward Mathe-
matica implementation of the evaluation of eqs. (6.1) and (6.5) is tractable). We leave a
detailed study of the invariants to a future work, but point out a few pieces of information
reﬂected in the Hilbert series.
The denominator is a product of dim(M (S)O(4)×Sn
n,K ) = 3n− 10 (n≥ 4) terms. In the
absence of Gram conditions, the dimension of the ring would ben(n− 3)/2 with primary
invariants of degree4, 6, 8,...,n (n− 3) + 2 [68], see eq. (5.39b); the Hilbert series sheds
light on how Gram conditions cut down these invariants. Per the numerators, onlyN (5)
O(4)
33The dimension of the ring is unambiguously determined from the Hilbert series as the order of the
pole ast→ 1, i.e. the number of(1−t) factors in the denominator when the Hilbert series is maximally
factorized; in the math literature this is properly called theKrull dimension.
– 57 –
n = 5
D =
(
1−t4)(
1−t6)(
1−t8)(
1−t10)(
1−t12)
NSO(4) = 1 + t10 +t12 + 2t14 + 2t16 +t18 +t22 +t24 +t28 +t30
NO(4) = 1 + t12 +t14 +t16 +t18 +t30
n = 6
D =
(
1−t4)(
1−t6)2(
1−t8)3(
1−t10)(
1−t12)
NSO(4) = 1 + 3 t10 + 6t12 + 11t14 + 17t16 + 22t18 + 31t20 + 36t22 + 48t24 + 53t26 + 58t28 + 58t30 + 48t32 + 38t34 + 23t36
+14t38 + 6t40 + 4t42 + 2t44 +t46
NO(4) = 1 + 2 t10 + 5t12 + 7t14 + 9t16 + 11t18 + 13t20 + 14t22 + 21t24 + 24t26 + 28t28 + 32t30 + 26t32 + 22t34 + 13t36
+7t38 + 3t40 +t42 +t44
n = 7
D =
(
1−t4)(
1−t6)2(
1−t8)3(
1−t10)(
1−t12)(
1−t14)(
1−t20)(
1−t24)
NSO(4) = 1 + 5 t10 + 14t12 + 29t14 + 68t16 + 131t18 + 254t20 + 464t22 + 820t24 + 1332t26 + 2115t28 + 3136t30 + 4485t32
+6134t34 + 8108t36 + 10309t38 + 12778t40 + 15297t42 + 17841t44 + 20258t46 + 22387t48 + 24111t50 + 25356t52
+25974t54 + 25975t56 + 25389t58 + 24151t60 + 22454t62 + 20336t64 + 17933t66 + 15385t68 + 12855t70 + 10365t72
+8140t74 + 6150t76 + 4479t78 + 3130t80 + 2096t82 + 1317t84 + 798t86 + 442t88 + 229t90 + 109t92 + 44t94 + 13t96 + 3t98
NO(4) = 1 + 4 t10 + 11t12 + 19t14 + 41t16 + 73t18 + 134t20 + 237t22 + 413t24 + 664t26 + 1052t28 + 1563t30 + 2231t32 + 3055t34
+4039t36 + 5136t38 + 6372t40 + 7637t42 + 8909t44 + 10125t46 + 11193t48 + 12058t50 + 12687t52 + 13000t54 + 13005t56
+12711t58 + 12095t60 + 11240t62 + 10178t64 + 8975t66 + 7696t68 + 6429t70 + 5184t72 + 4064t74 + 3068t76 + 2232t78
+1555t80 + 1043t82 + 654t84 + 396t86 + 220t88 + 114t90 + 55t92 + 23t94 + 7t96 + 2t98
n = 8
D =
(
1−t4)(
1−t6)2(
1−t8)4(
1−t10)(
1−t12)(
1−t14)(
1−t16)(
1−t20)(
1−t24)(
1−t30)
NSO(4) = 1 + 7 t10 + 20t12 + 49t14 + 134t16 + 319t18 + 775t20 + 1741t22 + 3743t24 + 7525t26 + 14516t28 + 26494t30 + 46454t32
+78002t34 + 126172t36 + 196794t38 + 297183t40 + 434786t42 + 618293t44 + 855582t46 + 1154256t48 + 1520246t50
+1957689t52 + 2467159t54 + 3046857t56 + 3690302t58 + 4387179t60 + 5123633t62 + 5881714t64 + 6640351t66
+7377142t68 + 8067728t70 + 8688015t72 + 9216173t74 + 9631884t76 + 9919148t78 + 10067172t80 + 10069631t82
+9926275t84 + 9643336t86 + 9231191t88 + 8705813t90 + 8087214t92 + 7397387t94 + 6660141t96 + 5900232t98
+5139908t100 + 4400687t102 + 3700557t104 + 3053776t106 + 2470701t108 + 1958189t110 + 1518091t112 + 1149962t114
+849837t116 + 611610t118 + 427825t120 + 290332t122 + 190531t124 + 120626t126 + 73466t128 + 42807t130 + 23806t132
+12559t134 + 6229t136 + 2886t138 + 1246t140 + 476t142 + 171t144 + 50t146 + 12t148 + 2t150
NO(4) = 1 + 6 t10 + 17t12 + 35t14 + 84t16 + 184t18 + 419t20 + 911t22 + 1924t24 + 3816t26 + 7309t28 + 13298t30 + 23251t32
+39007t34 + 63068t36 + 98330t38 + 148496t40 + 217271t42 + 308982t44 + 427618t46 + 576946t48 + 759929t50
+978683t52 + 1233454t54 + 1523340t56 + 1845114t58 + 2193616t60 + 2561887t62 + 2940999t64 + 3320380t66
+3688794t68 + 4034121t70 + 4344269t72 + 4608338t74 + 4816179t76 + 4959773t78 + 5033731t80 + 5034902t82
+4963167t84 + 4821641t86 + 4615506t88 + 4352773t90 + 4043446t92 + 3698498t94 + 3329885t96 + 2949931t98
+2569776t100 + 2200207t102 + 1850175t104 + 1526820t106 + 1235322t108 + 979101t110 + 759067t112 + 575035t114
+424988t116 + 305868t118 + 213980t120 + 145221t122 + 95301t124 + 60345t126 + 36750t128 + 21406t130 + 11906t132
+6274t134 + 3110t136 + 1441t138 + 620t140 + 237t142 + 86t144 + 26t146 + 7t148 + 2t150
T able 1. Hilbert series of the formN/D (see eq. (6.6)) at ﬁxed orderφn, and to all-orders in the
power of derivatives. Results are for bothSO(4) and O(4) spacetime groups.
– 58 –
is palindromic, so we can concludeMO(4)×S5
5,K is Gorenstein while the rest are not (see the
discussion around eq. (5.38); also compare to the next subsection).34
As an example of getting information on secondary invariants, we see that the Hilbert
series always contains a single parity non-invariant operator with ten derivatives (thet10
term present in the SO(4) but not O(4) Hilbert series numerators)—it corresponds to
φn−4ϵµνρσ(∂µφ)(∂ν∂αφ)(∂ρ∂β∂γφ)(∂σ∂α∂β∂γφ). As seen in the table, results for n ≥ 5
become very lengthy; the marked increase in complexity over theO(φ4) Hilbert series
reﬂects the increased complexity in moving beyond the simple kinematics of four-point
scattering amplitudes.
