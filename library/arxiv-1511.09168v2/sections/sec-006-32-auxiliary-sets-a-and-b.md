---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-006-32-auxiliary-sets-a-and-b
section_title: "Auxiliary sets A and B"
section_number: 3.2
pages: 7-8
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
We set ( x)+ = max(x, 0) so that ( x)+− (−x)+ = x holds.
Given an n-line state x∈ B(m) we attach to it the sets Ax andBx deﬁned by
Ax ={(i, a, k)| (i, a)∈ ZL× [1, n], 1≤ k≤ (xa
i+1− xa−1
i )+}, (3.6)
Bx ={(i, a, k)| (i, a)∈ ZL× [1, n], 1≤ k≤ (xa
i− xa+1
i+1 )+}, (3.7)
where the convention x0
i = xn+1
i = 0 for all i∈ ZL should be applied throughout.
Example 3.1. For x in (3.5) they read
Ax ={(1, 1, 1), (1, 1, 2), (1, 3, 1), (2, 1, 1), (2, 1, 2), (2, 1, 3),
(2, 2, 1), (2, 2, 2), (2, 3, 1), (3, 1, 1), (3, 1, 2), (3, 1, 3)},
Bx ={(1, 1, 1), (1, 1, 2), (1, 3, 1), (1, 4, 1), (1, 4, 2), (2, 3, 1),
(3, 1, 1), (3, 1, 2), (3, 2, 1), (3, 2, 2), (3, 2, 3), (3, 4, 1)}.
Example 3.2. Take
x =


0 0 1
2 1 0
2 0 2
1 1 4

∈ B6⊗ B4⊗ B3⊗ B1 = B(2, 1, 2, 1)
with ( n, L) = (4 , 3). Then we have
Ax ={(1, 1, 1), (2, 1, 1), (2, 1, 2), (2, 1, 3), (2, 1, 4), (2, 2, 1), (3, 1, 1)},
Bx ={(1, 1, 1), (1, 2, 1), (1, 3, 1), (1, 3, 2), (3, 1, 1), (3, 1, 2), (3, 4, 1)}.
The coincidence of the cardinality of Ax andBx in these example is not accidental.
Lemma 3.3. For any x∈ B(m), #Ax = #Bx holds.
8 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
Proof.
#Ax− #Bx =
∑
i∈ZL
n∑
a=1
(xa
i+1− xa−1
i )+−
∑
i∈ZL
n∑
a=1
(xa
i− xa+1
i+1 )+
=
∑
i∈ZL
n∑
a=0
(
(xa+1
i+1− xa
i )+− (xa
i− xa+1
i+1 )+
)
=
∑
i∈ZL
n∑
a=0
(xa+1
i+1− xa
i ) =
∑
i∈ZL
n∑
a=0
(xa+1
i − xa
i ) =
∑
i∈ZL
(xn+1
i+1− x0
i ) = 0 .
□
We introduce the auxiliary sets A andB by
A =
⨆
x∈B(m)
{x}×A x ={
(
x, (i, a, k)
)
| x∈ B(m), (i, a, k)∈A x},
B =
⨆
x∈B(m)
Bx×{ x} ={
(
(i, a, k), x
)
| x∈ B(m), (i, a, k)∈B x}.
The order of x and ( i, a, k) in the products is a matter of convention but taking them diﬀerent ly
as above helps to distinguish A andB. By Lemma 3.3 we know # A = #B.
