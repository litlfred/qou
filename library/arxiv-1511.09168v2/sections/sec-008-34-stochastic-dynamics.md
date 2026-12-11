---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-008-34-stochastic-dynamics
section_title: "Stochastic dynamics"
section_number: 3.4
pages: 9-10
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
(
x, (i, a, k)
)
↦→
(
(i, c, l), y
)
in (3.8), we
write the uniquely determined element y ∈ B(m) as y = T k
i,a(x). In this way we have the
10 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
deterministic evolution T k
i,a on B(m) such that
T :
(
x, (i, a, k)
)
↦→
(
(i, c, l), T k
i,a(x)
)
. (3.11)
It is deﬁned for each ( i, a, k)∈A x. For a later convenience we also set
T k
i,a(x) = x if ( i, a, k)⁄∈Ax. (3.12)
Given x = ( xa
i ) ∈ B(m), suppose that t := xa
i+1− xa−1
i ≥ 1 so that Ax (3.6) contains
(i, a, 1), (i, a, 2), . . . ,(i, a, t). Then it is easy to see T k
i,a(x) = ( T 1
i,a)k(x) for k∈ [1, t].
By the n-line process with prescribed multiplicity m, we mean the stochastic process on B(m)
in which each state x∈ B(m) undergoes the time evolution T k
i,a with an equal transition rate for
all ( i, a, k)∈A x. Let ⨁
x∈B(m) C|x⟩ be its space of states having the basis {|x⟩} labeled with
x = (xa
i )∈ B(m) (3.4). By the deﬁnition, the Markov matrix of the n-line process (LP) reads as
HLP =
∑
i∈ZL
n∑
a=1
∑
k≥1
(T k
i,a− 1), (3.13)
which is convergent owing to (3.12).
