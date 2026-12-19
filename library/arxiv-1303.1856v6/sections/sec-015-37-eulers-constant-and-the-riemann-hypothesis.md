---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-015-37-eulers-constant-and-the-riemann-hypothesis
section_title: "Euler's constant and the Riemann hypothesis"
section_number: 3.7
pages: 44-46
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
Riemann hypothesis can be given in terms of Euler’s constant . Here we describe some
that involve the approach towards the extremal behaviors of Euler’s totient functionφ(n)
and the sum of divisors function σ(n) given in Section 3.4. The Riemann hypothesis is
also related, in another way, to generalized Euler’s consta nts considered in Section 3.8.
In 1981 J.-L. Nicolas ([236], [237]) proved that the Riemann hypothesis is encoded
in the property that the Euler totient function values φ(nk) for the extremal numbers
nk =p1p2 · · ·pk given in Landau’s theorem approach their limiting value fro m one side
only. Nicolas stated his result using the inverse of Landau’ s quantity, as follows.
Theorem 3.7.1. (Nicolas 1981) The Riemann hypothesis holds if and only if all the
primorial numbers Nk =p1p2 · · ·pk with k ≥ 2 satisfy
Nk
φ(Nk) log logNk
>e γ.
If the Riemann hypothesis is false, then these inequalities w ill be true for inﬁnitely many
primorial numbers Nk and false for inﬁnitely many Nk.
This inequality is equivalent to the statement that the Riem ann hypothesis implies
that all the primorial numbers Nk fork ≥ 2 undershoot the asymptotic lower bound e−γ
in Landau’s Theorem 3.4.2. As an example, φ(2 · 3 · 5 · 7) = φ(210) = 48 and
φ(n4) log logn4
n4
= φ(210) log log 210
210 = 0.38321 · · ·<e −γ = 0.56145....
For mostn one will have φ(n) log logn
n >e −γ, and only a very thin subset of n will be close
to this bound. For example taking n =pk, a single prime, one sees that as k → ∞ this
ratio goes to + ∞.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 45
Very recently Nicolas [238] obtained a reﬁned encoding of th e Riemann hypothesis in
terms of a sharper asymptotic for small values of the Euler φ-function, in which both γ
and eγ appear.
Theorem 3.7.2. (Nicolas 2012) For each integer n ≥ 2 set
c(n) :=
( n
φ(n) −eγ log logn
) √
logn.
Then the Riemann hypothesis is equivalent to the statement th at
lim sup
n→∞
c(n) = eγ(4 +γ − log(4π)). (3.7.1)
Proof. The assertion that the Riemann hypothesis implies (3.7.1) h olds is [238, Theorem
1.1], and the converse assertion is [238, Corollary 1.1]. He re the constant
eγ
(
4 +γ − log(4π)
)
=eγ(2 +β) = 3.64441 50964...,
in which
β =
∑
ρ
1
ρ(1 −ρ) = 2 +γ − log(4π) = 0.04619 14179...,
where in the sum ρ runs over the nonreal zeros of the zeta function, counted wit h
multiplicity. For the converse direction, he shows that if t he Riemann hypothesis fails,
then
lim sup
n→∞
c(n) = + ∞.
Note that lim inf n→∞c(n) = −∞ holds unconditionally. □
In 1984 G. Robin [265] showed that for the sum of divisors func tionσ(n) the Riemann
hypothesis is also encoded as a one-sided approach to the lim it in Gronwall’s theorem
(Theorem 3.4.3).
Theorem 3.7.3. (Robin 1984) The Riemann hypothesis holds if and only if the in-
equalities
σ(n)
n log logn <e γ (3.7.2)
are valid for all n ≥ 5041. If the Riemann hypothesis is false, then this inequality wil l be
true for inﬁnitely many n and false for inﬁnitely many n.
Robin’s result says that Riemann hypothesis is equivalent t o the limiting value eγ
being approached from below, for all suﬃciently large n. The inequality (3.7.2) fails to
hold for a few small n, the largest known exception being n = 5040. Here the extremal
numbers giving record values for f (n) = σ(n)
n will have a diﬀerent form than that in
Nicolas’s theorem. It is known that inﬁnitely many of the ext remal numbers will be
colossally abundant numbers , as deﬁned by Alaoglu and Erd˝ os [3] in 1944. These are
numbersn such that there is some ǫ> 0 such that
σ(n)
n1+ǫ ≥ σ(k)
k1+ǫ, for 1 ≤k <n.
Alaoglu and Erd˝ os showed that the “generic” colossally abu ndant number is a product
of powers of small primes having a sequence of exponents by a p arameter ǫ> 0 as
n =n(ǫ) :=
∏
p
pap(ǫ),
in which
ap(ǫ) := ⌊ log(p1+ǫ − 1) − log(pǫ − 1)
logp ⌋ − 1. (3.7.3)
46 JEFFREY C. LAGARIAS
For ﬁxed ǫ the sequence of exponents ap(ǫ) is non-increasing as p increases and become
0 for large p. However for ﬁxed p the exponent ap(ǫ) increases as ǫ decreases towards
0, so that n(ǫ) → ∞ as ǫ → 0+. Colossally abundant and related numbers had actually
been studied by Ramanujan [253] in 1915, but the relevant par t of this paper was sup-
pressed by the London Mathematical Society to save expense. The suppressed part of
the manuscript was recovered in his Lost Notebook, and later published in 1997 ( [255]).
In 2002 this author ([191]), starting from Robin’s result, o btained the following el-
ementary criterion for the Riemann hypothesis, involving t he sum of divisors function
σ(n) and the harmonic numbers Hn.
Theorem 3.7.4. The Riemann hypothesis is equivalent to the assertion that fo r each
n ≥ 1 the inequality
σ(n) ≤eHn logHn +Hn (3.7.4)
is valid. Assuming the Riemann hypothesis, equality holds i f and only if n = 1.
The additive term Hn is included in this formula for elegance, as it makes the resu lt
hold for all n ≥ 1 (assuming RH), rather than be valid for n ≥ 5041, as in Robin’s
theorem 3.7.3. The converse direction of this result requir es additional proof, which
is accomplished in [191] using certain asymptotic estimate s obtained in Robin’s paper
[265]. It shows that if the Riemann hypothesis is false then t he inequalities (3.7.4) will
fail to hold for inﬁnitely many positive integers n.
