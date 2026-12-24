---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-008-24-roots-and-weights-of-g2b3-d4
section_title: "Roots and weights of g2B3 D4"
section_number: 2.4
pages: 19-22
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
It is convenient (in particular, for the study of the Jordan algebra JSpin9
in Sect. 3.3 below to view the Lie algebra D4 as embedded into the Cliﬀord
algebra Cℓ8). Indeed, its 16×16 matrix-generators ˆP, a = 0, 1, . . . , 7, satisfy
the same anticommutation relations as the 2×2 hermitian octonionic matrices
ˆea =
 0
ea
e∗
a
0

, i.e. ˆe0 =
 0
e0
e0
0

, (e0 = 1), ˆek =

0
ek
−ek
0

,(2.34)
k = 1, . . . , 7; we have
[ˆea, ˆeb]+ = 2δab1I2
↔
h
ˆPa, ˆPb
i
+ = 2δab1I16,
a, b = 0, 1, . . . , 7.(2.35)
(The symbol 1n, the n × n unit matrix, will henceforth be omitted wherever
this would not give rise to ambiguity.) The Cliﬀord algebra gives also room
for the symmetry generators. If we set
ˆGab =
 Gab
0
0
Gκ
ab

,
where
Gκ
ab = κ(Gab),
(2.36)
so that, in view of (2.16) and (2.17), Gκ
abˆe∗
c = δbce∗
a −δace∗
b we shall have
ˆGabˆec = δbcˆea −δacˆeb,
a, b, c = 0, 1, . . . , 7.
(2.37)
Writing the ˆP, in analogy with (2.34), as
ˆP0
=
σ1 ⊗P0 =
 0
P0
P0
0

,
ˆP = c ⊗Pk =

0
Pk
−Pk
0

, k = 1, . . . , 7,
P0
=
1I8, c = iσ2,
[Pj, Pk]+ = −2δjk, P1P2 . . . P6 = P7,
(2.38)
we see that the generators Gab of the Lie algebra D4 are represented by
1
2
ˆPab = 1
4
h
ˆPa, ˆPb
i
,
1
2
ˆPab, ˆPc

= δbc ˆPa −δac ˆPb, a, b, c = 0, 1, . . . , 7. (2.39)
We stress that the map ˆea →ˆPa (and hence the map ˆea →Γa) - unlike the
representation qj →−iσj of the imaginary quaternion units - only respects
the anticommutators, the relation Le1...Le61 = e7, and the SO(O) symmetry
properties of the octonions, not their commutators.
18
The four operators G7 of (2.20) are diagonalized in the counterpart of the
isotropic octonionic basis (2.3), (2.4) given by
ˆP ϵ
0
=
1
2( ˆP0 + iϵ ˆP7),
ˆP ϵ
j = 1
2( ˆPj + iϵ ˆP3j), j = 1, 2, 4, (3 × 4 = 5(mod7))
ϵ
=
±, s.t. ( ˆP ϵ
µ)2 = 0, ˆP −ϵ
µ
ˆP ϵ
µ =: ρϵ
µ,
(ρϵ
µ)2 = ρϵ
µ, ρ+
µ + ρ−
µ = 1I16.(2.40)
Their commutators deﬁne an orthogonal weight basis in D4 (as well as in
B4 = so(9) - see Sect. 4.1):
Λµ = 1
2
h
ˆP −
µ , ˆP +
µ
i
= 1
2(ρ+
µ −ρ−
µ ), Λ0 = i
2
ˆP07, Λj = i
2
ˆP3j, j = 1, 2, 4,(2.41)
which can be represented by real diagonal matrices (belonging actually to
so(4, 4) ⊂Cℓ(4, 4)). The operator Λµ are normalized to have eigenvalues ±1
(and 0) under commutation:
h
Λµ, ˆP ϵ
ν
i
= −ϵδµν ˆP ϵ
ν,
µ, ν = 0, 1, 2, 4,
ϵ = ±.
(2.42)
They also satisfy the orthogonality relation < Λµ, Λν >:= 1
4tr (Λµ, Λν) = δµν.
A Chevalley-Cartan basis corresponding to the simple roots αµ of D4 is given
by
α0
↔
H0 = Λ0 −Λ1 = ρ+
0 −ρ+
1 ,
E0 = ˆP −
0 ˆP +
1 ,
F0 = ˆP −
1 ˆP +
0
α1
↔
H1 = Λ1 −Λ2 = ρ+
1 −ρ+
2 ,
E1 = ˆP −
1 ˆP +
2 ,
F1 = ˆP −
2 ˆP +
1
α2
↔
H2 = Λ2 −Λ4 = ρ+
2 −ρ+
4 ,
E2 = ˆP −
2 ˆP +
4 ,
F2 = ˆP −
4 ˆP +
2
(H4 =)Hα4
=
Λ2 + Λ4 = ±ρ±
2 ∓ρ∓
4 , Eα4 = ˆP −
4 ˆP −
2 , Fα4 = ˆP +
2 ˆP +
4
(2.43)
and satisfy the standard commutation relations
[Hµ, Eν] = cD
µνEν,
[Hµ, Fν] = −cD
µνFν,
[Eµ, Fν] = δµνHν
(2.44)
where cD
µν is the D4 Cartan matrix
(cD
µν) =




2
−1
0
0
−1
2
−1
−1
0
−1
2
0
0
−1
0
2



.
19
As it follows from our discussion in Sect. 2.3 of the automorphism group
of the octonions the derivations of O span, in fact, a subalgebra of the 21-
dimensional Lie algebra
B3
=
so7 = {D ∈D4 :
De0 = 0} = {D ∈D4;
κ(D) = D}
=
Span{Gkl; k, l = 1, . . . , 7}.
(2.45)
The ﬁrst two simple roots α1 and α2 of B3 coincide with those of D4, while
the third, αs, is a short root:
{Simple roots of B3} = {α1 = Λ1 −Λ2, α2 = Λ2 −Λ4, αs = Λ4} (2.46)
the coroot corresponding to αs being
α∨
s =
2αs
(αs, αs) = 2Λ4
(so that CB
2s = (α2, α∨
s ) = −2).
Comparing the deﬁning relation for a derivation D ∈g2,
(Dx)y + xDy = D(xy)
(2.47)
with the inﬁnitesimal triality relation (2.21) we conclude that D ∈g2 only if
ν(D) = π(D) = D. Taking into a account the fact that κ(D) = D in B and
that ν = πκ (according to (2.15)) we arrive at the following
Proposition 2.3 If D ∈B3 then each of the condition ν(D) = D and
π(D) = D implies the other and the resulting triality invariance is necessary
and suﬃcient for D to belong to g2.
Combining this result with the last equation (2.45) we deduce that a
linear combination of Gkl belongs to g2 if it is invariant under the involution
π (2.19). In particular, taking (2.20) into account, we deduce that λG13 +
µG26 +νG45 ∈g2 iﬀλ+µ+ν = 0. In other words, the Cartan subalgebra g2
is spanned by G12 −G26 and G26 −G45 whose represantatives within Γab are
proportional to H1 and H2 of eq. (2.43). More generally, using Appendix B,
we ﬁnd that the following seven linear combinations of Glk span g2
λG24 + µG37 + νG56,
λG14 −µG35 + νG76,
λG17 + µG25 −νG46,
−λG12 + µG36 + νG75,
λG16 −µG23 + νG47,
−λG15 + µG27 + νG43,
λG13 + µG26 + νG45,
with
λ + µ + ν = 0.
(2.48)
20
