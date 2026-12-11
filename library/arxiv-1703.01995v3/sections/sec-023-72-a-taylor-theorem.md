---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-023-72-a-taylor-theorem
section_title: "A Taylor theorem"
section_number: 7.2
pages: 29-31
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
transserial derivation on R⟪ω⟫.
Recall that for any x ≺1 we have exp(x) =
P
n∈N
xn
n! . When x ≻1, the equality does not hold, as the right hand side clearly
does not exist. However, we can still approximate exp(x) with Taylor polynomials.
In particular we have the following:
Proposition 7.4. Given x ∈No, there are A ∈No and ε0 ∈No>0 (depending
on x) such that, for every ε ∈No smaller in modulus than ε0, we have
exp(x + ε) = exp(x) + exp′(x)ε + O(Aε2)
where exp′(x) := exp(x) and O(Aε2) is a surreal number ⪯Aε2. Similarly, we can
write
log(x + ε) = log(x) + log′(x)ε + O(Aε2)
where log′(x) := 1
x.
Proof. Immediate from the fact that No is an elementary extension of Rexp.
□
The next theorem extends the above remark to a much larger class of functions.
Theorem 7.5. Given f ∈R⟪ω⟫and x ∈No>R, there are A ∈No and ε0 ∈No>0
(both depending on f and x) such that, for every ε ∈No smaller in modulus than
ε0, we have
f ◦(x + ε) = f ◦x + (∂f ◦x) · ε + O(Aε2),
where O(Aε2) is a surreal number ⪯Aε2.
Proof. We reason by induction on the ordinal ER∆(f), where ∆= {logi(ω) : i ∈
N}.
Case 1. The theorem is clear if f ∈R or f = ω, as in this case f ◦(x + ε) =
f ◦x + (∂(f) ◦x)ε for every ε and we can take A = 0.
30
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Case 2. Now consider the case when f = log(g) where g > 0, and assume that
conclusion holds for g. Then there are B ∈No and ε1 ∈No>0 (depending on g, x)
such that
g ◦(x + ε) = g ◦x + (∂(g) ◦x)ε + O(Bε2)
whenever |ε| ≤|ε1|. Taking the log of both sides, and recalling that log(g◦(x+ε)) =
log(g) ◦(x + ε) = f ◦(x + ε), we obtain
f ◦(x + ε) = log(g ◦x + (∂(g) ◦x)ε + O(Bε2)).
Using the second order Taylor expansion of log at g ◦x, we can ﬁnd A ∈No,
depending on g and x, such that, for all suﬃciently small ε,
log(g ◦x + (∂(g) ◦x)ε + O(Bε2)) = log(g ◦x) +
1
g ◦x(∂(g) ◦x)ε + O(Aε2)
= log(g) ◦x +
∂(g)
g
◦x

ε + O(Aε2)
= f ◦x + (∂(f) ◦x) ε + O(Aε2).
Combining the equations we obtain f ◦(x + ε) = f ◦x + (∂(f) ◦x) ε + O(Aε2), as
desired.
Case 3. When f = logn(ω) for some n ∈N, the desired result follows from the
previous cases by induction on n. We have thus established the conclusion when
ER∆(f) = 0, namely f ∈∆1 = ∆∪{0}.
Case 4. Consider now the case when f = exp(g) and assume that the conclusion
holds for g.
We can then proceed as in case 2 using the second order Taylor
expansion of exp at g ◦x.
Case 5. Consider the case when f = P
i∈I fi and assume by induction that the
result holds for each fi. By deﬁnition f ◦(x+ ε) = P
i∈I(fi ◦(x+ ε)). By induction
there are εi,x ∈No>0 and Ai,x ∈No such that
fi ◦(x + ε) = fi ◦x + (∂(fi) ◦x)ε + O(Ai,xε2)
for all ε < εi,x. Now let ε0 ∈No>0 be smaller than εi,x for every i ∈I and let
A ⪰Ai,x for every i ∈I. Then for every ε smaller in modulus than ε0 we have
f ◦(x + ε) = f ◦x + (∂(f) ◦x) · ε + O(Aε2), as desired.
Finally, observe that the above cases suﬃces to establish inductively the theorem
for every f ∈R⟪ω⟫.
□
Corollary 7.6. For every f ∈R⟪ω⟫and every x ∈No>R we have
∂f ◦x = lim
ε→0
f ◦(x + ε) −f ◦x
ε
In particular, taking x = ω, we obtain ∂f = limε→0
f◦(ω+ε)−f◦ω
ε
, so the derivative
is deﬁnable in terms of the composition.
Corollary 7.7. The unique composition on R⟪ω⟫satisﬁes ∂(f ◦g) = (∂f ◦g) · ∂g.
Proof. Thanks to Corollary 7.6, it suﬃces to show that that for all suﬃciently small
ε we have
(f ◦g) ◦(x + ε) = (f ◦g) ◦x + ((∂f ◦g) · ∂g) ε + O(Aε2)
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
31
where A ∈No depends on f,g, x but not on ε. Applying Theorem 7.5 ﬁrst to g
and then to f, there are C, D ∈No, not depending on ε, such that
(f ◦g) ◦(x + ε)
=
f ◦(g ◦(x + ε))
=
f ◦(g ◦x + (∂g ◦x)ε + O(C · ε2))
=
f ◦(g ◦x) + (∂f ◦(g ◦x)) · (∂g ◦x)ε + O(D · ε2),
and we conclude by noting that (∂f ◦(g ◦x)) · (∂g ◦x) = ((∂f ◦g) · ∂g) ◦x.
□
