---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-009-3-mathematical-developments
section_title: "Mathematical Developments"
section_number: 3
pages: 28-32
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
We now consider a collection of mathematical topics in which Euler’s constant appears.
3.1. Euler’s constant and the gamma function. Euler’s constant appears in several
places in connection with the gamma function. Already Euler noted a basic occurrence
of Euler’s constant with the gamma function,
Γ ′(1) = −γ. (3.1.1)
Thusγ appears in the Taylor series expansion of Γ( z) around the point z = 1. Further-
more Euler’s constant also appears (in the form eγ) in the Hadamard product expansion
for the entire function 1
Γ(z), which states:
1
Γ(z) =zeγz
∞∏
n=1
(
1 + z
n
)
e− z
n.
Euler’s constant seems however more tightly associated to t he logarithm of the gamma
function, which was studied by Euler [106, E368] and many sub sequent workers. The
function log Γ(z) is multivalued under analytic continuation, and many resu lts are more
elegantly expressed in terms of the digamma function , deﬁned by
ψ(z) := Γ ′(z)
Γ(z) = d
dz log Γ(z). (3.1.2)
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 29
The theory of the digamma function is simpler in some respect s because it is a mero-
morphic function. Nielsen [239, Chap. 1] presents results a nd some early history, and
Ferraro [115] describes the work of Gauss on these functions .
We recall a few basic facts. The digamma function satisﬁes th e diﬀerence equation
ψ(z + 1) = ψ(z) + 1
z, (3.1.3)
which is inherited from the functional equation zΓ(z) = Γ( z + 1). It has an integral
representation, valid for Re(z)> 0,
ψ(z) =
∫ ∞
0
(e−t
t − e−zt
1 −e−t
)
dt,
found in 1813 by Gauss [124, Art. 30 ﬀ] as part of his investiga tion of the hypergeometric
function 2F1(α,β ;γ;x) (see [115]). The diﬀerence equation gives
ψ(x) = ψ(x +n) −
n−1∑
j=0
1
x +j
from which follows
ψ(x) = lim
n→∞
(
logn −
n−1∑
j=0
1
x +j
)
.
This limit is valid for all x ∈ C /integerdivide Z≤0, using the fact that ψ(x) − logx goes uniformly to
0 in the right half-plane as Re(x) → ∞ ([239, p. 85, 93]). This formula gives ψ(1) = −γ,
a fact which also follows directly from (3.1.1).
Euler’s constant appears in the values of the digamma functi on ψ(x) at all positive
integers and half-integers. In 1765 Euler [106, E368] found the values Γ( 1
2 ), Γ(1) and
Γ ′( 1
2 ), Γ ′(1). These values determines ψ(1/2),ψ (1), and then, by using the diﬀerence
equation (3.1.3), the values of ψ(x) for all half-integers.
Theorem 3.1.1. (Euler 1765) The digamma function ψ(x) := Γ ′(x)
Γ(x) satisﬁes, for inte-
gers n ≥ 1,
ψ(n) = −γ +Hn−1
using the convention that H0 = 0. It also satisﬁes, for half integers n + 1
2 , and n ≥ 0,
ψ(n + 1
2 ) = −γ − 2 log 2 + 2H2n−1 −Hn−1,
using the additional convention H−1 = 0.
Proof. The ﬁrst formula follows from ψ(1) = −γ using (3.1.3). The second formula will
follow from the identity
ψ( 1
2 ) = −γ − 2 log 2, (3.1.4)
because the diﬀerence equation (3.1.3) then gives
ψ(n + 1
2 ) = ψ( 1
2 ) + 2
(
1 + 1
3 + · · · + 1
2n − 1
)
.
To obtain (3.1.4) we start from the duplication formula for t he gamma function
Γ(2z) = 1√π 22z−1Γ(z)Γ(z + 1
2 ). (3.1.5)
We logarithmically diﬀerentiate this formula at z = 1
2, and solve for ψ( 1
2 ). □
30 JEFFREY C. LAGARIAS
The next two results present expansions of the digamma funct ion that connect it with
integer zeta values. The ﬁrst one concerns its Taylor series expansion around the point
z = 1.
Theorem 3.1.2. (Euler 1765) The digamma function has Taylor series expansion
aroundz = 1 given by
ψ(z + 1) = −γ +
∞∑
k=1
(−1)k+1ζ(k + 1)zk (3.1.6)
This expansion converges absolutely for |z|< 1.
Remark. The pattern of Taylor coeﬃcients in (3.1.6) has the k = 0 term formally
assigning to “ζ(1)” the value γ.
Proof. Euler [106, E368, Sect. 9] obtained a Taylor series expansio n around z = 1 for
log Γ(z), given as (2.3.3) (with x =z − 1). Diﬀerentiating it term by term with respect
to x yields (3.1.6). □
The second relation to zeta values concerns the asymptotic e xpansion of the digamma
function around z = +∞, valid in the right half-plane. In this formula the non-posi tive
integer values of the zeta function appear.
Theorem 3.1.3. The digamma function ψ(z) has the asymptotic expansion
ψ(z + 1) ∼ logz +
∞∑
k=1
(−1)kζ(1 −k)
(1
z
) k
, (3.1.7)
which is valid on the sector −π +ǫ ≤ argz ≤π −ǫ, for any given ǫ> 0. This asymptotic
expansion does not converge for any value of z.
The statement that (3.1.7) is an asymptotic expansion means : For each ﬁnite n ≥ 1,
the estimate
ψ(z + 1) = log z +
n∑
k=1
(−1)kζ(1 −k)
(1
z
) k
+O(z−n−1)
holds on the sector −π +ǫ ≤ argz ≤π −ǫ, with ǫ> 0 where the implied constant in the
O-symbol depends on both n and ǫ.
Theorem 3.1.3 does not seem to have been previously stated in this form, with coef-
ﬁcients containing ζ(1 −k). However it is quite an old result, stated in the alternate
form
ψ(z + 1) ∼ logz − B1
z −
∞∑
k=1
B2k
2k
1
z2k. (3.1.8)
The conversion from (3.1.8) to (3.1.7) is simply a matter of s ubstituting the formulas for
the zeta values at negative integers: ζ(0) = − 1
2 =B1 and ζ(1 −k) = ( −1)k+1Bk
k , noting
B2k+1 = 0 for k ≥ 1, see [87, Sec. 1.18], [1, (6.3.18)]. As a formal expansion (3.1.8)
follows either from Stirling’s expansion of sums of logarit hms obtained in 1730 ([291,
Prop. 28], c.f. Tweddle [306, Chap. 1]), or from Euler’s expa nsion of log Γ( z) given
in (2.3.5), by diﬀerentiation term-by-term. Its rigorous in terpretation as an asymptotic
expansion having a remainder term estimate valid on the larg e region given above is due
to Stieltjes. In his 1886 French doctoral thesis Stieltjes [ 287] treated a general notion
of an asymptotic expansion with remainder term, including t he case of an asymptotic
expansion for log Γ( a) ([287, Sec. 14–19]). In 1889 Stieltjes [288] presented a de tailed
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 31
derivation of an asymptotic series for log Γ( a), whose methods can be used to derive the
result (3.1.8) above.
Proof. The 1889 formula of Stieltjes [288] for log Γ( a) embodys Stirling’s expansion with
an error estimate. Stieltjes ﬁrst introduced the function J(a) deﬁned by
log Γ(a) = (a − 1
2 ) loga −a + 1
2 log(2π) +J(a).
His key observation is that J(a) has an integral representation
J(a) =
∫ ∞
0
P (x)
x +adx, (3.1.9)
in which P (x) is the periodic function
P (x) = 1
2 −x + ⌊x⌋ = −B1(x − ⌊x⌋),
where B1(x) is the ﬁrst Bernoulli polynomial. He observes that the inte gral formula
(3.1.9) has the merit that it converges on the complex a-plane aside from the negative
real axis, unlike two earlier integral formulas for J(a) of Binet,
J(a) =
∫ ∞
0
( 1
1 −e−x − 1
x − 1
2
) e−ax
x dx,
and
J(a) = 1
π
∫ ∞
0
a
a2 +x2 log
( 1
1 −e−2πx
)
dx,
which are valid on the half-plane Re(a) > 0. He now repeatedly integrates (3.1.9) by
parts to obtain a formula 26 for log Γ(a), valid on the entire complex plane aside from
the negative real axis,
log Γ(a) = (a − 1
2 ) loga −a + 1
2 log(2π) + |B2|
1 · 2a − |B4|
3 · 4a3 + · · ·+ (−1)k−1|B2k|
(2k − 1)2ka 2k−1 +Jk(a),
(3.1.10)
in which Jk(a) =
∫ ∞
0
Pk(x)
(x+a)2k+1dx where Pk(x) is periodic and given by its Fourier series
Pk(x) = ( −1)k(2k)!
∞∑
n=1
1
22k(πn)2k+1 sin(2πnx),
and is related to the (2 k + 1)-st Bernoulli polynomial. He obtains an error estimate f or
Jk(a) ([288, eqn. (34)]), valid for −π +ǫ<θ<π −ǫ, that
|Jk(Reiθ)|< |B2k+2|
(2k + 2)(2k + 1) (sec 1
2θ)2k+2R−2k−1.
We obtain a formula for ψ(a) by diﬀerentiating (3.1.10), and using B2k = (−1)k−1|B2k|
gives
ψ(a) = log a − 1
2a − B2
2a2 − B4
4a4 − · · · − B2k
2ka 2k +J
′
k(a).
This formula gives the required asymptotic expansion for ψ(a), as soon as one obtains
a suitable error estimate for J
′
k(a), which may be done on the same lines as for Jk(a).
The asymptotic expansion (3.1.8) follows after using ψ(a + 1) = ψ(a) + 1
a , which has the
eﬀect to reverse the sign of the coeﬃcient of 1
a .
26In Stieltjes’s formula Bj denotes the Bernoulli number |B2j |in (2.2.6). We have altered his notation
to match (2.2.6).
32 JEFFREY C. LAGARIAS
The formula (3.1.7) follows by direct substitution of the ze ta values ζ(0) = − 1
2 =B1
and ζ(1 −k) = ( −1)k+1Bk
k for k ≥ 2, noting B2k+1 = 0 for k ≥ 1, see [87, Sec. 1.18], [1,
(6.3.18)].
Finally, the known growth rate for even Bernoulli numbers,
|B2n| ∼ 2
(2π)2n (2n)! ∼ 4√πn(πe)−2nn2n.
implies that the asymptotic series (3.1.7) diverges for all ﬁnite values of z. □
A consequence of the asymptotic expansion (3.1.7) for ψ(x) is an asymptotic expansion
for the harmonic numbers, given by
Hn ∼ logn +γ +
∞∑
k=1
(−1)kζ(1 −k) 1
nk. (3.1.11)
This is obtained on taking z = n in (3.1.6) and substituting ψ(n + 1) = Hn −γ. Sub-
stituting the zeta values allows this expansion to be expres sed in the more well-known
form
Hn ∼ logn +γ −B1
n −
∞∑
k=2
B2k
2k
1
n2k,
∼ logn +γ + 1
2n − 1
12n2 + 1
120n4 − 1
252n6 + · · ·
Note that although Hn has jumps of size 1
n at each integer value, nevertheless the as-
ymptotic expansion is valid to all orders ( 1
n )k fork ≥ 1, although the higher order terms
are of magnitude much smaller than the jumps.
Theorem 3.1.2 and Theorem 3.1.3 (2) have the feature that the se two expansions
exhibit between them the full set of integer values ζ(k) of the Riemann zeta function,
with Euler’s constant appearing as a substitute for “ ζ(1)”. This is a remarkable fact.
