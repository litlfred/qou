---
doc_id: arxiv-1601.08181v3
doc_title: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL"
section_id: sec-019-62-the-quantum-z-variation-of-hodge-structure
section_title: "The quantum Z-variation of Hodge structure"
section_number: 6.2
pages: 41-45
source_pdf: arxiv-1601.08181v3.pdf
source_sha256: 85aaa63b54897a5c
toc_source: outline
doc_brief: "LOCAL MIRROR SYMMETRY AND THE SUNSET FEYNMAN INTEGRAL — — We study the sunset Feynman integral deﬁned as the scalar two-point self-energy at two-loop order in a two dimensional space-time."
---
and [Ir, §5], we now introduce a weight 3 variation of Hodge structure on VO =
V ⊗O ((∆∗)r−1), where the ∆∗ are punctured disks with coordinates qj = e2πiτj,
j = 0,...,r − 2. (Writeκ : Hr−1→ (∆∗)r−1 for the obvious map sendingτ↦→q.) The
Hodge ﬁltration is straightforward, given by
FpVO :=⊕a≥pH3−a,3−a(X◦)O,
42 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
so that 1X◦ = [X ◦](⊗1) generates F 3. The polarization is just (A, B) :=
(−1)
1
2 deg A ´
X◦ A· B.
Let ˜Nˆk denotethegenus-zeroGromov-Witteninvariantfortheclass Cˆk :=∑r−2
𝓁=0k𝓁C𝓁∈
H2(X◦, Z), for anyˆk = (k0,k )∈ Zr−1
≥0 . Using the Gromov-Witten prepotential
Φ := (2πi)3
6
ˆ
X◦
(r−2∑
j=0
τjJj
)3
+
∑
k⁄=0
˜Nˆkq
ˆk, (6.11)
we deﬁne the quantum product “∗” onVO to be cup product on the last subsection’s
basis (⊗1) except for
Ji∗Jj := 1
(2πi)3
r−2∑
𝓁=0
Φ′′′
ij𝓁C𝓁 =Ji·Jj +h.o.t.(q).
where h.o.t.(q) denote higher order term in theq expansion. Here Φ′′′
ij𝓁 = ∂i∂j∂𝓁Φ,
where ∂i := ∂
∂qi
.
The (C-)local system VC⊂VO is then given by the kernel of
∇ := idV⊗d +
r−2∑
i=0
(Ji∗)⊗dτi,
with monodromy logarithms
Ni = log(Ti) =−2πiResqi=0(∇) =−Ji· ( ) (6.12)
about the coordinate axes. A basis of∇-ﬂat sections is given by the map
σ : B→ Γ(Hr−1,κ∗VC)
sending



p↦→p
Ci↦→Ci−τip
Ji↦→Ji− 1
(2πi)3
∑
j Φ′′
ijCj + 1
(2πi)3 Φ′
ip
X◦↦→ X◦−∑
iτiJi− 1
(2πi)3
∑
i
(
Φ′
i−∑
jτjΦ′′
ij
)
Ci
+ 1
(2πi)3
(
2Φ−∑
jτjΦ′
j
)
p.
(6.13)
To deﬁne Iritani’s integral local systemVZ⊂ VC, we will need his “square root of
the Todd class”
ˆΓ(X◦) := exp
(
− 1
24ch2(X◦)− 2ζ(3)
(2πi)3ch3(X◦)
)
∈K0(X◦).
43
In general, for a toric varietyPΣ deﬁned by a simplicial fanΣ,
ci(PΣ) =
∑
τ∈Σ(i)
Zτ
where Σ(i) denotes thei-dimensional cones ofΣ andZτ is the (codimension-i) intersec-
tion of the divisors ofPΣ dual to the generators ofτ. Applying this toP ˆ∆ and pulling
back to X◦,
ı∗c(P ˆ∆) = 1 +
(
D′ +D′′ +
r∑
i=0
Di
)
+
(
(11r◦ +r)C0 + 12
r∑
i=1
Ci
)
+ 6(r +r◦)p
while
ı∗c(O(X◦)−1) = 1− 6
r∑
i=0
Di + 36
(
r◦C0 +
r∑
i=1
Ci
)
− 216r◦p.
(Remark that∑r
i=1Ci =∑r−2
i=1αi
0Ci by (6.6).) This yields
c(X◦) =ı∗c(P ˆ∆)·c(O(X◦))−1 = 1 +
(
(11r◦ +r)C0 + 12
r∑
i=1
Ci
)
− 60r◦p,
hence 


