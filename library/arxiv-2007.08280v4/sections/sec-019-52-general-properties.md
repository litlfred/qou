---
doc_id: arxiv-2007.08280v4
doc_title: "EXPONENTIAL PERIODS AND O-MINIMALITY"
section_id: sec-019-52-general-properties
section_title: "General properties"
section_number: 5.2
pages: 30-32
source_pdf: 2007.08280v4.pdf
source_sha256: c482d3abac6921cb
toc_source: outline
---
Deﬁnition 5.4. A generalised naive exponential period overk is a complex
number of the form ∫
G
e−fω
where G⊂ Cn is a pseudo-oriented closed k0-semi-algebraic subset, ω is a
rational algebraic diﬀerential form on An
k that is regular on G and f is a
rational function on An
k such thatf is regular and proper onG and, moreover,
the closure of f(G) in ˜P1 is contained in B◦ = C∪{s∞| s∈S1,ℜ(s)> 0}.
We denote byPgnv(k) the set of generalised naive exponential periods.
We are going to show in Corollary 5.12 that these generalised naive expo-
nential periods converge absolutely. For the rest of this se ction we assume
absolute convergence. The assumption G⊂ Cn is surprising when compar-
ing to the literature on ordinary periods, see Remark 5.9 bel ow.
Lemma 5.5. Naive exponential periods are generalised naive exponenti al
periods.
Proof. The condition f(G)⊂ Sr,s from Deﬁnition 0.2 implies f(G)⊂ B◦.
□
Lemma 5.6. The setsPnv(k) andPgnv(k) are ¯k-algebras. Moreover,Pnv(k) =
Pnv(¯k) andPgnv(k) =Pgnv(¯k).
Proof. The arguments are the same for both notions. We formulate it f or
naive exponential periods.
For the ﬁrst statement we use the same argument as forf = 0, see [HMS17,
Proposition 12.1.5].
We give the argument for the second. Let L/k be a ﬁnite subextension
of ¯k/k. Since k is algebraic over k0, the extension L/L0 with L0 = L∩ R
is also algebraic. Hence, Pnv(¯k) = ⋃
L/kPnv(L) where L runs through all
ﬁnite subextensions of ¯k/k. Thus it suﬃces to show that Pnv(k) =Pnv(L)
for L/k ﬁnite.
As L/k is separable, we have L∼= k[T ]/P for an irreducible polynomial
P . This equation deﬁnes Spec( L) ⊂ A1 over k. More generally, An
L =
An×Spec(k) Spec(L) can be understood as an aﬃne k-varity contained in
An+1
k . We call it ˜A. Then
˜A×k C =
⋃
σ:L→C
An
C
EXPONENTIAL PERIODS AND O-MINIMALITY 31
where σ runs through all embeddings of L into C ﬁxing k. If
∫
G e−fω is
a naive exponential period over L, then f and ω are deﬁned over k when
viewed on ˜A⊂ An+1
k . The extension L0/k0 is algebraic, hence every L0-
semi-algebraic set is also k0-semi-algebraic. □
In particular, we can move between k, ¯k, ¯k∩ R and k0 = k∩ R with-
out changing the set of naive exponential or generalised exp onential naive
periods.
Lemma 5.7. Letk =k0⊂ R. The following are equivalent for α∈ C:
(1) The number α is a naive exponential period over k.
(2) It can be written as
α =
∫
G
e−fω
with G ⊂ Rn a pseudo-oriented closed k-semi-algebraic subset of
dimensiond,f∈k(i)(z1,...,z n) regular onG such that f|G : G→ C
is proper with image contained in Sr,s and ω∈ Ωd
k(i)(z1,...,zn)/k(i) is
regular on G.
(3) Its real and imaginary part can be written as
ℜ(α) =
∫
G
(
cos(f2)e−f1ω1 + sin(f2)e−f1ω2
)
ℑ(α) =
∫
G
(
− sin(f2)e−f1ω1 + cos(f2)e−f1ω2
)
with G ⊂ Rn a pseudo-oriented closed k-semi-algebraic subset of
dimension d, f1,f 2∈ k(z1,...,z n) regular on G such that the map
f1|G is proper, f1(G) is bounded from below, f2(G) is bounded, and
ω1,ω 2∈ Ωd
k(z1,...,zn)/k regular on G.
Moreover,f1,f 2 in (3) are the real and imaginary parts of f in (2), respec-
tively, and similarly for ω1,ω 2. Finally, α is a generalised naive exponential
period if and only if it can be written as in (2) with f(G)⊂ B◦ instead of
f(G)⊂Sr,s.
Proof. Let G,f,ω be as in the deﬁnition of a naive exponential period. By
deﬁnition G⊂ Cn with coordinates z1,...,z n. By sending a complex num-
ber to its real and imaginary part we view G as a real subset G′ of C2n
with coordinates x1,y 1,x 2,y 2,...,x n,yn. Let Σ: C2n → Cn be given by
(x1,y 1,...,x n,yn)↦→(x1 +iy1,...,x n +iyn). By deﬁnition Σ(G′) =G, com-
patible with the pseudo-orientation. Put f ′ = Σ∗(f) and ω′ = Σ∗(ω). Then
by the transformation rule ∫
G′
e−f ′
ω′ =
∫
G
e−fω.
Note that f ′ and ω′ are deﬁned over k(i). This shows that (1) implies (2).
Conversely, a number of the form in (2) is by deﬁnition a naive exponential
period over k(i). By Lemma 5.6 it is also a naive exponential period over
k, so (2) implies (1). Let G,f,ω be as in (1). We put f = f1 +if2 and
ω =ω1+iω2 and compute e−fω. The regularity and boundedness conditions
on f and ω are equivalent to the condition on f1,f 2 and ω1,ω 2. The map
32 JOHAN COMMELIN, PHILIPP HABEGGER, AND ANNETTE HUBER
(f1,f 2) is proper if and only if the preimages of boxes I×J are compact for
all bounded closed intervals I,J ⊂ R. As f2 is bounded, say by s, it suﬃces
to consider J = [−s,s ]. We have
(f1,f 2)−1(I× [−s,s ]) =f −1
1 (I).
It is compact for all I if and only if f1 is proper. So properties (2) and (3)
are equivalent.
The ﬁnal claim follows as the equivalence proof of (1) and (2) . □
Corollary 5.8. The subsetPnv(k)⊂ C is stable under complex conjugation.
A complex number is a naive exponential period over k if and only if its real
an imaginary part are.
Proof. The second claim follows from the ﬁrst because Pnv(k) is a Q-vector
space, see Lemma 5.6.
Letα be a naive exponential period. We write it as in Lemma 5.7 (2) a s
α =
∫
G
e−fω
withG,f =f1+if2,ω =ω1+iω2 as in Lemma 5.7 (3). In particular,G⊂ Rn.
It suﬃces to consider ω1 and iω2 separately. Without loss of generality, ω
is real. The period for the function f1−if2 is complex conjugate to the one
for f. □
Remark 5.9. Most references on ordinary periods work with semi-algebraic
G⊂ Rn. A complex number is a period over k⊂ R if and only its real and
imaginary part are of the form
∫
G
ω
with G⊂ Rn compact semi-algebraic and ω a rational diﬀerential form on
An
k, regular on G.
The case of naive exponential periods is a little more subtle. It is probably
not enough to allow real and imaginary parts of the form
∫
G
e−fω
with G⊂ Rn a closed semi-algebraic subset, ω a rational diﬀerential form
over k⊂ R, f a rational function over k both regular on G and satisfying
the decay conditions on f. As the formulas in Lemma 5.7 (3) show factors
cos(g) and sin(g) for a second rational function over k have to be allowed.
As the referee pointed out, the problem already appears for n umbers of the
form eiα = cos(α) +i sin(α) for α∈ Q.
