---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-024-71-degeneration-of-the-yukawa-coupling
section_title: "Degeneration of the Yukawa coupling"
section_number: 7.1
pages: 52-54
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
for the B-modelQ-local system given by applyingΘ◦γ to (6.21). According to§§6.2,6.4
(esp. (6.13)) we ﬁnd
t[Ω]B =
(
1,τ 0,...,τ r−2, Φ′
0
(2πi)3 +O(τ),..., Φ′
r−2
(2πi)3 +O(τ), (7.1)
1
(2πi)3
{
2Φ−
r−2∑
𝓁=0
τ𝓁Φ′
𝓁
}
+O(τ)
)
53
There are two ways to deﬁne Yukawa coupling: while (withδz :=z∂z)
˜Yijk :=
ˆ
X
˜Ω∧∇ 3
δziδzjδzk
˜Ω, (7.2)
makes sense “globally” (inz0,,...,z k), we consider instead (referring to (6.28) forτ(z))
Yijk :=
ˆ
X
Ω∧∇ 3
∂τi∂τj∂τk
Ω, (7.3)
which is deﬁned “locally” about the large complex structure limit (inq0,...,q k). Since
[Q]B is given by (6.20), (7.3) is easily computed to be
= t[Ω]B[Q]B[Ω]B = 1
(2πi)3 Φ(3)
ijk. (7.4)
Motivated by the fact that the unique combination ofﬁrstderivatives ofΦ remaining
ﬁnite in theq0→ 0 (z0→ 0) limit isΦ′
0−∑r−2
i=1diΦ′
i (see the proof of Theorem 6.1),
we look at
Y loc
jk := lim
q0→0
(
Y0jk−
r−2∑
i=1
diYijk
)
=αj
k−
∑
κ⁄=0
˜Nκ
(r−2∑
i=1
diκi
)
κjκkQκ
= 1
(2πi)2 Φ′′
loc,jk = 1
2πi∂2
R(j)
0 R(k)
0
R1.
To relate these to a Yukawa coupling on the elliptic curve family{Ea}, write (cf.
(5.1),(5.3))
ωa := 1
2πiResEa
( dx
x ∧ dy
y
fa(x,y )
)
∈ Ω1(Ea), (7.5)
and π0 =
´
ϕ0
ω, π1 =
´
ϕ1
ω. Now pass to the “diagonal slice” subfamily of [DK, §5.4],
specializing fa to 1−sφ⊖ where φ⊖(x,y ) is a speciﬁc tempered∆-regular Laurent
polynomial; by [DK, §5.4] we havezi(s)/sdi a root of 1 (∀i) and R(1)
0 /d1 ≡···≡
R(r−2)
0 /dr−2≡: R0 mod Q(1). Moreover, one has δsRi = πi (i = 1, 2), and an easy
computation reveals that
2πi
∑
j,k
djdkY loc
jk|∆ =∂2
R0R1 =YE
π3
0
,
where
YE(s) :=
ˆ
Es
ωs∧∇δsωs =π0δsπ1−π1δsπ0
is the Yukawa coupling for{Es} :={E{a(s)}.
54 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
Remark 7.1. — In general, ifX is replaced by a family of elliptically-ﬁbered Calabi-
Yau (n + 1)-folds, andE by a family of(n− 1)-dimensional Calabi-YausW with rank
n Picard-Fuchs equation along∆, a heuristic Hodge-theoretic argument shows that a
(z0→ 0) limit of Yukawa couplings forX yieldsYW/πn+1
0 along ∆.
For the rest of this section, we specialize to the sunset case. However, to treat the
three-mass situation, we shall need to consider “arbitrary slices” of the Feynman locus,
given by (the vanishing of)
fa(s;ξ)(x,y ) :=f⊖
s (x,y ) := 1−sφ⊖(x,y ),
φ⊖(x,y ) := (1−x−1−y−1)(ξ2
3−ξ2
2x−ξ2
1y).
(Note thatφ⊖ is no longer tempered.) We writeEξ ε
→ P1
s for the family with ﬁbers
E⊖
s ={f⊖
s (x,y ) = 0}⊂ P∆,
and ωs := ωa(s;ξ) (cf. (7.5)) for the section ofε∗ωE/P1∼=O(1) with a simple zero at
s =∞. Note that this family is semistable.
The Yukawa coupling (withδs :=s∂s)
Y⊖(s) := 2πi
ˆ
E⊖s
ωs∧∇δsωs∈ C(P1)∗∼= C(s)∗ (7.6)
can be determined up to scale by the properties:
–Y⊖ has a double zero at∞;
–Y⊖(0)∈ C∗;
–at other singular ﬁbers,Y⊖(s) has a simple pole;
–Y⊖(s) has a zero of orderm− 1 at branch points of orderm for theJ-invariant
J(s); and
–Y⊖(0) = 6, by (7.25) below.
This yields the function
Y⊖(s) = 2µ1µ2µ3µ4s2− 4(ξ2
1 +ξ2
2 +ξ2
3)s + 6∏4
i=1(1−µ2
is)
, (7.7)
where µ1 = −ξ1 + ξ2 + ξ3, µ2 = ξ1− ξ2 + ξ3, µ3 = ξ1 + ξ2− ξ3, µ4 = ξ1 +
ξ2 +ξ3. This of course reproduces the expression for the Yukawa coupling in (3.50)
derived in section 3.2.
We shall use this below to compute the local Gromov-Witten invariantsN𝓁, for
simplicity of notation suppressing most “⊖” subscripts in what follows.