ch(X◦) = 3− (12∑r
i=1Ci + (11r◦ +r)C0)− 30r◦p
td(X◦) = 1 +
(∑r
i=1Ci + 1
12(11r◦ +r)C0
)
ˆΓ(X◦) = 1 +
( 1
2
∑r
i=1Ci + 1
24(11r◦ +r)C0
)
+ 60ζ(3)
(2πi)3r◦p.
(6.14)
The Z-local system (or rather itsκ∗-pullback) is then deﬁned by the image of
γ : Knum
0 (X◦) → Γ(Hr−1,κ∗VC)
ξ ↦→ σ(ˆΓ(X◦)·ch(ξ)). (6.15)
The role of theˆΓ-class is tied to the Mukai pairing⟨,⟩ : Knum
0 (X◦)×Knum
0 (X◦)→ Z,
deﬁned (on the level of vector bundles) by
⟨ξ,ξ′⟩ :=
ˆ
X
ch(ξ∨⊗ξ′)·td(X◦). (6.16)
Iritani’s result that
(γ(ξ),γ (ξ′)) =⟨ξ,ξ′⟩ (6.17)
implies the integrality of(, ) on VZ, and the integrality of monodromy follows from
Ti(γ(ξ)) =γ(O(−Ji)⊗ξ). (6.18)
The “period” of the(3, 0)-section [X◦]⊗ 1 against the integral classγ(ξ) is
ΠA
ξ (q) :=⟨1X◦,γ (ξ)⟩ = coeﬃcient of[p] in γ(ξ). (6.19)
44 SPENCER BLOCH, MATT KERR & PIERRE V ANHOVE
To computeγ or the Mukai pairing, we ﬁrst ﬁnd the Chern characters of various
skyscraper sheaves by resolving them by vector bundles, e.g.
OJi =O−O (−Ji), OCi =O−O (−Di)−O (−D0) +O(−(D0 +Di)),
and usingch(O(D)) =eD for any divisorD. Writing𝓁i
j := (Ci·Dj) (i,j = 0,...,r ),(11)
this gives
ch(Op) =p, ch (OX◦) = X◦,
ch(OC0) =C0, ch (OCj) =Cj + 1
2(dj−𝓁j
j)p,
ch(OJ0) =J0− 1
2(r◦C0 + Σr
i=1Ci) + r◦
6p, ch (OJj) =Jj− 1
2αj
jC0,
ch(OD0) =D0 + 1
2Σr
i=1Ci +p, ch (ODj) =Dj + 1
2C0.
In particular, we ﬁnd that a Mukai-symplecitic basis{ξk}2r
k=1 of Knum
0 (X◦)Q (hence,
applying γ, a symplectic basis ofVQ), with(12)
⟨ξk,ξk′⟩ =

 0 1
δij
−δij
−1 0

, (6.20)
is given by



ξ1 =OX◦
ξ2 =OJ0 + 1
4
∑r−2
j=1(αj
0−αj
j)OCj
−
(
13r◦+r
12 + 1
2
∑r−2
j=1(αj
0−αj
j)(dj−𝓁j
j)
)
Op
ξ2+j =OJj + 1
4(αj
j−αj
0)OC0−αj
0Op (j = 1,...,r − 2)
ξr+1 =−OC0
ξr+j+1 =−OCj + 1
2(dj−𝓁j
j)Op (j = 1,...,r − 2)
ξ2r =Op.
(6.21)
However, the basis given by the skyscraper sheaves themselves is adequate for purposes
of analyzing monodromy. We shall also have use for the partial basis



ˆξD0 =OD0 + 1
2
∑r−2
j=1αj
0Cj +
(
− 15r◦+r
24 + 1
4
∑r−2
j=1αj
0(𝓁j
j +dj)
)
Op
−ˆξCj =ξr+j+1 (j = 0,...,r = 2)
ˆξp =Op
(6.22)
later on. It satisﬁes
ch(ˆξD0)· ˆΓ =D0, ch (ˆξCj)· ˆΓ =−Cj, ch (ˆξp)· ˆΓ =p,
(11)note 𝓁i
0 =di
(12)in the matrix,i and j run from 0 to r− 2
45
which implies
γ(ˆξD0) =σ(D0), γ (ˆξCj) =−σ(Cj), γ (ˆξp) =σ(p). (6.23)
In particular, we have
ΠA
ˆξCj
=τj and ΠA
ˆξp
≡ 1. (6.24)
In the sequel theZ-variation of Hodge structure(VZ,VO,F•) constructed above will
be denotedVA.
