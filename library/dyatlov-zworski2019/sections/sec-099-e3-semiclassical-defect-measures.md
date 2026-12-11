---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-099-e3-semiclassical-defect-measures
section_title: "E.3. Semiclassical defect measures"
section_number: null
pages: 574-577
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
In this section, we brieﬂy review the concept of semiclassical defect mea-
sures. We refer the reader to [Zw12, Chapter 5] for a comprehensive in-
troduction. We use the class Ψcomp
h
of compactly supported and compactly
microlocalized semiclassical pseudodiﬀerential operators, introduced in Def-
inition E.28.
DEFINITION E.41 (Semiclassical measures). Let M be a manifold
with a ﬁxed volume form and consider sequences
hj →0,
uj ∈D′(M).
Let µ be a nonnegative Radon measure on T ∗M. We say that uj converges
to µ in the sense of semiclassical measures, if for all A = A(h) ∈Ψcomp
h
(M),
(E.3.1)
⟨A(hj)uj, uj⟩L2(M) →
Z
T ∗M
σh(A) dµ.
THEOREM E.42 (Existence of semiclassical measures). Assume
that hj →0, uj ∈D′(M) are sequences such that for some N,
(E.3.2)
∥χuj∥H−N
hj
≤Cχ
for all χ ∈C∞
c (M)
with the constant Cχ depending on χ but not on j.
Then there exists a
subsequence {jk} such that ujk converges to some measure µ on T ∗M.
REMARK. One cannot a priori guarantee that (E.3.1) holds for all A ∈
Ψ0
h(M), even if M is compact and ∥uj∥L2(M) ≤C. In fact, having ∥uj∥L2(M) =
1 does not imply that µ is a probability measure – see Exercise E.22.
Proof. 1. Fix a quantization procedure Oph = OpM
h , see Proposition E.15.
To prove (E.3.1) it is enough to show that for all a ∈C∞
c (T ∗M) we have
(E.3.3)
Ij(a) →
Z
T ∗M
a dµ
where
Ij(a) := ⟨Ophj(a)uj, uj⟩.
Indeed, let A ∈Ψcomp
h
(M) and put a := σh(A).
Then a ∈C∞
c (T ∗M)
and A = Oph(a)+O(h)Ψcomp
h
(M). Since operators in Ψcomp
h
(M) are bounded
H−N
h,loc(M) →HN
h,comp(M) uniformly in h, we see that ⟨A(hj)uj, uj⟩= Ij(a)+
O(hj), implying (E.3.1).
2. For each compact set K ⊂T ∗M there exists a constant CK such that we
have the following bound for all a ∈C∞
c (T ∗M) with supp a ⊂K:
(E.3.4)
lim sup
j→∞
|Ij(a)| ≤CK sup |a|.
E.3. SEMICLASSICAL DEFECT MEASURES
575
Indeed, there exists χ ∈C∞
c (M) depending only on K such that Oph(a) =
χ Oph(a)χ. Denote vj := Ophj(⟨ξ⟩−N)χuj ∈L2
comp(M). Then
Oph(a) = Oph(⟨ξ⟩−N)∗Oph(⟨ξ⟩2Na) Oph(⟨ξ⟩−N) + O(h)H−N
h
→HN
h ,
∥vj∥L2 ≤C∥χuj∥H−N
hj
≤C.
Therefore
(E.3.5)
|Ij(a)| = |⟨Ophj(⟨ξ⟩2Na)vj, vj⟩| + O(hj)∥χuj∥2
H−N
hj
≤C sup |⟨ξ⟩2Na| + Ch1/2
j
where the last inequality follows from Proposition E.24. This implies (E.3.4).
3. We now follow the proof of [Zw12, Theorem 5.2] which we brieﬂy review
here. Let {aℓ} ⊂C∞
c (T ∗M) be a countable set which is dense in the space
Cc(T ∗M) of compactly supported continuous functions with the sup-norm.
For each ℓ, the sequence Ij(aℓ) is bounded by (E.3.4). Using a diagonal
argument we extract a subsequence {jk} such that Ijk(aℓ) converges as k →
∞for each ℓ. By (E.3.4) we see that for each a ∈C∞
c (T ∗M) and ℓ
lim sup
k,k′→∞
|Ijk(a) −Ijk′(a)| ≤lim sup
k,k′→∞
|Ijk(aℓ) −Ijk′(aℓ)| + C sup |a −aℓ|,
where C does not depend on ℓ, as long as supp aℓis contained in a ﬁxed
compact set. Therefore Ijk(a) is a Cauchy sequence. Denote
I(a) := lim
k→∞Ijk(a) ∈C,
a ∈C∞
c (T ∗M).
4. The map I is a linear functional on C∞
c (T ∗M) and (E.3.4) implies that
|I(a)| ≤CK sup |a|
when
supp a ⊂K.
We have I(a) ∈R if a is real-valued as follows from the fact that Oph(a)∗=
Oph(a) + O(h)H−N
h
→HN
h . Moreover, I(a) ≥0 if a ≥0 as follows from the
sharp G˚arding inequality, Proposition E.23. Thus I(a) extends to a nonnega-
tive continuous linear functional on Cc(T ∗M), and by a Riesz representation
theorem there exists a Radon measure µ on T ∗M such that
I(a) =
Z
T ∗M
a dµ
for all
a ∈C∞
c (T ∗M).
We thus obtain (E.3.3) for the subsequence {jk}.
□
We now study semiclassical measures associated to solutions of pseudo-
diﬀerential equations
(E.3.6)
P(hj)uj = fj
576
E. SEMICLASSICAL DEFECT MEASURES
where P = P(h) ∈Ψk
h(M) is properly supported. The ﬁrst result, similar
to [Zw12, Theorem 5.3], gives a support property under the assumption
that fj = o(1):
THEOREM E.43 (Support of semiclassical measures). Assume that
(E.3.1), (E.3.2), (E.3.6) hold and there exists N such that
(E.3.7)
∥χfj∥H−N
hj
= o(1)
as j →∞
for all
χ ∈C∞
c (M).
Then the support of the measure µ is contained in {σh(P) = 0}, that is
(E.3.8)
µ({σh(P)̸ = 0}) = 0.
Proof. We have for each A ∈Ψcomp
h
(M), by (E.3.2) and (E.3.7),
⟨APuj, uj⟩= ⟨Afj, uj⟩→0
as j →∞.
On the other hand, AP ∈Ψcomp
h
(M), so by (E.1.43) we have
⟨APuj, uj⟩→
Z
T ∗M
σh(A)σh(P) dµ.
It follows that for each a ∈C∞
c (T ∗M)
Z
T ∗M
σh(P)a dµ = 0,
which immediately implies (E.3.8).
□
The next statement, which is a generalization of [Zw12, Theorem 5.4],
in particular shows that when P ∗= P and fj = o(hj), the measure µ is
invariant under the Hamiltonian ﬂow of σh(P):
THEOREM E.44 (Semiclassical measures and Hamiltonian ﬂow).
Assume that (E.3.1), (E.3.2), (E.3.6) hold, p := σh(P) is real-valued, and
for some N
(E.3.9)
∥χfj∥H−N
hj
= O(hj)
as j →∞
for all
χ ∈C∞
c (M).
Then for every compact set K ⊂T ∗M there exists a constant CK such that
for all a ∈C∞
c (T ∗M) with supp a ⊂K
(E.3.10)

Z
T ∗M
Hpa dµ

 ≤CK sup |a|.
Under the stronger assumption that ∥χfj∥H−N
hj
= o(hj), we have
(E.3.11)
Z
T ∗M
(Hpa + 2ba) dµ = 0
for all
a ∈C∞
c (T ∗M),
where b := σh(h−1 Im P) and Im P := 1
2i(P −P ∗) ∈hΨk−1
h
(M).
