---
doc_id: arxiv-1411.7824v1
doc_title: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS"
section_id: sec-014-34-rtt-relations-ii
section_title: "RTT relations II"
section_number: 3.4
pages: 9-10
source_pdf: arxiv-1411.7824v1.pdf
source_sha256: 80d75f0092ae4a1a
toc_source: outline
doc_brief: "QUANTIZED COORDINATE RINGS, PBW-TYPE BASES AND q-BOSON ALGEBRAS — In [KOY], Kuniba, Okado and Yamada proved that the transitio n matrix of PBW-type bases of the positive-half of the quantized univ"
---
σiei = Φ(v̟iei ⊗uw0̟i) and τifi = Φ(vw0̟i′fi ⊗u̟i′ ).
In this subsection, we try to compute the commutations for σiei and τifi by using the
RTT relations (3.2.4).
Proposition 3.4.1. Forv ∈V r(µ)ξ and u ∈V (µ)ν , the following equalities hold in Aq:
(σiei)Φ(v ⊗u) −q(w0̟i,ν)−(̟i−αi,ξ)Φ(v ⊗u)(σiei) = −(qi −q−1
i )σiΦ(vei ⊗u), (3.4.1)
Φ(v ⊗u)(τifi) −q(̟i′ ,ν)−(w0̟i′ +αi,ξ)(τifi)Φ(v ⊗u) = −(qi −q−1
i )Φ(vfi ⊗u)τi. (3.4.2)
Proof. Since (3.4.2) is obtained by the similar argument as (3.4.1) , we only give a proof
of (3.4.1). Let us consider the case that λ = ̟i in (3.2.4). Take bases {v̟i
s }1≤s≤Ni of
V r(̟i), {u̟i
k }1≤k≤Ni of V (̟i), {vµ
t }1≤t≤Nµ of V r(µ) and {uµ
l }1≤l≤Nµ of V (µ), so that
v̟i
1 = v̟i,v ̟i
2 = v̟iei,u ̟i
Ni = uw0̟i. Here Ni = dim V r(̟i) = dim V (̟i) and Nµ =
dimV r(µ) = dim V (µ), respectively. In addition, we assume vµ
t =v, u µ
l =u for some t
and l. Under the convention above, we have
σi =ϕ̟i
1,Ni, σ iei =ϕ̟i
2,Ni, Φ(v ⊗u) = ϕµ
t,l.
If vei = 0, then Φ( vei ⊗u) = 0, of course. Otherwise, without loss of generality, we ca n
take a base {vµ
t }1≤t≤Nµ of V r(µ) so that vµ
t+1 =vei. Then we have
Φ(vei ⊗u) = ϕµ
t+1,l.
Thus, (3.4.1) can be reformulated as
{
q(̟i−αi,ξ){
ϕ̟i
2,Niϕµ
t,l + (qi −q−1
i )ϕ̟i
1,Niϕµ
t+1,l
}
=q(w0̟i,ν)ϕµ
t,lϕ̟i
2,Ni if vei ⁄= 0,
q(̟i−αi,ξ)ϕ̟i
2,Niϕµ
t,l =q(w0̟i,ν)ϕµ
t,lϕ̟i
2,Ni if vei = 0. (3.4.3)
In the following, we will prove (3.4.3). By (3.2.1) and (3.2. 3), we have
R(u̟i
Ni ⊗uµ
l ) = q(w0̟i,ν)u̟i
Ni ⊗uµ
l
Therefore we have
Rst,Nil =q(w0̟i,ν)δs,Niδt,l. (3.4.4)
On the other hand, by the same formulae, we have
(v̟i
2 ⊗vµ
t )R = (v̟iei ⊗vµ
t )R
=q(̟i−αi,ξ)(v̟iei ⊗vµ
t ) expqi
(
(qi −q−1
i )fi ⊗ei
)
=q(̟i−αi,ξ)(
v̟i
2 ⊗vµ
t + (qi −q−1
i )v̟i
1 ⊗vµ
tei
)
.
10 YOSHIHISA SAITO
Therefore we have
R2t,kl =
{
q(̟i−αi,ξ)(
δk,2δt,l + (qi −q−1
i )δk,1δt+1,l
)
if vei ⁄= 0,
q(̟i−αi,ξ)δk,2δt,l if vei = 0. (3.4.5)
By substituting (3.4.4) and (3.4.5) to (3.2.4) with s = 2 and k =Ni, we have (3.4.3). □
The following corollary is an immediate consequence of Prop osition 3.3.2, 3.3.4 and
3.4.1.
Corollary 3.4.2. The following formulae hold in (Aq)S :
(σiei)σ−1
i Φ(v ⊗u) −q⟨hi,ξ⟩
i Φ(v ⊗u)(σiei)σ−1
i = (1 −q2
i )Φ(vei ⊗u),
Φ(v ⊗u)(τifi)τ −1
i −q−⟨hi,ξ⟩
i (τifi)τ −1
i Φ(v ⊗u) = −(qi −q−1
i )Φ(vfi ⊗u).
