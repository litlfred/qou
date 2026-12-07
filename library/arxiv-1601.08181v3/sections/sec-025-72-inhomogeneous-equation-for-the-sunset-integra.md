---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-025-72-inhomogeneous-equation-for-the-sunset-integra
section_title: "Inhomogeneous equation for the sunset integral"
section_number: 7.2
pages: 54-58
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
ysis of the 1-parameter familyE⊖
ε
→ P1, we write as usual{{ϕ(i)
0}6
i=1,ϕ 1}⊂K E (cf.
55
§5.4), and recall that on the Feynman locus,{{ϕ(i)
0}3
i=1,ϕ 1} furnish a basis for¯KE (cf.
§5.6). For the holomorphic period (abouts = 0), the usual residue computation yields
π0 =
ˆ
ϕ0
ω =
ˆ
ϕ(i)
0
ω (i = 1, 2, 3) (7.8)
=
∑
m≥0
sm

∑
|b|=m
ξb
(m
b
)2

 =:
∑
m≥0
smβm,
where
(m
b
)
= m!
b1!b2!b3! and the coeﬃcientsβm are generalized Apéry numbers. Writing
R = 1
2πiR{x,y} = 1
2πi log(x)dy
y− log(y)δTx for the regulator current onE∗
s, (5.20) gives
for i = 1, 2, 3
R(i)
0 =
ˆ
ϕ(i)
0
R = log
(
−ξ2
is
1−s ∑ξ2
i
)
+H(s), (7.9)
whereH is holomorphic (abouts = 0) and vanishes ats = 0. WriteLi := 2 log(ξi).
Interpreted as a 1-current onE\E0, R has coboundary
d[R] = 1
2πi
dx
x ∧ dy
y − (2πi)δTx∩Ty−
3∑
i=1
log
(
m2
i
m2
i−1
)
δqi×P1\{0}, (7.10)
where q1, q2, q3, p1, p2, p3 constitute the base locus of{Es}:
v
q
q
p
q
p
1
1 2
2 3
3
p
v
v
v
v
v
1
23
5
6
4
Es
So locally over any small diskU ⊂ P1 avoiding the discriminant locus ofε, writing
Pij → U for the 3-chain with boundary qj×U− qi×U (and ﬁbersPij), we may
construct the 1-current
ˆR :=R−{L 1δP23 +L2δP12 +L3δP31}− (2πi)δ∂−1(Tx∩Ty), (7.11)
which has d[ ˆR] = (2 πi)−1dx/x∧ dy/y. Notice that its restriction to ﬁbers Es is
closed.(16)
(16)The resulting family of classes inH 1(Es, C) are lifts of regulator classes inH 1(Es, C/Z(2)) for an
element ofCH 2(Es, 2) precisely when the ratiosξi/ξi−1 are roots of unity, but we will not need this.
56 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
Forξi all 1 (equal masses) ands /∈ [0, 1
9], we haveTx∩Ty∩Es =∅; moving theξi
in a small neighborhood of1, the “bad set”[0, 1
9] thickens slightly. TakingU in the
complement, we may ignore the last term of (7.11) for purposes of integrating over
ϕ(i)
0 . Recall from [DK] that ifϕi
0 are the cycles that (ats = 0) get pinched tovi,
s
ϕϕ
ϕ
ϕ ϕ
ϕ 0ϕ
23
4
5 6
1
1
00
0
0 0
PP
P
12
23
31
q
qq
1
2
3
E
then
ϕ(i)
0 =−ϕi
0 +ϕi+1
0 +ϕi−1
0 .
Together with (7.11), the resulting intersection numbers(17) ϕ(1)
0 ·P 23 = ϕ(2)
0 ·P 12 =
ϕ(3)
0 ·P 31 = 1 (all others zero) yieldˆ
ϕ(i)
0
ˆR =R(i)
0 −Li =: ˆR0, (7.12)
which according to (7.9) (or the closedness ofˆR|Es) is independent ofi. As suggested
by the picture, we can also choose thePij to avoidϕ1, and so
ˆR1 :=
ˆ
ϕ1
ˆR =R1. (7.13)
Next consider the interior product ofd[ ˆR] with a lift ofs d
ds: working overU,
2πi·d[ ˆR]⌟~s d
ds = dx
x ∧ dy
y⌟~s d
ds
=−ResE
(
dx
x ∧ dy
y ∧dlog(s−1−φ⊖)
)
⌟~s d
ds
restricts on ﬁbers to
−ResEs
(
dx
x ∧ dy
y ∧ −ds/s2
s−1−φ⊖
⌟~s d
ds
)
=ResEs
( dx
x ∧ dy
y
1−sφ⊖
)
= (2πi)ωs.
It follows that
∇δs[ ˆR|Es] = [ωs], (7.14)
(17)Here we are pairingH 1(E∗)∼=H1(E,{pi, qi}3
i=1) and H1(E∗).
57
which along with (7.12) implies that
R(i)
0 −Li (= ˆR0) = log(−s) +
∑
m>0
sm
mβm (7.15)
up to an additive constant. This constant is obviously zero by (7.9).
Now recall that the Feynman integral is given byI⊖(s) :=−sV⊖(s)
V⊖(s) =
ˆ
Tx∩Ty
dx
x ∧ dy
y
1−sφ⊖
=:
ˆ
Tx∩Ty
ˆωs. (7.16)
Writingıs : Es ↪→ P∆, andR = 1
2πiR{x,y} as above, we note thatd[ˆωs] = (2πi)2ıs
∗ωs
as a current, and that (onP∆)
d[ 1
2πiR] = 1
(2πi)2
dx
x ∧ dy
y −δTx∩Ty +{residue terms supported onD∆}.
Using integration by parts (for currents), we get that (7.16) becomes
1
2πi
ˆ
P∆
R∧d[ˆωs] = 2πi
ˆ
P∆
R∧ıs
∗ωs = 2πi
ˆ
Es
R|Es∧ωs. (7.17)
(Note that (7.17) isnot a truncated higher normal function in the sense of [DK], and
neither is⟨ ˆR|Es,ωs⟩ in (7.18) below.) Since∂−1(Tx∩Ty) in (7.11) avoidsε−1(U) (and
s∈U), we conclude that(18)
V⊖(s) =⟨ ˆR|Es, ˜ωs⟩ +
3∑
i=1
L˜π(i)
1 (s;ξ), (7.18)
where ˜ωs := (2πi)ωs, and
˜π(1)
1 :=
ˆ q3
q2
˜ωs, ˜π(2)
1 :=
ˆ q2
q1
˜ωs, ˜π(3)
1 :=
ˆ q1
q3
˜ωs. (7.19)
Note that the{qi} depend onξ, and that∑3
j=1 ˜π(j)
1 = ˜π1(= 2πiπ1).
Letθ =δ2
s +q1(s)δs +q0(s) be the Picard-Fuchs operator associated to{ωs}, so that
∇2
δs +f(s)∇δs +g(s) kills [ωs]. Using (7.14) and (7.6), we ﬁndδs⟨ ˆR,ω⟩ =⟨ ˆR,∇δsω⟩
and δ2
s⟨ ˆR,ω⟩ = (2πi)−1Y⊖(s) +⟨ ˆR,∇2
δsω⟩, which leads at once to the inhomogeneous
Picard-Fuchs equation:
Proposition 7.2. — We have
θ (V⊖(s)) =θ
(
−1
sI⊖(s)
)
=Y⊖(s) +
3∑
j=1
log(ξ2
j )νj(s), (7.20)
(18)Of course⟨ ˆR,ω⟩ means
´
Es
ˆR∧ω; we write it this way to emphasize that fact that two cohomology
classes are being paired.
58 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
where
νi(s) :=θ
(
˜π(i)
1 (s;ξ)
)
(7.21)
satisfy∑3
i=1νi = 0.
Remark 7.3. — (i) The functions in (7.21) belong to¯Q(s)∗, since the partial elliptic
integrals in (7.19) are the normal functions associated to globally well-deﬁned algebraic
0-cycles [qj+1]− [qj] on the family{Es}, and the section{˜ωs} of the relative canonical
bundle is deﬁned over¯Q.
(ii) The right-hand-side of (7.20) only depends ons and the mass ratios, since this
is true forνj and Y⊖; and we have∑3
j=1Ljνj = log(m2
2/m2
3)ν1 + log(m2
1/m2
3)ν2.
Remark 7.4. — Thecoeﬃcientsq1(s)andq0(s)arerespectivelygivenin(3.40)and(3.45).
An explicit expression for theνi(s) in some coordinate system is given in section (3.49).
In particular∏4
i=1(sµ2
i−1)(s2∏4
i=1µi−2s(ξ2
1 +ξ2
2 +ξ2
3) + 3)νi(s) = 12sci(s) withc1(s)
given in (3.51) and c2(s) given
in (3.52).
Remark 7.5. — One can also relate (7.17) directly to the elliptic dilogarithm. Noting
that up to coboundary−(2πi)R|Es≡ log(y)dx
x − (2πi) log(x)δTy, we get
I⊖(s) =−s
ˆ
Ty(∩Es)
log(x)˜ωs. (7.22)
Recalling that∂Ty = (y), this connects at once to the expression for the sunset integral
in (4.27) hence (3.79).
