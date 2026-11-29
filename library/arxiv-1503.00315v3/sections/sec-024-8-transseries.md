---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-024-8-transseries
section_title: "Transseries"
section_number: 8
pages: 41-44
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
41
8. Transseries
As anticipated in Section 4, the fact that the nested truncation −◭is well-founded
is related in an essential way to the structure of No as a ﬁeld of transseries. We
discuss here in which sense No can be seen as a ﬁeld of transseries and compare
the result to a previous conjecture.
8.1. Axiom ELT4 of [KM15]. We mentioned in the introduction that a rather
natural object to consider is the smallest subﬁeld of No containing L and closed
under some natural operations.
Deﬁnition 8.1. We call R⟨⟨L⟩⟩the smallest subﬁeld of No containing R(L) and
closed under inﬁnite sums, exponentiation and logarithm.
A natural question is whether No = R⟨⟨L⟩⟩; we can see that this is equivalent
to the ﬁrst part of Conjecture 5.2 in [KM15]. However, we can verify that the
inclusion is strict. To prove this, we characterize R⟨⟨L⟩⟩in terms of paths.
Proposition 8.2. For all x ∈No, x ∈R⟨⟨L⟩⟩if and only if for every path P ∈
P(x) there exists i such that P(i) ∈L.
Proof. Let F be the class of all x ∈No such that for every P ∈P(x) there exists
i such that P(i) ∈L. If x /∈R⟨⟨L⟩⟩, then clearly there is some term r exp(γ) in x
with γ /∈R⟨⟨L⟩⟩. Iterating this procedure we produce an inﬁnite path P ∈P(x)
with P(0) = r exp(γ) and P(i) /∈R⟨⟨L⟩⟩for every i ∈N. In particular, P(i) /∈L
for all i, hence x /∈F. Since x was arbitrary, we have proved F ⊆R⟨⟨L⟩⟩.
For the other inclusion, it is enough to observe that F is a ﬁeld containing R ∪L
and closed under inﬁnite sums, exp and log. The veriﬁcation is easy once we recall
that when x is ﬁnite exp(x) and log(1 + x) are given by power series expansions.
The details are as follows:
(1) F is clearly closed under inﬁnite sums, contains R ∪L, and if x ∈F, then
each term of x is in F;
(2) for γ ∈J, we have γ ∈F if and only if r exp(±γ) ∈F for all r ∈R∗;
(3) using (2), if t, u ∈R∗M ∩F, then t · u ∈R∗M ∩F and t−1 ∈R∗M ∩F;
(4) by inﬁnite distributivity, if x, y ∈F, then x · y ∈F;
(5) expanding the deﬁnitions of exp and log (see Theorem 3.8 and Remark 3.4)
and using the above (1)-(4), if x ∈F, then exp(x) and log(x) are in F.
Therefore, R⟨⟨L⟩⟩⊆F, hence F = R⟨⟨L⟩⟩, as desired.
□
The above proposition shows that R⟨⟨L⟩⟩is a “ﬁeld of exponential-logarithmic
transseries” in the sense of [KM15, Def. 5.1]. We omit here the full deﬁnition of
exponential-logarithmic transseries and just recall their main deﬁning property.
Deﬁnition 8.3. Let F be a subﬁeld of No. Following [MR93] we say that F is
truncation closed if for every f ∈F and m ∈M we have f|m ∈F.
For instance, R⟨⟨L⟩⟩is a truncation closed subﬁeld of No. The following deﬁni-
tion is a slight variation of [KM15, Def. 5.1].
Deﬁnition 8.4 ([KM15, Def. 5.1]). A truncation closed subﬁeld F of No closed
under log satisﬁes ELT4 if and only if the following holds:
ELT4. For all sequences of monomials mi ∈M ∩F, with i ∈N, such that
mi = exp(γi+1 + ri+1mi+1 + δi+1)
42
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
where ri+1 ∈R∗, γi+1, δi+1 ∈J, and γi+1 + ri+1mi+1 + δi+1 is in standard
form, there is k ∈N such that ri+1 = 1 and γi+1 = δi+1 = 0 for all i ≥k.
Remark 8.5. ELT4 implies that the sequence (mi) eventually satisﬁes mi ∈L. We
can rephrase this in term of paths: a truncation closed subﬁeld F of No closed
under log satisﬁes ELT4 if and only if for every x ∈F and every path P ∈P(x)
there exists k such that P(k + 1) ∈L.
Proposition 8.6. R⟨⟨L⟩⟩is the largest truncation closed subﬁeld of No closed
under log and satisfying ELT4.
Proof. By Remark 8.5 and Proposition 8.2, R⟨⟨L⟩⟩satisﬁes ELT4 and every other
truncation closed subﬁeld F of No closed under log and satisfying ELT4 is included
in R⟨⟨L⟩⟩.
□
In [KM15, Conj. 5.2] it was conjectured that No satisﬁes ELT4, which is equiv-
alent to saying that R⟨⟨L⟩⟩= No. However, this is not the case.
Theorem 8.7. We have R⟨⟨L⟩⟩⊊No.
Proof. Let (mi) be a sequence of monomials in M>1 such that mi+1 ≺log(mi).
For i ∈N, let Ci be the non-empty convex class deﬁned by
Ci := exp(m1 + exp(m2 + . . . + exp(mi + o(mi)) . . .)).
Since mi+1 ≺log(mi), we have ℓ(exp(mi+1 + o(mi+1))) < 2mi+1 ≺log(mi) ≍ℓ(mi),
and in particular exp(mi+1 + o(mi+1)) ⊆o(mi). Therefore, Ci+1 ⊆Ci. By the
saturation properties of surreal numbers, the intersection T
i Ci is non empty.
Let x ∈T
i Ci. We can write, for every i ∈N,
x = x0 = exp(m1 + exp(m2 + . . . + exp(mi + xi) . . .))
where xi ≺mi for i > 0. By construction we have xi = exp(mi+1 + xi+1). Note,
however, that this may not be the Ressayre representation of xi, as xi+1 is not
necessarily in J.
Write xi = γi +ri +εi, with γi ∈J, ri ∈R, εi ∈o(1). By the assumption xi ≺mi
we get γi ≺mi. Moreover, since xi > exp( 1
2mi+1) ≻1, we have γi̸ = 0.
Now deﬁne P(i) as the leading term of γi for i ∈N. We claim that P in a path in
P(x). Recall that if y = γ + r + ε, with γ ∈J, r ∈R, ε ∈o(1), then ℓ(exp(y)) = γ.
It follows that
ℓ(P(i)) = ℓ(γi) = ℓ(xi) = ℓ(exp(mi+1 + γi+1 + ri+1 + εi+1)) = mi+1 + γi+1,
Since P(i + 1) is a term of γi+1, it is also a term of ℓ(P(i)), hence P is a path, and
clearly P ∈P(x).
Since ℓ(P(i)) = ℓ(γi) = mi+1 + γi+1, where γi+1̸ = 0, we have P(i) /∈M ⊃L for
all i. By Proposition 8.2 we have that x /∈R⟨⟨L⟩⟩, and therefore R⟨⟨L⟩⟩⊊No.
□
Despite the fact that some paths may not end in L, recall that if x ∈No \ R
and P is its dominant path, then there exists i such that P(i) ∈L (see Corollary
5.11 or Lemma 6.23).
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
43
8.2. Axiom T4 of [Sch01]. We have seen that axiom ELT4 fails in No. However,
as we prove in this section, No satisﬁes a weaker axiom called “T4” in [Sch01, Def.
2.2.1]. In fact, we shall see that T4 is essentially equivalent to the fact that the
relation −◭of nested truncation is well-founded. This will show that No is a ﬁeld
of transseries as axiomatized by Schmeling.
We recall the deﬁnition of transseries in [Sch01]. One starts with an ordered ﬁeld
C equipped with an increasing group homomorphism exp : (C, +) →(C∗, ·), with
exp(x) ≥1 + x for all x ∈C and Im(exp) = C>0. We are then given an ordered
group Γ, an additive group B ⊆C((Γ)) containing C((Γ≤0)) and an increasing
homomorphism exp : (B, +) →(C((Γ))∗, ·) extending exp : C →C∗to B. We say
that C((Γ))) equipped with exp is a ﬁeld of transseries if
T1. Im(exp) = C((Γ))>0;
T2. Γ ⊆exp(C((Γ>0)));
T3. exp(x) = P∞
n=1
xn
n! for all x ∈C((Γ<0));
T4. for all sequences of monomials mi ∈Γ, with i ∈N, such that
mi = exp(γi+1 + ri+1mi+1 + δi+1)
where ri+1 ∈C∗, γi+1, δi+1 ∈C((Γ>0)), and γi+1 + ri+1mi+1 + δi+1 is in
standard form, there is k ∈N such that ri+1 = ±1 and δi+1 = 0 for i ≥k.
If we take C = R, Γ = M = exp(J), and B = No, then No = R((M)) equipped
with exp is clearly a model of T1-T3. Axiom T4 is related to the nested truncation
−◭: it is not diﬃcult to see that assuming T4 one can easily deduce that −◭is well-
founded. We shall now verify that since −◭is well-founded (Theorem 4.26), axiom
T4 holds on No, thereby proving that No is a ﬁeld of transseries.
Deﬁnition 8.8. Consider a path P and write
P(i) = ri exp(γi+1 + P(i + 1) + δi+1)
where 0̸ = ri ∈R, γi+1, δi+1 ∈J, and γi+1 + P(i + 1) + δi+1 is in standard form.
We say that P satisﬁes T4 if there exists k ∈N such that ri+1 = ±1 and
δi+1 = 0 for all i ≥k, otherwise we say that P refutes T4.
We say that x ∈No satisﬁes T4 if all paths in P(x) satisfy T4, otherwise we
say that x refutes T4.
Clearly, T4 is equivalent to saying that every x ∈No satisﬁes T4.
Lemma 8.9. Let x ∈No and P ∈P(x). If NR(P(i)) = NR(x) for all i ∈N, then
P satisﬁes T4.
Proof. By Lemma 6.18, P(0) = r0m0 with r0 ∈R∗and m0 minimal in S(x), and
for all i ∈N, P(i + 1) = ri+1mi+1 with ri+1 ∈R∗and mi+1 minimal in ℓ(P(i)). By
Propositions 4.28, 4.29 and 4.30, it follows that NR(ℓ(P(i))) = NR(P(i)) = NR(x)
for all i and ri = ±1 for all i ∈N. Therefore, P satisﬁes T4.
□
We can now prove that T4 holds on No.
Theorem 8.10. Axiom T4 of [Sch01, Def. 2.2.1] holds in No (with C = R and
Γ = M), hence No is a ﬁeld of transseries in the sense of that paper.
Proof. We prove that all x ∈No satisfy T4. Let x ∈No, and assume by induction
that y satisﬁes T4 for all y ∈No with NR(y) < α := NR(x).
Let P ∈P(x) be any path. If NR(P(j)) < α for some j ∈N, then by inductive
hypothesis the path i 7→P(j +i) in P(P(j)) satisﬁes T4, hence P itself satisﬁes T4.
44
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
On the other hand, if NR(P(j)) = α for all j ∈N, then P satisﬁes T4 by Lemma
8.9. Since P was an arbitrary path, x satisﬁes T4, as desired.
□
