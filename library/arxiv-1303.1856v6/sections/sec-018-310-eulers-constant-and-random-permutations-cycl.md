---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-018-310-eulers-constant-and-random-permutations-cycl
section_title: "Euler's constant and random permutations: cycle structure"
section_number: 3.10
pages: 51-56
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
note the symmetric group of all permutations on [1 ,N ] := {1, 2, 3, · · ·,N }. By a random
permutation we mean an element σ ∈ SN drawn with the uniform distribution, picked
with probability 1
N ! . We view σ as a product of distinct cycles, and let cj(σ) count the
52 JEFFREY C. LAGARIAS
number of cycles of length j in σ. Three interesting statistics on the cycle structure of
a permutation σ ∈SN are its total number of cycles
n(σ) :=
n∑
j=1
cj,
the length of its longest cycle
M (σ) := max {j : cj > 0},
and the length of its shortest cycle
m(σ) := min {j : cj > 0}.
Euler’s constant γ appears in connection with the the distributions of each of t hese
statistics, viewed as random variables on SN .
In 1939 J. Touchard [301, p. 247] expressed the distribution of cycle lengths using
exponential generating function methods. In 1944 Goncharo v [135, Trans. pp. 31-
34] (announced 1942 [134]) also gave generating functions, derived in a probabilistic
context. He showed that if one lets c(N,k ) denote the number of permutations in SN
having exactly k cycles, then one has the generating function
N∑
k=1
c(N,k )xk =x(x + 1)(x + 2) · · · (x +N − 1). (3.10.1)
Goncharov computed the mean and variance of the number of cyc les n(σ), as follows.
Theorem 3.10.1. (Touchard 1939, Goncharov 1944) Draw a random permutation σ
from the symmetric group SN on N elements with the uniform distribution.
(1) The expected value of the number of cycles in σ is:
E[n(σ)] = HN =
N∑
j=1
1
j.
In particular one has the estimate
E[n(σ)] = log N +γ +O( 1
N ).
(2) The variance of the number of cycles in σ is:
Var [n(σ)] := E[(n(σ) −E[n(σ)])2] = HN −HN,2 =
N∑
j=1
1
j −
N∑
j=1
1
j2.
In particular one has the estimate
√
Var [n(σ)] =
√
logN +
(γ
2 − π2
12
) 1√logN +O((logN )− 3
2 ).
Proof. In 1939 Touchard [301, p. 291] obtained the formula E[n(σ)] = HN . In 1944
Goncharov [135, Sect. 15] derived both (1) and (2), using (3. 10.1). A similar proof was
given in 1953 by Greenwood [144, p. 404]. Note also that for al lJ ≥ 1 the J-th moment
of n(σ) is given by
E[n(σ)J ] = 1
N ! (x d
dx )JMN (x) |x=1.
It follows using (3.10.1) that the J-th moment can be expressed as a polynomial in the
m-harmonic numbers HN,m for 1 ≤m ≤J.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 53
Goncharov [135, Sect. 16] used the moments to show furthermo re that the normalized
random variables ¯n(σ) := n(σ)−E[n(σ)]√
Var [n(σ)] satisfy a central limit theorem as N → ∞ , i.e.
they converge in distribution to standard unit normal distr ibution. □
Goncharov [135] also obtained information on the distribut ion of the maximum cycle
M (σ) as well. Deﬁne the scaled random variable L(N )
1 := 1
NM (σ). Then, as N →
∞, Goncharov showed these random variables have a limiting di stribution, with the
convergence in distribution L(N )
1 →d L1, in which L1 is the probability distribution
supported on [0, 1] whose cumulative distribution function
F1(α) := Prob[0 ≤ L1 ≤α]
is given for 0 ≤α ≤ 1 by
F1(α) = 1 +
⌊ 1
α ⌋∑
k=1
(−1)k
k!
∫
t1+···+tk ≤ 1
α
t1,··· ,tk ≥1
dt1
t1
dt2
t2
· · ·dtn
tn
. (3.10.2)
with F1(α) = 1 for α ≥ 1. Much later Knuth and Trabb-Pardo [180, Sec. 10] in 1976
showed that this distribution is connected to the Dickman fu nction ρ(u) in Section 3.5
by
F1(α) = ρ( 1
α ), 0 ≤α ≤ 1, (3.10.3)
and this yields the previously given formula (3.5.3). From t his connection we deduce
that this distribution has a continuous density f1(α)dα given by
f1(α) = −ρ′( 1
α ) 1
α2 =ρ( 1 −α
α ) 1
α,
with the last equality deduced using the diﬀerential-diﬀeren ce equation ( ??) for ρ(u).
In 1966 Shepp and Lloyd [268] obtained detailed information on the distribution of
both m(σ) and M (σ) and also of the r-th longest and r-th shortest cycles. Euler’s
constant appears in the distributions of longest and shorte st cycles, as follows.
Theorem 3.10.2. (Shepp and Lloyd 1966) Pick a random permutation σ onN elements
with the uniform distribution.
(1) Let Mr(σ) denote the length of the r-th longest cycle under iteration of the per-
mutation σ ∈SN . Then the k-th moment E[Mr(σ)k] satisﬁes, for k ≥ 1 and r ≥ 1, as
N → ∞,
lim
N →∞
E[Mr(σ)k]
Nk =Gr,k,
for positive limiting constants Gr,k. These constants are explicitly given by
Gr,k =
∫ ∞
0
xk−1
k!
Ei(−x)r−1
(r − 1)! e−Ei(−x)e−xdx, (3.10.4)
in which Ei(−x) =
∫ ∞
x
e−t
t dt is the exponential integral. They satisfy, for ﬁxed k, as
r → ∞,
lim
r→∞
(k + 1)rGr,k = 1
k!e−kγ,
in which γ is Euler’s constant.
(2) Let mr(σ) denote the length of the r-th shortest cycle of the permutation σ ∈SN .
Then the expected value E[mr(σ)] satisﬁes, as N → ∞,
lim
N →∞
E[mr(σ)]
(logN )r = 1
r!e−γ. (3.10.5)
54 JEFFREY C. LAGARIAS
Furthermore the k-th moment E[mr(σ)k] for k ≥ 2 and r ≥ 1 satisﬁes, as N → ∞,
lim
N →∞
E[mr(σ)k]
Nk−1(logN )r−1 = 1
(r − 1)!
∫ ∞
0
xk−1
(k − 1)!eEi(−x)e−xdx. (3.10.6)
Proof. The exponential integral Ei(x), deﬁned for x <0 is given in (2.5.13). Here (1)
appears in Shepp and Lloyd [268, eqns. (13) and (14) ﬀ., p. 347] . Here (2) appears as
[268, eqn. (22), p. 352]. □
Shepp and Lloyd [268] also obtained the limiting distributi on of the r-th longest cy-
cle as N → ∞ . In terms of the scaled variables L(N )
r := 1
NMr(σ), they deduced the
convergence in distribution
L(N )
r − →d Lr,
in which Lr is a distribution supported on [0 , 1
r ] whose cumulative distribution function
Fr(α) := Prob[0 ≤ L1 ≤α], 0 ≤α ≤ 1
r,
is given by
Fr(α) = 1 +
⌊ 1
α ⌋∑
k=r
(−1)k−r+1
(r − 1)!(k −r)!k
∫
t1+···+tk ≤ 1
α
t1,··· ,tk ≥1
dt1
t1
dt2
t2
· · ·dtn
tn
,
and we set Fr(α) = 1 for 1
r ≤α< ∞. This extends to general r the case r = 1 treated
by Goncharov [135]. In 1976 Knuth and Trabb-Pardo [180, Sec. 4] deﬁned ρr(u) by
ρr(u) := Fr( 1
u ), so that ρ1(u) = ρ(u) by (3.10.3). The functions ρr(u) for r ≥ 1 are
uniquely determined by the conditions
(1) (Initial condition) For 0 ≤u ≤ 1, it satisﬁes
ρr(u) = 1.
(2) (Diﬀerential-diﬀerence equation) For u> 1,
uρ
′
r(u) = −ρr(u − 1) +ρr−1(u − 1),
with the convention ρ0(u) ≡ 0.
Knuth and Trabb-Pardo formulated these conditions in the in tegral equation form
ρr(u) = 1 −
∫ u
1
(ρr(t − 1) −ρr−1(t − 1))dt
t .
One may directly check that these equations imply ρr(u) = 1 for 0 ≤u ≤r.
Associated to the longest cycle distribution is another int eresting constant
λ :=G1,1 = lim
N →∞
E[M (σ)]
N .
The formula (3.10.4) gives
λ =
∫ ∞
0
e−x−Ei(−x)dx = 0.62432 99885... (3.10.7)
This constant λ is now named the Golomb-Dickman constant in Finch [116, Sec. 5.4],
for the following reasons. It was ﬁrst encountered in 1959 wo rk of Golomb, Welch and
Goldstein [129], in a study of the asymptotics of statistics associated to shift register
sequences. Their paper expressed this constant by an integr al involving a solution to a
diﬀerential-diﬀerence equation, described later in Golomb [ 131, p. 91, equation (33)]. In
1964 Golomb [130] asked for a closed form for this constant, a nd the Shepp and Lloyd’s
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 55
work answered it with (3.10.7) above. It was evaluated to 53 p laces by Mitchell [221] in
1968. In 1976 Knuth and Trabb-Pardo [180, Sect. 10] showed th at
λ = 1 −
∫ ∞
1
ρ(u)
u2 du, (3.10.8)
where ρ(x) is the Dickman function discussed in Section 3.5. This asso ciates the name
of Dickman with this constant. In fact the constant already a ppears in de Bruijn’s 1951
work [51, (5.2)], where he showed
λ =
∫ ∞
0
ρ(u)
(u + 1)2du,
as noted Wheeler [316, p. 516]. According to Golomb [131, p. 1 92] another integral
formula for this constant, found by Nathan Fine, is
λ =
∫ 1
0
eLi(x)dx, (3.10.9)
in which Li(x) :=
∫x
0
dt
logt for 0 ≤x< 1. In 1990 Wheeler [316, pp. 516–517] established
the formula
λ =
∫ ∞
0
ρ(u)
u + 2du
empirically noted earlier by Knuth and Trabb-Pardo, and als o the formula
λ =eγ
∫ ∞
0
e−Ein(t)−2tdt,
in which Ein(t) is given in (3.5.5). The Golomb-Dickman constant λ is not known to
be related to either Euler’s constant γ or the Euler-Gompertz constant δ, and it is not
known whether it is irrational or transcendental.
The Golomb-Dickman constant λ appears as a basic statistic in the limit distribution
L1 for the scaled longest cycle, whose expected value is given b y
E[L1] =
∫ 1
0
αdF 1(α) = −
∫ 1
0
1
αρ
′
( 1
α )dα.
Letting x = 1
α we obtain
E[L1] = −
∫ ∞
1
ρ′(x)
x dx =
∫ ∞
1
ρ(x − 1)dx
x2 =λ,
see [180, (9.2)].
In 1996 Gourdon [138, Chap. VII, Th´ eor` eme 2] determined a c omplete asymptotic
expansion of the expected values E[M (σ)] as N → ∞ in powers of 1
N , which both the
Golomb-Dickman constant and Euler’s constant appear, with the initial terms being
E[M (σ)] = λN + 1
2λ − eγ
24
1
N +O
( 1
N 2
)
.
The omitted higher order terms for k ≥ 2 in Gourdon’s asymptotic expansion are of
form Pk(N )
N k in which each Pk(N ) is a oscillatory function of N which is periodic with an
integer period pk that grows with k as k → ∞.
A result in a diﬀerent direction relates Euler’s constant to t he probability of all cycles
having distinct lengths as N → ∞. This result follows from work of D. H. Lehmer [200].
56 JEFFREY C. LAGARIAS
Theorem 3.10.3. (Lehmer 1972) Draw a random permutation σ on N elements with
the uniform distribution. Let Pd(N ) denotes the probability that the cycles of σ have
distinct lengths, then
lim
N →∞
Pd(N ) = e−γ.
Proof. The cycle lengths of a permutation σ form a partition λ = (1c1, 2c2, · · ·,N cN ) of
N ( written λ ⊢N ), having n(λ) = c1 +c2 + · · ·+cN cycles with cycle length j occurring
cj times. The number of permutations N (λ) giving rise to a given partition λ is
N (λ) = N !
c1!c2! · · ·cN !1c12c2 · · ·NcN
,
and by deﬁnition we have
1
N !
∑
λ⊢N
N (λ) = 1.
In the case that all cycles are of distinct lengths, then all ci = 0 or 1, and the formula
for N (λ) becomes
N (λ) = N !
a1a2 · · ·an
,
in whicha1 <a 2 < · · ·<a n withn =n(λ) are the lengths of the cycles. (The division by
ai reﬂects the fact that a cyclic shift of a cycle is the same cycl e.) Lehmer [200] assigned
weights (1c12c2 · · ·NcN )−1 to each partition, and counted diﬀerent sets of such weighted
partitions. Theorem 2 counted partitions with distinct sum mands, in his notation
W ∗
N :=
∑
λ⊢N
′ 1
a1a2 · · ·an
,
with the prime indicating the sum runs over partitions havin g distinct parts. and showed
that W ∗
N → e−γ as N → ∞ . (Lehmer’s weights agree with the weights assigned to
partitions from the uniform distribution on SN only for those partitions having distinct
parts.) □
