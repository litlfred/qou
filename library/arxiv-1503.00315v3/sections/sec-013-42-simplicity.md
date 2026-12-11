---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-013-42-simplicity
section_title: "Simplicity"
section_number: 4.2
pages: 21-24
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
results regarding the interaction between exp and ≤s.
We start by generalizing the implication x ⊴y →x ≤s y to sums in standard
form.
Proposition 4.22. Let x, y, z ∈No. If both z + x and z + y are in standard form
and x ≤s y, then z + x ≤s z + y.
Proof. Let z = {z′} | {z′′} and x = {x′} | {x′′} be canonical, and in particular
simple, representations. By deﬁnition of sum, we have z + x = A | B where
A = {z′ + x, z + x′},
B = {z′′ + x, z + x′′}.
22
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
It suﬃces to verify that A < z + y < B. Since x ≤s y and x = {x′} | {x′′} is
simple, we have x′ < y, y < x′′. After adding z on all sides, we get z + x′ < z + y,
z + y < z + x′′.
It remains to show that z′ + x < z + y, z + y < z′′ + x. Let ˜z be either z′
or z′′. Since ˜z <s z, we have z̸ ⊴˜z by Proposition 2.8, and therefore there is a
monomial m ∈S(z) such that m ⪯˜z −z. Since z + x and z + y are in standard
form, we know that x, y ≺n for all n ∈S(z), and in particular x, y ≺m. It follows
that x −y ≺m ⪯˜z −z, which implies that |x −y| < |˜z −z|. If ˜z = z′, we get
x −y < z −z′, or in other words, z′ + x < z + y. If ˜z = z′′, we get y −x < z′′ −z,
or in other words, z + y < z′′ + x.
Therefore, A < z + y < B, which implies z + x ≤s z + y, as desired.
□
A similar statement holds when taking the exponential of sums expressed in
standard form, as follows.
Proposition 4.23. Let γ, δ, η ∈J. If η + γ and η + δ are in standard form and
exp(γ) ≤s exp(δ), then exp(η + γ) ≤s exp(η + δ).
Proof. Let m = exp(η), n = exp(γ) and o = exp(δ). Our hypothesis says that
n ≤s o and S(ℓ(m)) ≻ℓ(n), ℓ(o), and we must prove that mn ≤s mo.
Consider the two canonical representations m = {m′} | {m′′}, n = {n′} | {n′′}.
Recall that since m, n are monomials we must have m′ ≺m, m ≺m′′, n′ ≺n,
n ≺n′′. Moreover, since the representations are canonical, they are simple, and by
Proposition 4.18 they are monomial.
By Proposition 4.19, exp(η + γ) = mn = A | B with
A
=
{m′n + mn′} ,
B
=
{mn′′, m′′n} .
It now suﬃces to prove that A < mo = exp(η + δ) < B, namely m′n + mn′ < mo,
mo < mn′′ and mo < m′′n. Simplifying further, it suﬃces to show that n′ ≺o,
o ≺n′′, m′n ≺mo and mo ≺m′′n.
Since n′, n′′ <s n ≤s o, the inequalities n′ ≺o, o ≺n′′ follow immediately from
Corollary 4.16 and n′ ≺n, n ≺n′′. For m′n ≺mo and mo ≺m′′n, we note that it
is equivalent to saying that ℓ(m′n) < ℓ(mo) and ℓ(mo) < ℓ(m′′n). Rearranging the
terms, we wish to prove that ℓ(m′)−ℓ(m) < ℓ(o)−ℓ(n) and ℓ(o)−ℓ(n) < ℓ(m′′)−ℓ(m).
Let ˜m be either m′ or m′′.
If ℓ(m) ⊴ℓ(˜m), then by Proposition 4.1 m =
exp(ℓ(m)) ≤s exp(ℓ(˜m)) = ˜m, contradicting ˜m <s m. Therefore, we have ℓ(m)̸ ⊴
ℓ(˜m), or in other words, there is a monomial p ∈S(ℓ(m)) such that p ⪯ℓ(˜m)−ℓ(m).
From the hypothesis S(ℓ(m)) ≻ℓ(n), ℓ(o) we obtain S(ℓ(m)) ≻ℓ(o) −ℓ(n), and in
particular p ≻ℓ(o) −ℓ(n). Therefore, ℓ(˜m) −ℓ(m) ≻ℓ(o) −ℓ(n), from which it
follows that |ℓ(˜m) −ℓ(m)| > |ℓ(o) −ℓ(n)|. Recalling that ˜m is one of m′ or m′′,
this easily implies ℓ(m′) −ℓ(m) < ℓ(o) −ℓ(n) and ℓ(o) −ℓ(n) < ℓ(m′′) −ℓ(m), as
desired.
□
Moreover, exp preserves simplicity under suitable assumptions.
Proposition 4.24. Let m, n ∈M>1 be such that m ≤s n and log(m) ≺n. Then
exp(m) ≤s exp(n) and exp(−m) ≤s exp(−n).
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
23
Proof. It suﬃces to show that exp(m) ≤s exp(n), as the second part then follows
from Corollary 4.21. By Theorem 3.8(1), we have exp(m) = A | B with
A =

