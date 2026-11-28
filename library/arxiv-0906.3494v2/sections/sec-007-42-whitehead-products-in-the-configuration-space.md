---
doc_id: arxiv-0906.3494v2
doc_title: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II"
section_id: sec-007-42-whitehead-products-in-the-configuration-space
section_title: "Whitehead products in the configuration space Conf3(R3)"
section_number: 4.2
pages: 11-14
source_pdf: 0906.3494v2.pdf
source_sha256: 293479db6f86a30f
toc_source: outline
doc_brief: "THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II — In this sequel we extend the derivation of the third order helicity to magnetic ﬁelds supported on unlinked domains in 3-space."
---
section is to understand π3(Conf3(R3)) in the context of so called link maps. Thanks to the
decomposition in (4.4) among relevant generators of this group are the Whitehead products
of αi,j’s [42]. We aim to obtain suitable integrals for these Whitehead products.
Let Dp denote a p dimensional disk in Rp+1, given two continuous maps
fk : (Dpk, ∂Dpk) −→(X, x0),
k = 1, 2,
into a pointed topological space (X, x0), the Whitehead product of f1 and f2 is given by [42]
[f1, f2] : ∂(Dp1 × Dp2) ∼= Sp1+p2−1 −→(X, x0),
[f1, f2](x1, x2) :=
(
f1(x1),
x2 ∈∂Dp2,
f2(x2),
x1 ∈∂Dp1,
(4.7)
recall ∂(Dp1 × Dp2) = ∂Dp1 × Dp2 ∪Dp1 × ∂Dp2. The operation [ , ] : πp1(X) × πp2(X) −→
πp1+p2−1(X) is well deﬁned and turns the vector space π∗(X) ⊗R into a graded Lie algebra
over R cf.[11]. In the following proposition we extend calculations in [17] to deﬁne an integral
detecting certain Whitehead products in the conﬁguration space Conf3(R3) (also compare
with Section 3.3 in the preprint [37]).
12
R. KOMENDARCZYK
Proposition 4.1. For any f : S3 −→Conf3(R3) let
(4.8)
I(f) :=
Z
S3
3
X
i=1
f ∗ωi,i+1 ∧ηi+1,i+2

−
Z
S3 f ∗φ1,2,3,
where forms f ∗ωi,j are exact and dηi,j = f ∗ωi,j. Then,
(i) I is independent of the choice of potentials ηi,j.
(ii) I ∈Hom(π3(Conf3(R3)), R) and satisﬁes
I([α1,2, α2,3]) = I([α2,3, α3,1]) = I([α3,1, α1,2]) = 1,
I([αi,j, αi,j]) = 0,
1 ≤j < i ≤3 .
(4.9)
Proof. I is independent of a choice of potentials ηi,j’s: indeed, let η′
ij be diﬀerent potentials
then d(ηi,j −η′
i,j) = f ∗ωi,j −f ∗ωi,j = 0 and
I(f) −I′(f) =
3
X
i=1
Z
S3 f ∗ωi,i+1 ∧(ηi+1,i+2 −η′
i+1,i+2) =
X
i=1
Z
S3 dηi,i+1 ∧(ηi+1,i+2 −η′
i+1,i+2)
=
3
X
i=1
Z
S3 ηi,i+1 ∧d(ηi+1,i+2 −η′
i+1,i+2) = 0,
where in the third identity we applied Stokes Theorem. To show that I is a well deﬁned
homomorphism we ﬁrst show invariance under homotopies. Let F : I × S3 →Conf3(R3)
be a homotopy between F0 and F1, and let ˜ηi,j = d−1F ∗ωi,j on S3 × I. Combining Stokes
Theorem, (i), Equation (4.6) and dηi,j = ωi,j we obtain
I(F1) −I(F0)
=
Z
S3×{1}
3
X
i=1
F ∗
1 ωi,i+1 ∧ηi+1,i+2 −F ∗
1 φ1,2,3

(4.10)
−
Z
S3×{0}
3
X
i=1
F ∗
0 ωi,i+1 ∧η′
i+1,i+2 −F ∗
0 φ1,2,3

=
Z
S3×I
d
3
X
i=1
F ∗ωi,i+1 ∧˜ηi+1,i+2 −F ∗φ1,2,3

=
Z
F (S3×I)
(
3
X
i=1
ωi,i+1 ∧d˜ηi+1,i+2 −dφ1,2,3

= 0 .
Additivity of I is a direct consequence of additivity for integrals and the deﬁnition of + in
πn( · ), thus I is a well deﬁned element of Hom(π3(Conf3(R3)), R).
For Equations (4.9), consider f = [f1, f2] deﬁned in (4.7). Let p1 = p2 = 2, and πi :
D1×D2 7→Di i = 1, 2 be projections onto each factor Di ∼= D2, and j : ∂(D1×D2) 7→D1×D2
the inclusion. According to (4.7), we have
f ∗ωi,j = j∗(π∗
1f ∗
1ωi,j + π∗
2f ∗
2ωi,j).
THE THIRD ORDER HELICITY OF MAGNETIC FIELDS VIA LINK MAPS II.
13
Because every 2-form π∗
1f ∗
1ωi,j + π∗
2f ∗
2 ωi,j is exact on D1 × D2, we may deﬁne a smooth
potential ηi,j such that
(4.11)
dηi,j = π∗
1f ∗
1 ωi,j + π∗
2f ∗
2ωi,j,
clearly dj∗ηi,j = f ∗ωi,j. We calculate by applying Stokes Theorem and (4.11)
I(f) =
Z
∂(D1×D2)
3
X
i=1
f ∗ωi,i+1 ∧ηi+1,i+2 −f ∗φ1,2,3

=
Z
D1×D2
3
X
i=1
(π∗
1f ∗
1 ωi,i+1 + π∗
2f ∗
2ωi,i+1) ∧(π∗
1f ∗
1ωi+1,i+2 + π∗
2f ∗
2ωi+1,i+2)
−(π∗
1f ∗
1dφ1,2,3 + π∗
2f ∗
2 dφ1,2,3)

=
Z
D1×D2
X
(π∗
1f ∗
1 (ωi,i+1 ∧ωi+1,i+2) + π∗
2f ∗
2(ωi,i+1 ∧ωi+1,i+2)
−(π∗
1f ∗
1dφ1,2,3 + π∗
2f ∗
2 dφ1,2,3)

+
Z
D1×D2
X
(π∗
1f ∗
1ωi,i+1 ∧π∗
2f ∗
2 ωi+1,i+2 + π∗
2f ∗
2ωi,i+1 ∧π∗
1f ∗
1ωi+1,i+2)

.
The ﬁrst integral in the above identity vanishes because of relations in (4.6). The second
integral is equal to
I(f) =
3
X
i=1
(
Z
D1
f ∗
1ωi,i+1
Z
D2
f ∗
2ωi+1,i+2 + (−1)4
Z
D1
f ∗
1ωi+1,i+2
Z
D2
f ∗
2ωi,i+)
=
3
X
i=1
ωi,i+1(f1)ωi+1,i+2(f2) + ωi+1,i+2(f1)ωi,i+1(f2)

,
where ωi,j(f) =
R
S2 f ∗ωi,j. Identities in (4.9) follow from the deﬁnition of Ai,j in (4.1) and
(4.5).
□
Remark 4.2. The above proposition certainly can be obtained from theories developed
in [32, 38, 18] and more recently in [37]. Introduction of these theories would require a
signiﬁcant detour and is outside of the scope of this paper.
Remark 4.3. Let X be a smooth manifold, the argument in [17] “runs” as follows: let ω1
and ω2 be closed diﬀerential forms of degree p1 and p2, such that ω1 ∧ω2 = 0. Consider
spherical cycles fk : Spk −→X, k = 1, 2. It is shown that for any [f] ∈πp1+p2−1(X)
J(ω1,ω2)(f) :=
Z
Sp1+p2−1 f ∗ω1 ∧η2 =
Z
Sp1+p2−1 f ∗ω2 ∧η1,
where f ∗ωk = dηk, k = 1, 2, deﬁnes an element of Hom(πp1+p2−1(X); R) satisfying
(4.12)
J(ω1,ω2)([f1, f2]) = ω1(f1)ω2(f2) + (−1)p1p2ω1(f2)ω2(f1),
14
R. KOMENDARCZYK
In particular given a degree one map, f : Sp →Sp, Equation (4.12) implies
(4.13)
J(ω,ω)([f, f]) =
(
0,
p = 2k + 1,
2,
p = 2k,
.
for a volume form ω on X = Sp, such that
R
Sp ω = 1. Therefore, for even p, [f, f] : S2p−1 →
Sp is twice the Hopf map and null for odd p.
