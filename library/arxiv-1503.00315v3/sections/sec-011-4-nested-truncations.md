---
doc_id: arxiv-1503.00315v3
doc_title: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES"
section_id: sec-011-4-nested-truncations
section_title: "Nested truncations"
section_number: 4
pages: 16-19
source_pdf: 1503.00315v3.pdf
source_sha256: d0593b1df8e4ffd3
toc_source: outline
doc_brief: "SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES — Several authors have conjectured that Conway’s ﬁeld of surreal numbers, equipped with the exponential function of Kruskal and Gonshor, can be described"
---
Unlike the omega-map, the function exp is not monotone with respect to sim-
plicity, as x ≤s y does not always imply exp(x) ≤s exp(y); for instance, we have
ω <s log(ω) while exp(log(ω)) = ω <s exp(ω). However, under some additional
assumptions exp does preserve simplicity. For example, exp preserves simplicity if
we know that x is a truncation of y (this is well known, although it seems to have
never been stated in this form).
Proposition 4.1. Let γ, δ ∈J. If γ ⊴δ, then exp(γ) ≤s exp(δ).
Proof. The argument is similar to the one for Proposition 2.8, so we will be brief.
As in Theorem 3.8(2), we can write exp(γ) = A | B where
A =
n
0, exp(γ|m) exp(m)q′o
,
B =
n
exp(γ|m) exp(m)q′′o
,
with m ∈S(γ) and q′ < γm < q′′. Similarly, exp(δ) = A′ | B′ where
A′ =
n
0, exp(δ|m) exp(m)q′o
,
B′ =
n
exp(δ|m) exp(m)q′′o
,
with m ∈S(δ) and q′ < δm < q′′. Since γ ⊴δ, we have A ⊆A′ and B ⊆B′, and
therefore exp(γ) ≤s exp(δ), as desired.
□
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
17
The above proposition is far from being suﬃcient for our purposes. For instance,
since exp(γ)̸ ⊴exp(δ) for γ̸ = δ in J, we cannot iterate it to compare exp(exp(γ))
and exp(exp(δ)). We remedy this problem by deﬁning a more powerful notion of
“nested truncation”.
Deﬁnition 4.2. We say that a sum x1 + x2 + · · · + xn of surreal numbers is in
standard form if S(x1) > S(x2) > · · · > S(xn).
Given x ∈No∗, we let sign(x) := 1 if x > 0 and sign(x) := −1 if x < 0.
Deﬁnition 4.3. For n ∈N, we deﬁne −◭n on No∗inductively as follows:
(1) x −◭0 y if x ⊴y;
(2) x −◭n+1 y if there are γ −◭n δ in J∗, z, w ∈No and r ∈R∗such that
x = z + sign(r) exp(γ),
y = z + r exp(δ) + w,
where both sums are in standard form.
We say that x −◭y, or that x is a nested truncation of y, if x −◭n y for some
n ∈N. We write x ◭y if x −◭y and x̸ = y.
It is important to observe that −◭is deﬁned only for non-zero surreal numbers,
so that 0̸ −◭x for every x. This ensures that if x −◭δ for some δ ∈J∗, then x ∈J∗
(see Proposition 4.12).
Remark 4.4. Even if z + r exp(δ) + w is in standard form, and γ −◭δ, the sum
z + sign(r) exp(γ) might not be in standard form, and therefore it might not be a
nested truncation of z + r exp(δ) + w.
Remark 4.5. For all x, y ∈No∗and z ∈No, if z +x and z +y are both in standard
form, then x −◭y if and only if z + x −◭z + y. However, the equivalence may not
hold if one of the sums is not in standard form.
Remark 4.6. For all x, y ∈No∗, if x −◭y, then x > 0 if and only if y > 0. Moreover,
x −◭y if and only if −x −◭−y.
Remark 4.7. For all x ∈No∗and m ∈M, if x −◭m, then x ∈M.
Nested truncations behave rather similarly to truncations. First of all, like ⊴,
the relation −◭is a partial order.
Proposition 4.8. The relation −◭is a partial order on No∗.
Proof. Reﬂexivity is trivial since x −◭0 x always holds.
For antisymmetry, assume x −◭n y and y −◭x for some n. We prove by induction
on n that x = y. Note ﬁrst that the supports of x and y must clearly have the same
order type. In the case n = 0, since x ⊴y, this immediately implies that x = y. If
n > 0, write x = z + sign(r) exp(γ) and y = z + r exp(δ) + w in standard form with
γ −◭n−1 δ. The observation on the order type immediately implies that w = 0, and
since y −◭x, we get that r = sign(r) = ±1 and δ −◭γ. By the inductive hypothesis
we obtain γ = δ, hence x = y.
For transitivity, assume x −◭n y −◭m u for some n, m ∈N. If m = 0, then y ⊴u,
from which it easily follows that x −◭n u. Similarly, if n = 0, then x ⊴y, which
implies x −◭m u.
If m > 0 and n > 0, write y = z + sign(r) exp(γ) and u = z + r exp(δ) + w
in standard form with γ −◭m−1 δ and γ, δ ∈J∗. If x −◭n z, it follows from z ⊴u
that x −◭n u, and we are done. If x̸ −◭n z, we must have x = z + sign(r) exp(γ′) in
18
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
standard form with γ′ −◭n−1 γ and γ′ ∈J∗. By induction on n, this implies that
γ′ −◭δ, which means that x −◭u, concluding the argument.
□
Remark 4.9. The relation −◭is the smallest transitive one such that:
(1) for all x, y ∈No∗, x ⊴y implies x −◭y;
(2) for all γ, δ ∈J∗, γ −◭δ implies exp(γ) −◭exp(δ) and −exp(γ) −◭−exp(δ);
(3) for all m ∈M̸=1 and r ∈R∗, sign(r)m −◭rm;
(4) for all x, y ∈No∗and z ∈No, if x −◭y, then z + x −◭z + y, provided both
sums are in standard form.
Moreover, the two relations share the following convexity property.
Proposition 4.10. For all x ∈No, the class {y ∈No : x ⊴y} is convex.
Proof. Let x ∈No be given and let u be a number in the convex hull of {y ∈
No : x ⊴y}. This easily implies that there exists y ∈No with x ⊴y such that
u is between x and y, and in particular |u −x| ≤|y −x|. Since x ⊴y, we have
|y −x| ≺m for all m ∈S(x), which implies that |u −x| ≺m for all m ∈S(x).
Therefore, x ⊴u, as desired.
□
Proposition 4.11. For all x ∈No∗, the class {y ∈No∗: x −◭y} is convex.
Proof. Let x ∈No∗be given and let u be a number in the convex hull of {y ∈
No∗: x −◭y}. This easily implies that there exist y ∈No∗and n ∈N with x −◭n y
such that u is between x and y. We reason by induction on n to prove that x −◭n u.
If n = 0, the conclusion follows trivially from Proposition 4.10.
If n > 0, there are γ −◭n−1 δ both in J∗, z, w ∈No, r ∈R∗such that
x = z + sign(r) exp(γ),
y = z + r exp(δ) + w,
with both sums in standard form. Since z ⊴x, y, we have that z ⊴u as well by
Proposition 4.10. Moreover, since u is between x and y, we have u̸ = z. Therefore,
there are unique δ′ ∈J, w′ ∈No, r′ ∈R∗such that
u = z + r′ exp(δ′) + w′
is in standard form. We clearly have sign(r′) = sign(r) and δ′ between δ and γ. By
Remark 4.6 δ and γ have the same sign, hence δ′̸ = 0. By induction, we deduce
that γ −◭n−1 δ′, whence x −◭n u, as desired.
□
Next we show that J, which is closed under ⊴, is also closed under −◭.
Proposition 4.12. For all x ∈No∗and δ ∈J∗, if x −◭δ, then x ∈J∗.
Proof. If x ⊴δ the conclusion is trivial. If x −◭n+1 δ, there are γ −◭n δ′ ∈J∗,
z, w ∈No and r ∈R∗such that
x = z + sign(r) exp(γ),
δ = z + r exp(δ′) + w.
Note that δ′ > 0 since δ ∈J. By Remark 4.6 we must have γ > 0. Moreover, we
clearly have z ∈J. It follows that x ∈J∗, as desired.
□
Finally, just like x ⊴y implies x ≤s y (Proposition 2.8), also x −◭y implies
x ≤s y (Theorem 4.26); in particular, the relation −◭is well-founded. This implies
that −◭has an associated ordinal rank which is crucial for our inductive proofs. The
rest of the section is devoted to the proof of the fact that −◭is well-founded.
SURREAL NUMBERS, DERIVATIONS AND TRANSSERIES
