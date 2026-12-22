---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-011-33-eulers-constant-and-prime-numbers
section_title: "Euler's constant and prime numbers"
section_number: 3.3
pages: 35-36
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
tistics associated to prime numbers. In 1874 Franz Mertens [ 219] determined the growth
behavior of the sum of reciprocals of prime numbers, as follo ws.
Theorem 3.3.1. (Mertens’s Sum Theorem 1874) Forx ≥ 2,
∑
p≤x
1
p = log logx +B +R(x),
with B being a constant
B =γ +
∞∑
m=2
µ(m) logζ(m)
m ≈ 0.26149 72129· · · (3.3.1)
and with remainder term bounded by
|R(x)| ≤ 4
log(P + 1) + 2
P logP,
whereP denotes the largest prime smaller than x.
Here µ(n) is the M¨ obius function, which takes the values µ(1) = 1 and µ(n) = ( −1)k
if n is a product of k distinct prime factors, and µ(n) = 0 otherwise. This result asserts
the existence of the constant
B := lim
x→∞

∑
p≤x
1
p − log logx

,
which is then given explicitly by (3.3.1). Mertens’s proof d educed that B =γ −H with
H := −
∑
p
{log(1 − 1
p ) + 1
p } = 0.31571 84519.... (3.3.2)
For modern derivations which determine the constant B see Hardy and Wright [157,
Theorem 428] or Tenenbaum and Mendes France [294, Sect. 1.9] .
Mertens [219, Sect. 3] deduced from this result the followin g product theorem, involv-
ing Euler’s constant alone.
29Such calculations were found among his posthumous possessi ons, according to te Riele [258, p. 69].
36 JEFFREY C. LAGARIAS
Theorem 3.3.2. (Mertens’s Product Theorem 1874) One has
lim
x→∞
(logx)
∏
p≤x
(
1 − 1
p
)
=e−γ. (3.3.3)
More precisely, for x ≥ 2,
∏
p≤x
(
1 − 1
p
)
= e−γ+S(x)
logx
in which
|S(x)| ≤ 4
log(P + 1) + 2
P logP + 1
2P,
whereP denotes the largest prime smaller than x. Thus S(x) → 0 as x → ∞.
In this formula the constant e−γ encodes a property of the entire ensemble of primes
in the following sense: if one could vary a single prime in the product above, holding the
remainder ﬁxed, then the limit on the right side of (3.3.3) wo uld change.
In Mertens’s product theorem the ﬁnite product
D(x) :=
∏
p≤x
(
1 − 1
p
)
(3.3.4)
is the inverse of the partial Euler product for the Riemann ze ta function, taken over
all primes below x, evaluated at the point s = 1. The number D(x) gives the limiting
density of integers having no prime factor smaller than x, taken on the interval [1 ,T ]
and letting T → ∞ while holding x ﬁxed. Now the set of integers below T =x2 having
no prime smaller than x consists of exactly the primes between x and x2. Letting π(x)
count the number of primes below x, the prime number theorem gives π(x) ∼ x
logx , and
this yields the asymptotic formula.
π(x2) −π(x) ∼ x2
logx2 − x
logx ∼ 1
2
x2
logx.
On the other hand, if the density D(x) in Merten’s theorem were asymptotically correct
already at T =x2 then it would predict the number of such primes to be about e−γ x2
logx .
The fact that e−γ = 0.561145... does not equal 1
2 , but is slightly larger, reﬂects the failure
of the inclusion-exclusion formula to give an asymptotic fo rmula in this range. This is a
basic diﬃculty studied by sieve methods.
A subtle consequence of this failure is that there must be occ asional unexpectedly
large ﬂuctuations in the number of primes in short intervals away from their expected
number. This phenomenon was discovered by H. Maier [210] in 1 985. It is interesting
to note that Maier’s argument used a “double counting” argum ent in a tabular array of
integers that resembles the array summations of Euler and Be rnoulli exhibited in section
2.2. His argument also used properties of the Buchstab funct ion discussed in section 3.6.
See Granville [139] for a detailed discussion of this large ﬂ uctuation phenomenon.
