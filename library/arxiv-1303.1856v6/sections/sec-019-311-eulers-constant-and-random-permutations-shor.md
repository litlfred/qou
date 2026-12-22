---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-019-311-eulers-constant-and-random-permutations-shor
section_title: "Euler's constant and random permutations: shortest cycle"
section_number: 3.11
pages: 56-59
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
striking parallels between the distribution of cycles of ra ndom permutations of SN and
the distributions of factorizations of random numbers in an interval [1,n ], particularly
concerning the number of these having factorizations of res tricted types, allowing either
factorizations with only small factors, treated in Section 3.5, or having only large prime
factors, treated in Section 3.6, where we take N to be on the order of log n. This
relation was ﬁrst observed by Knuth and Trabb-Pardo [180], w hose 1976 work (already
mentioned in Sections 3.5 and 3.10) was done to analyze the pe rformance of an algorithm
for factoring integers by trial division. They observed in [ 180, Sect. 10, p. 344]:
Therefore, if we are factoring the digits of a random m-digit number, the
distribution of the number of digits in its prime factors is approximately
the same as the distribution of the cycle lengths in a random p ermutation
on m elements! (Note that there are approximately ln m factors, and
lnm cycles.)
They uncovered this connection after noticing that the Shep p-Lloyd formula for Golomb’s
constant λ in (3.10.7), as evaluated by Mitchell [221], agreed to 10 pla ces with their
calculation of Dickman’s constant, as deﬁned by (3.10.8). A comparison of the k-th
longest cycle formulas of Shepp and Lloyd in Theorem 3.10.2 f or cycles of length αN
then revealed matching relatives ρk(x) of the Dickman function (deﬁned in Section 3.5).
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 57
These parallels extend to the appearance of the Buchstab fun ction in the distribution of
random permutations having no short cycle, as we describe be low.
Concerning the shortest cycle, recall ﬁrst that a special ca se of Theorem 3.10.2(2)
shows that the expected length of the shortest cycle is
E[m(σ)] = e−γ logN (1 +o(1)) as N → ∞,
It is possible to get exact combinatorial formulas for the pr obability
P (N,m ) := Prob[ m(σ) ≥m : σ ∈SN ].
that a permutation has no cycle of length shorter than m. There are several limiting
behaviors of this probability as N → ∞ , depending on the way m = m(N ) grows as
N → ∞. There are three regimes, ﬁrst, where m is constant, secondly where m(N ) = αN
grows proportionally to N , with 0 <α ≤ 1 (i.e. only long cycles occur) and thirdly, the
intermediate regime, where m(N ) → ∞ but m(N )
N → 0 as N → ∞.
First, suppose that m(N ) = m is constant. This case has a long history. The derange-
ment problem (Probl` eme des m´ enages), concerns the probability that a permutation has
no ﬁxed point, which is the case m = 2. It was raised by R´ emond de Montmort [256] in
1708 and solved by Nicholas Bernoulli in 1713, see [257, pp. 3 01–303]. The derangement
problem was also solved by Euler in 1753 [102, E201], who was u naware of the earlier
work. The well known answer is that
P (N, 2) =
N∑
j=0
(−1)j
j! ,
and this exact formula yields the result
lim
N →∞
P (N, 2) = 1
e.
In 1952 Gruder [147] gave a generalization for permutations having no cycle shorter than
a ﬁxed m, as follows.
Theorem 3.11.1. (Gruder 1952) For ﬁxed m ≥ 1 there holds
lim
N →∞
Prob[m(σ) ≥m : σ ∈SN ] = e−Hm−1, (3.11.1)
in which Hm denotes the m-th harmonic number.
Proof. Let PN (m,k ) count the number of permutations of N having exactly k cycles,
each of length at least m, and set PN (m) =∑ N
k=1PN (m,k ), so that P (N,m ) = PN (m)
N ! .
These are given in the exponential generating function
∞∑
N =0
zN
N !
( N∑
k=1
PN (m,k )uk
)
= exp
[
u(log 1
1 −x −
m−1∑
j=1
xj
j )
]
=
exp
[
−u
(
x + x2
2 + · · · + xm−1
m−1
)]
(1 −x)u .
Gruder [147, Sect. 8, (85)] derives from the case u = 1,
∞∑
N =0
PN (m)xN
N ! =
exp
(
−x − x2
2 − · · · − xm−1
m−1
)
1 −x .
Using this fact Gruder [147, Sect. 9, eqn. (94)] derives lim N →∞ N !
PN (m) =eHm−1 , giving
the result. □
58 JEFFREY C. LAGARIAS
Gruder also observes that one obtains Euler’s constant from these values via the scaling
limit
lim
m→∞
lim
N →∞
mP (N,m ) = e−γ.
An asymptotic expansion concerning convergence to the limi t (3.11.1) for constant m
is now available in general circumstances. Panario and Rich mond [242, Theorem 3, eq.
(9)], give such an asymptotic expansion for the r-th largest cycle being ≥m for a large
class of probability models.
Secondly, for the intermediate range where m =m(N ) → ∞ with m
N → 0 as N → ∞,
there is the following striking universal limit estimate, i n which e−γ appears.
Theorem 3.11.2. (Panario and Richmond 2001) Consider permutations on N letters
whose shortest cycle m(σ) ≥m. Suppose that m =m(N ) depends on N in such a way
that m(N ) → ∞ and m(N )
N → 0 both hold as N → ∞. Under these conditions we have
Prob[m(σ) ≥m(N ) : σ ∈SN ] ∼ e−γ
m , as N → ∞.
Proof. This result is deducible form a general asymptotic result of Panario and Richmond
[242, Theorem 3, eq. (11)], which applies to distribution of the r-th largest cycle of a
logarithmic combinatorial structure. □
Thirdly, we consider the large range, concerning those perm utations having shortest
cycle of length at least a constant fraction αN of the size of the permutation. Here the
resulting scaled density involves the Buchstab function ω(u) treated in Section 3.6, with
α = 1
u , with u> 1.
Theorem 3.11.3. (Panario and Richmond 2001) Consider permutations on N letters
whose shortest cycle m(σ) ≥m. Suppose that m =m(N ) depends on N in such a way
that m(N )
N →α holds as N → ∞ , with 0< α≤ 1. Under these conditions we have, for
ﬁxed 0<α ≤ 1, that
Prob[m(σ)>αN : σ ∈SN ] ∼ω(1/α) 1
αN, as N → ∞, (3.11.2)
whereω(u) denotes the Buchstab function.
Proof. This result follows from a general result of Panario and Rich mond [242, Theorem
3, eq. (10)], which gives an asymptotic expansion for the r-th largest cycle. The proof
for this case uses in part methods of Flajolet and Odlyzko [12 0]. □
The matching of the large range estimate (3.11.2) as α → 0 with the intermediate
range estimate follows from the limiting behavior of the Buc hstab functionω(u) →e−γ as
u → ∞. One may compare Theorem 3.11.2 with the sieving result in The orem 3.6.1. They
are quite parallel, and in both cases the factor e−γ arises from the limiting asymptotic
behavior of the Buchstab function.
The appearance of the Buchstab function in the sieving model s in Section 3.6 and
the permutation cycle structure above is precisely account ed for in stochastic models
developed by Arratia, Barbour, and Tavar´ e [17], [18] in the late 1990’s, which they
termed Poisson-Dirichlet processes (and which we do not deﬁ ne here). They showed
([17], [19, Sec. 1.1, 1.2] that (logarithmically scaled) fa ctorizations of random integers,
and (scaled) cycle structures of random permutations as N → ∞ lead to identical limiting
processes. To describe the scalings, one considers an order ed prime factorization of an
random integer m =∏ n
i=1pi, with 2 ≤ p1 ≤ p2 ≤ · · · ≤ pk. Let k := Ω( m) count the
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 59
number of prime factors of m with multiplicity, one deﬁnes the logarithmically scaled
quantities
¯a∗
i := logpi
logm, 1 ≤i ≤k.
The random quantities drawn are (¯a∗
1, ¯a∗
2,..., ¯a∗
k), where k itself is also a random variable,
and these quantities sum to 1. To a random permutation σ of SN let a1 ≤ a2 ≤ · · · ≤
an(σ) represent the lengths of the cycles arranged in increasing o rder. Then associate to
σ the normalized cycle lengths
¯ai := ai
N, 1 ≤i ≤n.
Here n = n(σ) is a random variable, and these quantities also sum to 1. Arr atia,
Barbour and Tavar´ e [18] showed that in both cases, as N → ∞ (resp. n → ∞ ) these
random variables converge to a limiting stochastic process , a Poisson-Dirichlet process of
parameter 1. They furthermore noted ([19, p. 34]) that both m odels required exactly the
same normalizing constant: e−γ. The existence of a normalizing constant for Poisson-
Dirichlet processes was noted in 1977 by Vershik and Shmidt [ 311], who conjectured it
to be e−γ, and this was proved in 1982 by Ignatov [170].
The model for random cycles applies as well to random factori zation of polynomials
of degree N over the ﬁnite ﬁeld GF (q), as q → ∞, see Arratia, Barbour and Tavar´ e [16].
