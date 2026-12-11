---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-020-6-composition
section_title: "Composition"
section_number: 6
pages: 27-28
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
We prove that omega-series can be composed in a meaningful way. Intuitively,
for f, g ∈R⟪ω⟫, with g > R, f ◦g is the result of substituting g for ω in f. For
instance, we will have
 X
i∈N
logi(ω)
!
◦
 X
i∈N
logi(ω)
!
=
X
i∈N
logi

X
j∈N
logj(ω)

.
Note that the right-hand side exists in No by the results in Section 5 and it is in
fact an element of R⟪ω⟫.
Deﬁnition 6.1. Let T ⊆No be a transserial subﬁeld containing ω. A composi-
tion on T is a function ◦: T × No>R →No which satisﬁes the following axioms:
(1) for all x ∈No>R, the map f 7→f ◦x is a substitution, namely:
(a) for any summable (fi)i∈I in T , the family (fi ◦x)i∈I is summable and
 X
i∈I
fi
!
◦x =
X
i∈I
(fi ◦x);
(b) r ◦x = r for all r ∈R;
(c) log(f) ◦x = log(f ◦x) for all f ∈T ;
(2) T is closed under composition: for all f ∈T , g ∈T >R we have f ◦g ∈T ;
(3) associativity: (f ◦g) ◦x = f ◦(g ◦x) for all f ∈T , g ∈T >R, x ∈No>R;
(4) ω is the identity: for all x ∈No>R and f ∈T we have ω ◦x = x, f ◦ω = f.
The axioms are modeled on the usual composition of real valued functions, where
we interpret ω as the identity function. The restriction on the second argument to
be positive inﬁnite is necessary for a composition to exist; for instance we cannot
hope to deﬁne P
n∈N ω−n ◦(1/2) in any reasonable way, as the axioms imply that
the result should be P
n∈N 2n. Recall that by Proposition 5.3, for all x ∈No>N,
the map f ◦x is increasing and it preserves the dominance relation ⪯.
When T ⊆R⟪ω⟫, the list of axioms can be shortened. More precisely, we have:
Proposition 6.2. If T is a transserial ﬁeld included in R⟪ω⟫, there is at most one
function ◦: T × No>R →No satisfying the following conditions:
(1) for all x ∈No>R, the map f 7→f ◦x is a substitution;
(2) for all x ∈No>R, ω ◦x = x.
28
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
If any such function ◦exists, it satisﬁes f ◦ω = f for any f ∈T . If moreover T is
closed under ◦, then ◦is associative, so it is a composition.
Proof. Suppose that ◦is a function satisfying the above properties.
Let ∆=
{logi(ω) : i ∈N} ⊆T , and ﬁx some x ∈No>R. We claim that the values of the
substitution f 7→f ◦x for f ∈∆are uniquely determined by the requirement
ω ◦x = x. We shall prove this by induction on ER∆(f); at the same time, we will
also verify associativity when T is closed under ◦.
Note ﬁrst that logi(ω) ◦x = logi(x) by deﬁnition of substitution. Moreover,
logi(ω) ◦(g ◦x) = logi(g ◦x) = logi(g) ◦x = (logi(ω) ◦g) ◦x
for any g ∈T >N, and also logi(ω) ◦ω = logi(ω). It now follows by induction on
ER∆(f) that the value of f ◦x is also uniquely determined, f ◦ω = f, and if
T is closed under ◦, then f ◦(g ◦x) = (f ◦g) ◦x for any g ∈T >R. Indeed, if
f = P
i<α rieγi, where ER∆(f) > 0, then we must have
f ◦x =
X
i<α
rieγi◦x
where ER∆(γi) < ER∆(f). The value of f ◦x is then uniquely determined by the
values γi ◦x, which are themselves uniquely determined by inductive hypothesis,
and clearly f ◦ω = f as again by induction γi ◦ω = γi. Moreover, if T is closed
under ◦, then
f ◦(g ◦x) =
X
i<α
rieγi◦(g◦x) =
X
i<α
rie(γi◦g)◦x =
 X
i<α
rieγi◦g
!
◦x = (f ◦g) ◦x.
Therefore, ◦is unique, f ◦ω = f for any f ∈T , and if T is closed under ◦, then it
is associative, so it is a composition.
□
Theorem 6.3. There is a unique composition ◦: R⟪ω⟫× No>R →No.
Proof. Let ∆= {logi(ω) : i ∈N}.
Fix x ∈No>R and f ∈R⟪ω⟫.
By Corol-
lary 5.23, there exists a unique substitution cx on R⟪∆⟫= R⟪ω⟫such that cx(logi(ω)) =
logi(x) for all i ∈N. We then deﬁne f ◦x := cx(f). Clearly, this function is the
unique one satisfying the hypothesis of Proposition 6.2. One can easily verify by
induction on ER∆that R⟪ω⟫is closed under ◦, so it is a composition.
□