mk, exp(m′)k	
, B =
n
exp(m′′)
1
k
o
,
where m′, m′′ range over the inﬁnite monomials simpler than m and such that respec-
tively m′ < m, m < m′′, and k runs over the positive integers. For the conclusion,
it suﬃces to verify that A < exp(n) < B.
Since m′ <s m ≤s n and m′ < m, we have m′ < n. It follows that km′ < n
for all k (since m′, n are monomials), and therefore exp(m′)k = exp(km′) < exp(n).
Similarly, since m′′ <s m ≤s n and m′′ > m, we have m′′ > n. This implies that
1
km′′ > n for all k, and therefore exp(n) < exp(m′′)
1
k .
Finally, since log(m) ≺n and log(m), n > 0 we have that k log(m) < n for all
k ∈N.
In particular, exp(k log(m)) = mk < exp(n) for all k ∈N.
Therefore,
A < exp(n) < B, as desired.
□
Proposition 4.25. If γ ∈J∗and m ∈M>1 is the leading monomial of γ, then
exp(sign(γ)m) ≤s exp(γ).
Proof. By Corollary 4.21, it suﬃces to prove the case where γ > 0.
Call exp(m) = A | B the representation given by Theorem 3.8(1). Since clearly
m ≍γ and γ > 0, there is some positive k ∈N such that 1
km ≤γ ≤km, hence
exp(m)
1
k ≤exp(γ) ≤exp(m)k.
It is now easy to verify that A < exp(m)
1
k ≤
exp(γ) ≤exp(m)k < B, and therefore that exp(m) ≤s exp(γ), as desired.
□
Putting all of the above results together, we are ﬁnally able to prove that x −◭y
implies x ≤s y.
Theorem 4.26. For all x, y ∈No∗, if x −◭y then x ≤s y. Therefore, the relation
−◭is well founded.
Proof. By deﬁnition there is some n ∈N such that x −◭n y. We prove the conclusion
by induction on n. At the same time, we also prove that if we further assume x ≻1,
then log |x| ≺y.
First, assume n = 0, so that x ⊴y. It immediately follows that x ≤s y by
Proposition 2.8. Moreover, we have x ≍y; it follows that if x ≻1, then log |x| ≺
x ≍y, as desired.
Now assume that n > 0. We ﬁrst prove the case x = exp(γ), y = exp(δ) ∈M.
By assumption we must have γ −◭n−1 δ.
If n −1 = 0, namely γ ⊴δ, then exp(γ) ≤s exp(δ) follows from Proposition 4.1;
moreover, if exp(γ) ≻1, then log(exp(γ)) = γ ≍δ ≺exp(δ), as desired.
If n −1 > 0, we can write γ = z′ + sign(r′) exp(γ′), δ = z′ + r′ exp(δ′) + w′ in
standard form with γ′ −◭n−2 δ′, and necessarily γ′, δ′ > 0. By inductive hypothesis,
we get exp(γ′) ≤s exp(δ′) and log(exp(γ′)) = γ′ ≺exp(δ′). Combining Corollary
4.21, Proposition 4.24, Proposition 4.25 and Proposition 4.1 we get
exp(sign(r′) exp(γ′)) ≤s exp(sign(r′) exp(δ′)) ≤s
≤s exp(r′ exp(δ′)) ≤s exp(r′ exp(δ′) + w′).
By Proposition 4.23, we deduce that
exp(γ) = exp(z′ + sign(r′) exp(γ′)) ≤s exp(z′ + r′ exp(δ′) + w′) = exp(δ),
24
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
namely x ≤s y. Finally, if exp(γ) ≻1 we have γ, δ > 0. If z′̸ = 0, then log(exp(γ)) =
γ ≍δ ≺exp(δ). If z′ = 0, we recall that γ′ ≺exp(δ′) ≍r′ exp(δ′) + w′; it follows
that log(exp(γ)) = γ ≍exp(γ′) ≺exp(r′ exp(δ′) + w′) = exp(δ). In both cases we
obtain log |x| ≺y, as desired.
For general x and y, we must have x = z +sign(r) exp(γ), y = z +r exp(δ)+w in
standard form, with γ −◭n−1 δ. Note in particular that exp(γ) −◭n exp(δ), and by the
previous argument, exp(γ) ≤s exp(δ). By Proposition 2.8 we get sign(r) exp(γ) ≤s
sign(r) exp(δ) ≤s r exp(δ) ≤s r exp(δ) + w. By Proposition 4.22 we get
x = z + sign(r) exp(γ) ≤s z + r exp(δ) + w = y.
Finally, assume x ≻1. If z̸ = 0, then x ≍y, hence log |x| ≍log |y| ≺y. If
z = 0, then log |x| ∼ℓ(|x|) = γ and γ > 0; by inductive hypothesis, we have
log(γ) ≺δ = ℓ(|y|) ∼log |y| and therefore log |x| ∼γ ≺exp(log |y|) ≍y, as
desired.
□
