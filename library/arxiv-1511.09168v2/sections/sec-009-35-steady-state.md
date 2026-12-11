---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-009-35-steady-state
section_title: "Steady state"
section_number: 3.5
pages: 10-10
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
its probability distribution.
Theorem 3.6. The stationary probability distribution of the n-line process is uniform. Namely
µ(x) is independent of x∈ B(m).
Proof. Since the steady state is unique, it suﬃces to show that the total r ate Pin jumping into a
given state x is equal to the total rate Pout jumping out of it under the uniform choice µ(x) = µ.
One has Pout = (#Ax)µ(x) = (#Ax)µ. One the other hand, Pin is calculated as
Pin =
∑
y∈B(m)
∑
(i,a,k)∈Ay
θ(T k
i,a(y) = x)µ(y)
= µ
∑
(y,(i,a,k))∈A
∑
(j,b,l)∈Bx
θ
(
T :
(
y, (i, a, k)
)
↦→
(
(j, b, l), x
))
= µ
∑
(j,b,l)∈Bx
∑
(y,(i,a,k))∈A
θ
(
S :
(
(j, b, l), x
)
↦→
(
y, (i, a, k)
))
= µ
∑
(j,b,l)∈Bx
1 = (#Bx)µ = (#Ax)µ,
where the last equality is due to Lemma 3.3. □
We summarize the result as
Corollary 3.7 (Steady state of n-line process) .
HLP|Ω( m)⟩ = 0, |Ω( m)⟩ =
∑
x∈B(m)
|x⟩.
