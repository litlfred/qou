---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-017-51-crystalline-corner-transfer-matrix
section_title: "Crystalline corner transfer matrix"
section_number: 5.1
pages: 18-19
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
the sector S(m) has the form (2.8). Theorem 4.8 tells that the steady state proba bility therein is
expressed as
P(σ ) = #{x∈ B(m)| π(x) = σ}. (5.1)
Example 5.1. Consider 3-TAZRP on Z3 in the sector S(1, 2, 1). Example 2.1 tells P(1, 2, 23) = 5,
where (1 , 2, 23) is multiset representation. In fact there are exactly 5 element s in B(1, 2, 1) which
are mapped by π to (1 , 2, 23). In the notation (3.5) they are given by


1 0 0
3 0 0
1 1 2

 ,


0 1 0
3 0 0
1 1 2

 ,


0 0 1
3 0 0
1 1 2

 ,


0 1 0
2 0 1
1 1 2

 ,


0 0 1
2 0 1
1 1 2

 .
MULTISPECIES TAZRP I 19
From (4.5) we see ϕ◦ π = π1⊗···⊗ πn. Thus the condition π(x) = σ in (5.1) is equivalent to
π1(x)⊗···⊗ πn(x) = ϕ(σ ) = ϕ1(σ )⊗···⊗ ϕn(σ ). Therefore (5.1) is rewritten as
P(σ ) = #{x∈ B(m)| πa(x) = ϕa(σ ),∀a∈ [1, n]}. (5.2)
To proceed we ﬁnd it convenient to generalize the vertex diagram (4 .3) for R = Rℓ,m naturally to
arbitrary edge states a = (a1, . . . , aL), i = (i1, . . . , iL)∈ Bℓ and b = (b1, . . . , bL), j = (j1, . . . , jL)∈
Bm as
i a
j
b
✲✻ = Ra,b
i,j =
{
1 if R(i⊗ j) = b⊗ a,
0 otherwise .
(5.3)
By the deﬁnition Ra,b
i,j = 0 unless a + b = i + j. This property generalizing the ice rule in the
six-vertex model [1] will be referred to as the weight conservation . The matrix element Ra,b
i,j is
nothing but the Boltzmann weight of the local vertex conﬁguration at q = 0. Concatenations of
the vertices in diagrams are naturally interpreted as conﬁguration sums. With this convention we
have
Theorem 5.2 (Corner transfer matrix formula) . The steady state probability P(σ ) of n-TAZRP
in the sector S(m) is expressed as
P(σ ) =
∑
x1⊗···⊗xn∈B(m) ✲
✲
✲
x1 x2··· xn
ϕn(σ )
.....
ϕ2(σ )
ϕ1(σ )
.....
The right hand side stands for the conﬁguration sum under the boundary condition speciﬁed by
ϕ1(σ ), . . . , ϕn(σ ).
Proof. Follows from (5.2) and (4.10). □
Example 5.3. Consider the 3-TAZRP on Z3 in the sector S(1, 2, 1), which is the same as Example
5.1. We have ϕ(1, 2, 23) = 112 ⊗ 012⊗ 001 according to the rule illustrated in Example 4.2. By
using them as the boundary condition, P(1, 2, 23) = 5 is derived as the following sum corresponding
to the 5 elements x1⊗ x2⊗ x3∈ B(1, 2, 1) in Example 5.1.
✲
✲
✲
uw
012
001
111
400
112 300 100
+
✲
✲
✲
uw
012
001
111
310
112 300 010
+
✲
✲
✲
uw
012
001
111
301
112 300 001
+
✲
✲
✲
vw
012
001
111
211
112 201 010
+
✲
✲
✲
vw
012
001
111
202
112 201 001
Here we have set u = 400∈ B4, v = 301∈ B4 and w = 001∈ B1.
