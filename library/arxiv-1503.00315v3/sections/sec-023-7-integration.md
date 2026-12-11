---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-023-7-integration
section_title: "Integration"
section_number: 7
pages: 38-41
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
We can easily prove that the derivation ∂of Deﬁnition 6.21 is surjective, or in
other words, every surreal number has an integral. Our proof is based on a theorem
of Rosenlicht that links the existence of integrals to the values of the logarithmic
derivative [Ros83].
We quote here the relevant theorem. Let K be a Hardy ﬁeld. If f ∈K, we
denote by f ′ its derivative, and we let v be the valuation on K whose valuation
ring is the convex hull of Q in K. Recall that f ∼g means v(f −g) > v(g).
Fact 7.1 ([Ros83, Thm. 1]). Let K be a Hardy ﬁeld and consider the set of val-
uations Ψ := {v(f ′/f) : f ∈K, v(f)̸ = 0}. If f ∈K∗is such that v(f)̸ = sup Ψ,
then there exists u0 ∈K∗with v(u0)̸ = 0 such that whenever u ∈K∗and |v(u0)| ≥
|v(u)| > 0 we have

f ·
fu/u′
(fu/u′)′
′
∼f.
The result of Rosenlicht shows that every f ∈K∗with f̸ = sup Ψ has an
asymptotic integral, i.e., a function g whose derivative g′ is asymptotic to f. In
particular, if sup Ψ does not exist, then every f ∈K∗has an asymptotic integral.
The proof is purely algebraic and holds more generally in the context of H-ﬁelds,
and in particular it holds for the surreal numbers No equipped with our derivation
∂: No →No and the valuation −ℓ. To be able to apply Rosenlicht’s result, the
ﬁrst step is to check whether {ℓ(∂(x)/x) : x ∈No, ℓ(x)̸ = 0} has an inﬁmum.
Proposition 7.2. The class ΨL := {ℓ(∂(λ)/λ) : λ ∈L} has no inﬁmum in J.
Proof. Since ∂(λ)/λ = ∂(log(λ)) and L = log(L), we have that ΨL = {ℓ(∂(λ)) :
λ ∈L}. Moreover, the sequence y(α) := ℓ(∂(κ−α)) is co-initial in ΨL by Proposition
5.26 and Remark 6.3, so it suﬃces to prove that the class {y(α) : α ∈On} has no
inﬁmum in J. Recall that we have y(α) = log(∂(κ−α)) = −P
β<α
P∞
i=1 logi(κ−β)
and observe that if β < α , then y(β) ⊳y(α) and y(β) > y(α).
Let x < y(α) for all α ∈On, with x ∈J. We must show that x is not an inﬁmum
of {y(α) : α ∈On} in J.
Since the supports S(y(α)) are increasing in α, their
intersection with S(x) must stabilize, namely there are A ⊆S(x) and γ ∈On such
that S(y(α)) ∩S(x) = A for all α ≥γ. Let m be the maximal monomial such that
xm̸ = y(γ)m. For all α ≥γ, by construction of γ, and since y(γ) ⊴y(α), the same
m is also the maximal monomial such that xm̸ = y(α)m, and y(α)m = y(γ)m. Since
x < y(γ) we must have xm < y(γ)m. Now take any x′ ∈J such that x′|m = x|m
and xm < x′
m < y(γ)m. Then x < x′ < y(α) for all α ≥γ, and therefore for all α.
This means that x is not an inﬁmum of {y(α) : α ∈On} in J, as desired.
□
In fact, the same proof also shows that ΨL has no inﬁmum even in No.
Corollary 7.3. The class Ψ := {ℓ(∂(x)/x) : x ∈No, ℓ(x)̸ = 0} has no inﬁmum
in J.
Proof. We have ∂(x)/x = ∂(log |x|). Moreover, ℓ(x)̸ = 0 if and only if log |x| > N.
Since log(No>0) = No, we have that Ψ = {ℓ(∂(x)) : x > N}.
Since L is co-
initial with all the inﬁnite positive elements of No (see Proposition 5.26), then
ΨL = {ℓ(∂(λ)) : λ ∈L} is co-initial with Ψ by Remark 6.3.
But ΨL has no
inﬁmum in J by Proposition 7.2, so Ψ does not have it either.
□
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
39
We can now apply [Ros83, Thm. 1] to show that every surreal number has an
asymptotic integral, namely, for every x ∈No∗there is a y ∈No∗such that
x ∼∂(y). For later convenience, we construct an asymptotic integral y belonging
to R∗M̸=1.
Proposition 7.4. There is a class function A : No∗→R∗M̸=1 such that x ∼
∂(A(x)) for all x ∈No∗.
Proof. We deﬁne the function A : No∗→R∗M̸=1 as follows. Let x ∈No∗. By
Corollary 7.3, ℓ(x) is not an inﬁmum for Ψ. Therefore, by [Ros83, Thm. 1] applied
to (No, ∂), there is u0 ∈No with ℓ(u0)̸ = 0 such that for any u ∈No with
0 < |ℓ(u)| ≤|ℓ(u0)| we have
x ∼∂

x · (xu/∂(u))
∂(xu/∂(u))

