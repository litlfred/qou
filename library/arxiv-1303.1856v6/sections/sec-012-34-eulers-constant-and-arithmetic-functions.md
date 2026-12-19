---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-012-34-eulers-constant-and-arithmetic-functions
section_title: "Euler's constant and arithmetic functions"
section_number: 3.4
pages: 36-39
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
the behavior of three basic arithmetic functions, the divis or functiond(n), Euler’s totient
function φ(n) and the sum of divisors function σ(n). For the divisor function d(n) it
arises in its average behavior, while for φ(n) and σ(n) it concerns extremal asymptotic
behavior and there appears in the form eγ. These extremal behaviors can be deduced
starting from Mertens’s results.
A basic arithmetic function is the divisor function
d(n) := # {d :d|n, 1 ≤d ≤n}.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 37
which counts the number of divisors of n. In 1849 Dirichlet [75] introduced a method to
estimate the average size of the divisor function and other a rithmetic functions. In the
statement of Dirichlet’s result {x} :=x − [x] denotes the fractional part x (mod 1).
Theorem 3.4.1. (Dirichlet 1849) (1) The partial sums of the divisor function satisfy
n∑
k=1
d(k) = n logn + (2γ − 1)n +O(√n) (3.4.1)
for 1 ≤n< ∞, where γ is Euler’s constant.
(2) The averages of the fractional parts of n
k satisfy
n∑
k=1
{n
k } = (1 −γ)n +O(√n) (3.4.2)
for 1 ≤n< ∞.
Proof. Dirichlet’s proof starts from the identity
n∑
k=1
d(k) =
n∑
k=1
⌊n
k ⌋, (3.4.3)
which relates the divisor function to integer parts of a scal ed harmonic series. The right
side of this identity is approximated using the harmonic sum estimate
n∑
k=1
n
k =n logn +γn +O(1),
in which Euler’s constant appears. The diﬀerence term is the s um of fractional parts.
In Sect. 2 Dirichlet formulates the “hyperbola method” to co unt the sum of the lattice
points on the right side of (3.4.3), and in Sect. 3 he applies t he method to get (1).
In Sect. 4 he compares the answer (3.4.1) with (3.4.3) and obt ains the formula (3.4.2)
giving (2). A modern treatment of the hyperbola method appea rs in Tenenbaum [293,
I.3.2]. □
The problem of obtaining bounds for the size of the remainder term in (3.4.1),
∆( n) :=
n∑
k=1
d(k) − (n logn + (2γ − 1)n), (3.4.4)
is now called the Dirichlet divisor problem. This problem seeks the best possible bound
for the exponent θ of the form |∆( n)| =O(nθ+ǫ), valid for any given ǫ> 0 for 1 ≤n< ∞,
with O-constant depending on ǫ. This problem appears to be very diﬃcult. Dirichlet’s
argument shows that the size of the remainder term ∆( n) is dominated by the remainder
term in the fractional part sum (3.4.2). In 1916 Hardy [155] e stablished the lower bound
θ ≥ 1
4 . The exponent θ = 1/4 is conjectured to be the correct answer, and would
correspond to an expected square-root cancellation. The be st Ω-result on ﬂuctuations
of ∆( n), which does not change the lower bound exponent, is that of S oundararajan
[283] in 2003. Concerning upper bounds, a long sequence of im provements in exponent
bounds has arrived at the current record θ ≤ 131
416 ≈ 0.31490, obtained by Huxley ([168],
[169]) in 2005. Tsang [302] gives a recent survey on recent wo rk on ∆( n) and related
problems.
Dirichlet noted that (3.4.2) implies that the fractional pa rts {{n
k }; 1 ≤ k ≤ n} are
far from being uniformly distributed (mod 1). In Sect. 4 of [7 5] he proved that the
set of fractional parts k having 0 ≤ { n
k } ≤ 1
2 has a limiting frequency (2 − log 4)n =
38 JEFFREY C. LAGARIAS
(0.61370... )n. and those with 1
2 < {n
k } < 1 have the complementary density (log 4 −
1)n = (0.38629... )n, as n → ∞.
In 1898 de La Vall´ ee Poussin [189] generalized the fractional part sum estimate (3.4.2)
above to summation over k restricted to an arithmetic progression. He showed for each
integera ≥ 1 and integer 0 <b ≤a,
(n−b)/a∑
k=0
{ n
ak +b } = 1
a (1 −γ)n +O(√n),
for 1 ≤n< ∞, with O-constant depending on a. He comments that it is very remarkable
that these fractional parts approach the same average value 1 −γ no matter which
arithmetic progression we restrict them to. Very recently P illichshammer [246] presented
further work in this direction.
We next consider Euler’s totient function
φ(n) := # {j : 1 ≤j ≤n, with gcd(j,n ) = 1 },
which has φ(n) = |(Z/nZ)∗|. Euler’s constant appears in the asymptotics of the minimal
growth rate (minimal order) of φ(n). In 1903 Edmund Landau [195] showed the following
result, which he also presented later in his textbook [196, p p. 216–219].
Theorem 3.4.2. (Landau 1903) Euler’s totient functionφ(n) has minimal order n
log logn .
Explicitly,
lim inf
n→∞
φ(n) log logn
n =e−γ.
Sinceφ(n) = n∏
p|n(1− 1
p ), its extremal behavior is attained by the primorial numbers,
which are the numbers that are products of the ﬁrst k primes, i.e. Nk :=p1p2 · · ·pk, for
exampleN4 = 2 · 3 · 5 · 7 = 210. The result then follows using Mertens’s product theorem.
The sum of divisors function is given by
σ(n) :=
∑
d|n
d,
so that e.g. σ(6) = 12 . Euler’s constant appears in the asymptotics of the maximal
growth rate (maximal order) of σ(n). In 1913 Gronwall [145] obtained the following
result.
Theorem 3.4.3. (Gronwall 1913) The sum of divisors function σ(n) has maximal order
n log logn. Explicitly,
lim sup
n→∞
σ(n)
n log logn =eγ.
Forσ(n) the extremal numbers form a very thin set, with a more compli cated descrip-
tion, which was analyzed by Ramanujan [253] in 1915 (see also Ramanujan [255]) and
Alaoglu and Erd˝ os [3] in 1944. They have the property that th eir divisibility by each
prime pep(n) has exponent ep(n) → ∞ as n → ∞, see Section 3.7 and formula (3.7.3).
The Euler totient function φ(n) and the sum of divisors function σ(n) are related by
the inequalities
6
π2n2 <φ (n)σ(n) ≤n2,
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 39
which are easily derived from the identity 30
φ(n)σ(n) = n2 ∏
pe||n
e≥1
(
1 − 1
pe+1
)
.
We note that the ratio of extremal behaviors of the “smallest ” φ(n), resp. the “largest”
σ(n), given in Theorem 3.4.2 and Theorem 3.4.3 have a product asy mptotically growing
like n2. The extremal numbers Nk = p1p2 · · ·pk in Landau’s theorem are easily shown
to satisfy φ(Nk)σ(Nk) ∼ 6
π2Nk2 as Nk → ∞ . The extremal numbers ˜ n in Gronwall’s
theorem can be shown to satisfy the other bound
φ(˜n)σ(˜n) ∼ ˜n2
as ˜n → ∞. The latter result implies that the Gronwall extremal numbe rs satisfy
lim
˜n→∞
φ(˜n) log log ˜n
˜n =e−γ,
showing they are asymptotically extremal in Landau’s theor em as well.
In Sections 3.7 and 3.8 we discuss more recent results showin g that the Riemann
hypothesis is encoded as an assertion as to how the extremal l imits are approached in
Landau’s theorem and Gronwall’s theorem.
