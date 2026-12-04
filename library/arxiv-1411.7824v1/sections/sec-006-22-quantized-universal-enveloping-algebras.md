---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-006-22-quantized-universal-enveloping-algebras
section_title: "Quantized universal enveloping algebras"
section_number: 2.2
pages: 3-4
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
universal enveloping algebra associated with g. It is a unital associative algebra over Q(q)
with generators k±1
i ,e i,f i (i ∈I) and relations
kik−1
i =k−1
i ki = 1, k ikj =kjki,
kiejk−1
i =q⟨hi,αj ⟩
i ej, k ifjk−1
i =q−⟨hi,αj⟩
i fj, [ei,f j] = δi,j
ki −k−1
i
qi −q−1
i
,
1−ai,j∑
r=0
(−1)re(r)
i eje(1−ai,j −r)
i = 0,
1−ai,j∑
r=0
(−1)rf (r)
i fjf (1−ai,j −r)
i = 0 for i ⁄=j.
Here qi =q(αi,αi)/2, [m]i = (qm
i −q−m
i )/(qi −q−1
i ), [k]i! = ∏ k
m=1[m]i and X (k) =X k/[k]i!
for X ∈Uq. In this paper, we ﬁx a Hopf algebra structure on Uq by
∆( k±1
i ) = k±1
i ⊗k±1
i , ∆( ei) = ei ⊗ 1 +ki ⊗ei, ∆( fi) = fi ⊗k−1
i + 1 ⊗fi,
ε(k±1
i ) = 1, ε (ei) = 0, ε (fi) = 0,
S(k±1
i ) = k∓1
i , S (ei) = −k−1
i ei, S (fi) = −fiki.
Deﬁne subalgebras U ≥0
q ,U ≤0
q ,U ±
q ,U 0
q,U q(sl2,i) by
U ≥0
q := ⟨k±1
i ,e i |i ∈I⟩, U ≤0
q := ⟨k±1
i ,f i |i ∈I ⟩, U +
q := ⟨ei |i ∈I⟩, U −
q := ⟨fi |i ∈I⟩,
U 0
q := ⟨k±1
i |i ∈I⟩, U q(sl2,i) := ⟨ei,f i,k ±1
i ⟩.
Note that
U 0
q =
⨁
β∈Q
Q(q)kβ.
Here we denote kβ = ∏
i∈Ikmi
i for β = ∑
i∈Imiαi ∈Q. The multiplication of Uq induces
the following isomorphisms of vector spaces:
Uq ∼=U +
q ⊗U 0
q ⊗U −
q , U ≥0
q ∼=U +
q ⊗U 0
q, U ≤0
q ∼=U 0
q ⊗U −
q .
Forγ ∈Q+ := ⊕i∈I Z≥0αi, set
(
U ±
q
)
±γ :=
{
X ∈U ±
q
⏐⏐⏐kiXk −1
i =q±⟨hi,γ⟩
i X for every i ∈I
}
.
4 YOSHIHISA SAITO
Note that
U ±
q =
⨁
γ∈Q+
(
U ±
q
)
±γ.
We say a left Uq-module M is integrable if the following conditions are satisﬁed:
(a) M = ⨁
ν∈PMν where Mν :=
{
u ∈M
⏐⏐⏐kiu =q⟨hi,ν⟩
i u for every i ∈I
}
.
(b) For every ν ∈P , dim Q(q)Mν < ∞.
(c) For every i ∈I, M is a union of ﬁnite-dimensional left Uq(sl2,i)-modules.
For a right Uq-module M r, we deﬁne its integrability as similar as one of a left Uq-module
M . Let Oint(g) be the category of integrable left Uq-modules M such that, for every
u ∈ M , there exits an integer l ≥ 0 satisfying ei1 · · ·eilu = 0 for any i1, · · ·,i l ∈ I. It is
well-known that Oint(g) is a semisimple category and any simple object is isomorphi c to the
irreducible highest weight left Uq-moduleV (λ) with a dominant integral highest weight λ.
Similarly, let Oint(gopp) be the category of integrable right Uq-modules M r such that, for
everyv ∈M r, there exits an integer l ≥ 0 satisfying vfi1 · · ·fil = 0 for any i1, · · ·,i l ∈I.
The category Oint(gopp) is also semisimple and any simple object is isomorphic to th e
irreducible highest weight right Uq-module V r(λ) with a dominant integral highest weight
λ. Fix highest weight vectors uλ ∈V (λ) and vλ ∈V r(λ), respectively. Then, there exists
a unique bilinear form ⟨, ⟩ :V r(λ) ⊗V (λ) → Q(q) such that
⟨vλ,u λ⟩ = 1,
⟨vP,u ⟩ = ⟨v,Pu ⟩ for any v ∈V r(λ), u ∈V (λ) and P ∈Uq.
