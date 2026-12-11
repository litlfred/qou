---
doc_id: arxiv-0912.3701v1
doc_title: "Representations of A-type Hecke algebras 1 Introduction"
section_id: sec-002-3-generalization-of-the-approach-of-1-to-the-hec
section_title: "Generalization of the approach of [1] to the Hecke algebra case"
section_number: 3
pages: 4-5
source_pdf: 0912.3701v1.pdf
source_sha256: 1328dea896226d71
toc_source: inferred
doc_brief: "Representations of A-type Hecke algebras 1 Introduction — We review some facts about the representation theory of the Hecke algebra."
---
Generalization of the approach of [1] to the Hecke
algebra case
Consider a subalgebra ˆH(i)
2
in HM+1 with generators yi, yi+1 and σi (for ﬁxed i ≤M). We
investigate representations of ˆH(i)
2
with diagonalizable yi and yi+1. Let e be a common
eigenidempotent of yi, yi+1: yie = aie, yi+1e = ai+1e. Then the left action of ˆH(i)
2
closes
on elements v1 = e and v2 = σie and is given by matrices:
σi =
 
0
1
1
q −q−1
!
, yi =
 
ai
−(q −q−1)ai+1
0
ai+1
!
, yi+1 =
 
ai+1
(q −q−1)ai+1
0
ai
!
;
(3.1)
ai̸ = ai+1 otherwise yi, yi+1 are not diagonalizable. The matrices yi, yi+1 (3.1) can be
simultaneously diagonalized by a similarity transformation y →V −1yV , where
V =
 
1
(q−q−1) ai+1
ai−ai+1
0
1
!
,
V −1 =
 
1
−(q−q−1) ai+1
ai−ai+1
0
1
!
.
As a result we obtain
σi =



−(q−q−1) ai+1
ai−ai+1
1 −(q−q−1)2 aiai+1
(ai−ai+1)2
1
(q−q−1) ai
ai−ai+1


, yi =
 
ai
0
0 ai+1
!
, yi+1 =
 
ai+1 0
0 ai
!
.
(3.2)
When ai+1 = q±2ai, the 2-dimensional representation (3.2) reduces to a 1-dimensional
representation with σi · e = ±q±1 e, respectively. We summarize the above results as (cf.
Proposition 4.1 [1]):
Proposition 3. Let Λ = (a1, . . . , ai, ai+1, . . . , aM+1) ∈Spec(y1, . . . , yM+1) be a possible
spectrum of the set (y1, . . . , yM+1) which corresponds to a primitive idempotent eΛ ∈HM+1.
Then ai = q2mi, where mi ∈Zi (see Prop. 2) and (a) ai̸ = ai+1 for i ≤M; (b) if
ai+1 = q±2ai then σi · eΛ = ±q±1eΛ; (c) if ai+1̸ = q±2ai then
Λ′ = (a1, . . . , ai+1, ai, . . . , aM+1) ∈Spec(y1, . . . , yM+1)
(3.3)
and the left action of the elements σi, yi, yi+1 in the linear span of vΛ = eΛ and vΛ′ =
σi eΛ + (q−q−1)ai+1
ai−ai+1
eΛ is given by (3.2).
Proposition 4. Consider the string Λ = (a1, . . . , an) of numbers ai = q2mi, where mi ∈Zi
(see Prop. 2). Then Λ = (a1, a2, . . . , an) ∈Spec(y1, y2, . . . , yn) iﬀΛ satisﬁes the following
conditions (z ∈Z)
(1)
a1 = 1 ;
(2)
aj = q2z ⇒{q2(z+1), q2(z−1)} ∩{a1, . . . , aj−1}̸ = Ø
∀j > 1 , z̸ = 0;
(3)
ai = aj = q2z (i < j) ⇒{q2(z+1), q2(z−1)} ⊂{ai+1, . . . , aj−1} .
(3.4)
4
Proof. The condition (1) is the identity y1 = 1. Conditions (2),(3) can be proven by
induction (see the proof of analogous Theorem 5.1 in [1]). To prove the condition (3) we
need the fact that the combinations (. . . , ai−1, ai, ai+1, . . .) = (. . . , a, q±2a, a, . . .) cannot
appear in Λ: the braid relation σiσi±1σi = σi±1σiσi±1 is incompatible with the values
σi = ±q±1, σi+1 = ∓q∓1 (see the condition (b) of Proposition 3).
•
Consider a Young diagram with M + 1 nodes. We place the numbers 1, . . . , M + 1
into the nodes of the diagram in such a way that these numbers are arranged along rows
and columns in ascending order in right and down directions. Such diagram is called a
standard Young tableau [ν]M+1. The standard Young tableau [ν]M+1 deﬁnes an ascending
set of standard tableaux: [ν]1 ⊂[ν]2 ⊂. . . ⊂[ν]M+1. In addition we associate a number
q2(n−m) (the ”content”) to each node of the standard Young tableau, where (n, m) are
coordinates of the node. Example:
✲
❄
n
m
1 1
2 q2
4 q4
6 q6
3q−2
5 1
8 q2
7q−4
(3.5)
In general, for the tableau [ν]M+1, the i-th node [ν]i\[ν]i−1 with coordinates (n, m) looks
like:
i
q2(n−m) .
Thus, to each standard Young tableau [ν]n one can associate a string
(a1, . . . , an) with ai = q2(n−m). E.g., a standard Young tableau (3.5) corresponds to a
string (1, q2, q−2, q4, 1, q6, q−4, q2). This string satisﬁes conditions of Prop. 3 and therefore
(1, q2, q−2, q4, 1, q6, q−4, q2) ∈Spec(y1, . . . , y8). This relation between contents of [ν]n and
elements of Spec(y1, . . . , yn) can be formulated as (cf. Prop. 5.3 [1]):
Proposition 5. There is a bijection between the set T(n) of the standard Young tableaux
with n nodes and the set Spec(y1, . . . , yn).
