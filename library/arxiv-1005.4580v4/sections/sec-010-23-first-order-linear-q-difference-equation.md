---
doc_id: arxiv-1005.4580v4
doc_title: "THE DEGREE OF A q-HOLONOMIC SEQUENCE IS A QUADRATIC QUASI-POLYNOMIAL"
section_id: sec-010-23-first-order-linear-q-difference-equation
section_title: "First order linear q-difference equation"
section_number: 2.3
pages: 9-10
source_pdf: 1005.4580v4.pdf
source_sha256: 1005295c08740ce6
toc_source: outline
---
q-diﬀerence equation
fn+1(q) −b(qn,q )fn(q) = 0
where b(M,q ) ∈K((M )). If b(M,q ) = M γc(M,q ) where c(M,q ) ∈K[[M ]] and c(0,q ) ⁄= 0 the substitution fn(q) =
qn2γ/ 2c(0,q )ngn(q) gives the equation
(14) gn+1(q) −a(qn,q )gn(q) = 0
where a(M,q ) = qγ/ 2 c(M,q )
c(0,q ) ∈K[[M ]] satisﬁes a(0,q ) = 1. A solution to Equation ( 14) is
fn(q) = a(q,q )a(q2,q )...a (qn−1,q )
=
∏ ∞
k=1a(qk,q )
a(qn,q )a(qn+1,q )...
Now
a(M,q ) = 1 −
∞∑
k=1
M kak(q)
10 STA VROS GAROUF ALIDIS
where ak(q) ∈K, implies that
1
a(M,q ) = 1 +
∞∑
l=1
( ∞∑
k=1
M kak(q)
)l
∈uK[[u]]
Consequently,
(15) f (M,q ) = 1∏ ∞
i=0a(Mq i,q ) ∈K[[M ]]
Let us now match this solution with a WKB sum. Consider
f (u,q ) =
∞∑
k=0
φk(q)uk ∈K[[u]]
where φ0 = 1 and substitute into the equation
f (uq,q ) −a(u,q )f (u,q ) = 0
we obtain an equation in the ring K[[u]]. The vanishing of the coeﬃcient of uk gives
φk = 1
1 −qk
k∑
i=1
aiφk−i
Thus the WKB solution matches exactly the solution ( 15) for the ﬁrst-order regular singular equation ( 14).
