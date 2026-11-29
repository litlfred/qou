---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-006-3-surreal-analytic-functions
section_title: "Surreal analytic functions"
section_number: 3
pages: 9-10
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
A real function is analytic at a point in its domain if there is a neighborhood of
the point in which it coincides with the limit of a power series. Such notion does not
generalize directly to surreal numbers, as No does not have a good notion of limit
for series. However, we can replace the limit with the natural notion of inﬁnite
sum from Deﬁnition 2.14.
This leads to a theory of “surreal analytic function”
developed in [All87]. In this section we isolate and extend some of those results in
a form suitable for our goals.
Inﬁnite sum bears some resemblance with the usual notion of absolute conver-
gence. On the one hand, like absolute convergence, it enjoys some good algebraic
properties, such as being independent on the “order” in which we sum the elements
of the family. On the other hand, it is not related to the order topology; for in-
stance, even if a family (xi)i∈I is summable, and (yi)i∈I is such that |yi| ≤|xi|, it
does not necessarily follow that (yi)i∈I is summable.
Lemma 3.1. Let (ai : i ∈I) be a summable family of surreal numbers. Then
for any partition I = F
j∈J Ij of the set I, each sum P
i∈Ij ai exists, the family
10
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
(P
i∈Ij ai : j ∈J) is summable, and
X
j∈J
X
i∈Ij
ai =
X
i∈I
ai.
Proof. Clearly, since (ai : i ∈I) is summable, so is each (ai : i ∈Ij) for j ∈J.
Moreover, it also follows easily that (P
i∈Ij ai : j ∈J) is summable, as each mono-
mial m in Supp(P
i∈Ij ai) must appear in Supp(ai) for some i ∈Ij. To check that its
sum is indeed equal to P
i∈I ai, for a given monomial m, let ai,mbe the coeﬃcient of
m in ai. Then the coeﬃcient of m in P
j∈J
P
i∈Ij ai is P
j∈J
P
i∈Ij ai,m = P
i∈I ai,m,
which in turn is the coeﬃcient of m in P
i∈I ai, proving the conclusion.
□
Corollary 3.2. Let (ai,j : (i, j) ∈I ×J) be a summable family of surreal numbers.
Then both P
i∈I
P
j∈J ai,j and P
j∈J
P
i∈I ai,j exist and
X
i∈I
X
j∈J
ai,j =
X
j∈J
X
i∈I
ai,j =
X
(i,j)∈I×J
ai,j.
Remark 3.3. The assumption of summability of (ai,j : (i, j) ∈I × J) is necessary,
or the equality may not hold. For instance, take ai,i = ω, ai,i+1 = −ω, and ai,j = 0
otherwise for i, j ∈N, which is clearly not summable. Then P
i∈N
P
j∈N ai,j = 0
while P
j∈N
P
i∈N ai,j = ω. Moreover, one of the two sums may not even exists; for
instance, P
i∈N
P1
j=0(−1)jω clearly exists and is equal to 0, while P1
j=0
P
i∈N(−1)jω
does not exist.
It can also happen that the two sums P
i
P
j and P
j
P
i ex-
ists and are equal, but the sum P
(i,j)∈I×J does not exists: take ai,i = 2ω and
ai+1,i = ai,i+1 = −ω, with all other terms ai,j being zero.