.
This gives us an asymptotic integral y := x· (xu/∂(u))
∂(xu/∂(u)) of x which in fact depends
on the choice of u. For the sake of deﬁniteness, we choose u := κ−α with α minimal
(such an α always exists, since the elements of κNo are co-initial in the positive
inﬁnite numbers by Proposition 5.26).
We make a minor adjustment to obtain an asymptotic integral belonging to
R∗M̸=1. Let r ∈R be the coeﬃcient of the monomial 1 in y, so that y −r̸ ≍1,
and deﬁne A(x) as the leading term of (y −r).
Clearly A(x) ∼y −r, hence
∂(A(x)) ∼∂(y −r) = ∂(y) ∼x, while A(x) ∈R∗M̸=1, as desired.
□
Using the above observation, one could try to use [Kuh11, Thm. 47] to obtain
actual integrals; however, one should adapt the notion of “spherically complete” to
the class No and verify that the proof goes through. This argument is rather deli-
cate, as the ﬁeld No, with the valuation −ℓ, may not be spherically complete if seen
from a more powerful model of set theory, for instance when using an inaccessible
cardinal.
For the sake of completeness, we give a diﬀerent self-contained argument. In
order to ﬁnd a solution to the diﬀerential equation ∂(y) = x for a given x, we simply
iterate the above procedure for ﬁnding an asymptotic integral, and we verify that
the procedure converges using a specialized version of Fodor’s lemma.
Lemma 7.5 (Specialized Fodor’s lemma). Let f : On \ {∅} →On be a class
function such that f(α) < α for all α ∈On \ {∅}. Then there exists β ∈On such
that f −1(β) is a proper class.
Proof. Suppose by contradiction that for each β ∈On the class f −1(β) is a set. We
deﬁne the following class function g : On →On by induction: given α ∈On, we
let g(α) be the minimum ordinal strictly greater than all the elements of f −1(β) ∪
{g(β)} for β < α. This is a strictly increasing continuous function g : On →On. As
is well known, the ordinal α0 := supn<ω g(n)(0) satisﬁes g(α0) = α0. By deﬁnition,
we have α0 = g(α0) > f −1(β) for all β < α0, and in particular f(α0)̸ = β for all
β < α0. Therefore, f(α0) ≥α0, contradicting the hypothesis.
□
Proposition 7.6. The surreal derivation ∂: No →No is surjective.
Proof. Clearly, ∂(0) = 0, so 0 is in the image of ∂.
Now take a surreal number x ∈No∗. We deﬁne inductively a sequence of terms
tα ∈R∗M̸=1 as follows. We start with t0 := A(x). If tβ has been deﬁned for every
40
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
β < α, and x̸ = P
β<α ∂(tβ), we deﬁne
tα := A

x −
X
β<α
∂(tβ)

,
otherwise we stop. We claim that ℓ(tβ) is strictly decreasing for all β < α, so that
P
β<α tβ is a surreal number and P
β<α ∂(tβ) is its derivative, ensuring that tα is
well deﬁned. In fact, we may assume by induction that ℓ(tβ) is strictly decreasing
and we only need to check that ℓ(tα) < ℓ(tβ), i.e. tα ≺tβ, for all β < α.
By construction, tβ̸ ≍1 for all β < α, hence, by Proposition 6.4, we have that
ℓ(∂(tβ)) is strictly decreasing for β < α. Now ﬁx γ < α. By deﬁnition of asymptotic
integral,
∂(tα) ∼x −
X
β<α
∂(tβ) ⪯max




x −
X
β≤γ
∂(tβ)

,

X
γ<β<α
∂(tβ)



.
Note that this is true even if the last sum is empty, namely when α = γ + 1. Since
∂(tβ) ≺∂(tγ) for all γ < β < α, then P
γ<β<α ∂(tβ) ≺∂(tγ). Moreover, again by
deﬁnition of asymptotic integral, x −P
β≤γ ∂(tβ) =

x −P
β<γ ∂(tβ)

−∂(tγ) ≺
∂(tγ). Therefore, ∂(tα) ≺∂(tγ), and by Proposition 6.4 we get tα ≺tγ, as desired.
We now claim that there is an α such that x = P
β<α ∂(tβ). Suppose by contra-
diction that x̸ = P
β<α ∂(tβ) for all α ∈On. Let mα be the leading monomial of
x −P
β<α ∂(tβ). Recall that by construction mα ≍x −P
β<α ∂(tβ) ∼∂(tα); since
ℓ(∂(tα)) is strictly decreasing, the sequence mα is strictly decreasing as well, and
in particular injective. Let f : On →On be the class function that sends α to the
minimum β ∈On such that mα ∈S(∂(tβ)) ∪S(x); clearly, such a β always exists
and it must be strictly less than α.
Since f(α) < α for all α ∈On, by Lemma 7.5 there exists a β ∈On such that
f −1(β) is a proper class. However, by deﬁnition of f the class

mα : α ∈f −1(β)
	
is actually a subset of S(∂(tβ)) ∪S(x). Since the map α 7→mα is injective, this
implies that S(∂(tβ)) ∪S(x) contains a proper class, a contradiction.
Therefore, for some α we have x = P
β<α ∂(tβ) = ∂
P
β<α tβ

, as desired.
□
Theorem 7.7. The diﬀerential ﬁeld (No, ∂) is a Liouville closed H-ﬁeld with small
derivation in the sense of [AD02, p. 3].
Proof. By Proposition 7.6, the function ∂is surjective. In particular, the diﬀerential
equations ∂(x) = y and ∂(x)/x = ∂(log |x|) = y always have solution in No, and
therefore (No, ∂) is Liouville-closed. Moreover, since ∂(ω) = 1, we have that if
x ≺1, then ∂(x) ≺∂(ω) = 1, which means by deﬁnition that the derivation is
small, as desired.
□
Remark 7.8. The conclusion of Corollary 7.3 applies to R⟨⟨L⟩⟩as well. Since the
remaining construction is done using just ﬁeld operations and inﬁnite sums, we can
easily verify that R⟨⟨L⟩⟩, equipped with the derivation ∂↾R⟨⟨L⟩⟩(see Remark 6.31),
is Liouville-closed as well.
