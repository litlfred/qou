---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-013-35-eulers-constant-and-sieve-methods-the-dickman
section_title: "Euler's constant and sieve methods: the Dickman function"
section_number: 3.5
pages: 39-42
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
stant appears in connection with statistics on the sizes of p rime factors of general integers.
Let Ψ( x,y ) count the number of integers n ≤ x having largest prime factor no larger
thany. These are the numbers remaining if one sieves out all intege rs divisible by some
prime exceeding y. The Dirichlet series associated to the set of integers havi ng no prime
factor >y is the partial zeta function
ζ(s;y) :=
∏
p≤y
(
1 − 1
ps
) −1
, (3.5.1)
and we have
ζ(1;y) = 1
D(y),
where D(y) is given in (3.3.4). It was shown by Dickman [73] in 1930 that , for each
u > 0, a positive fraction of all integers n ≤ x have all prime factors less than x1/u.
More precisely, one has the asymptotic formula
Ψ(x,x
1
u ) ∼ρ(u)x,
for a certain function ρ(u), now called the Dickman function . The notation ρ(u) was
introduced by de Bruijn [50], [51].) This function is determ ined for u ≥ 0 by the prop-
erties:
(1) (Initial condition) For 0 ≤u ≤ 1, it satisﬁes
ρ(u) = 1.
(2) (Diﬀerential-diﬀerence equation) For u ≥ 1,
uρ′(u) = −ρ(u − 1).
30 pe||n means pe|n and pe+1 ∤ n.
40 JEFFREY C. LAGARIAS
The Dickman function is alternatively characterized as the solution on the real line to
the integral equation
uρ(u) =
∫ 1
0
ρ(u −t)dt, (3.5.2)
(for uρ(u)) with initial condition as above, extended to require that ρ(u) = 0 for all
u <0, as shown in de Bruijn [50, (2.1)]. Another explicit form fo r ρ(u) is the iterated
integral form
ρ(u) = 1 +
⌊u⌋∑
k=1
(−1)k
k!
∫
t1+···+tk ≤u
t1,...,tk≥1
dt1
t1
dt2
t2
· · ·dtk
tk
, (3.5.3)
which also occurs in connection with random permutations, s ee (3.10.2) ﬀ.
It is known that for u ≥ 1 the Dickman function ρ(u) is a strictly decreasing positive
function that decreases rapidly, satisfying
ρ(u) ≤ 1
Γ(u + 1),
see Norton [240, Lemma 4.7]. The key relation of the Dickman f unction to Euler’s
constant is that it has total mass eγ, see Theorem 3.5.1 below.
In 1951 N. G. de Bruijn [50] gave an exact expression for the Di ckman function as a
contour integral,
ρ(u) = 1
2πi
∫ i∞
−i∞
exp
(
γ +
∫ z
0
es − 1
s ds
)
e−uzdz (u> 0). (3.5.4)
One may also consider the one-sided Laplace transform of the Dickman function which
we denote
ˆρ(s) :=
∫ ∞
0
ρ(u)e−usdu,
following Tenenbaum [293, III.5.4]. This integral converg es absolutely for all s ∈ C
and deﬁnes ˆρ(s) as an entire function. To evaluate it, recall that the complementary
exponential integral
Ein(z) :=
∫ z
0
1 −e−t
t dt =
∞∑
n=1
(−1)n−1 1
n ·n!zn, (3.5.5)
is an entire function of z.
Theorem 3.5.1. (de Bruijn 1951, van Lint and Richert 1964) The one-sided Laplace
transform ˆρ(s) of the Dickman function ρ(u) is an entire function, given by
ˆρ(s) = eγ−Ein(s), (3.5.6)
in which Ein(s) is the complementary exponential integral. In particular, t he total mass
of the Dickman function is
ˆρ(0) =
∫ ∞
0
ρ(u)du =eγ. (3.5.7)
Proof. Inside de Bruijn’s formula (3.5.4) there appears the integr al
I(s) :=
∫ s
0
et − 1
t dt = −Ein(−s).
This formula determines the Fourier transform of the Dickma n function to be eγ+I(−it).
The change of variable s = −it yields the the one-sided Laplace transform of ρ(u) above.
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 41
The total mass identity (3.5.7) was noted in 1964 in van Lint a nd Richert [204]. Moreover
they noted that as u → ∞, ∫ u
0
ρ(t)dt =eγ +O
(
e−u)
.
A direct approach to the determination of the Laplace transf orm given in (3.5.6) was
given by Tenenbaum [293, III.5.4, Theorem 7] in 1995. His pro of uses a lemma showing
that for all s ∈ C /integerdivide(−∞, 0] one has
−I(−s) = Ein(s) = γ + logs +J(s), (3.5.8)
with
J(s) :=
∫ ∞
0
e−s−t
s +tdt. (3.5.9)
Tenenbaum sketches a direct arithmetic proof of the identit y (3.5.7) in [293, III.5 Exercise
2, p. 392]; in this argument the quantity eγ is derived using Mertens’s product theorem.
We note the identity
J(s) = E 1(s),
in which E 1(s) :=
∫ ∞
s
e−t
t dt is the principal exponential integral. The function E 1(s)
appeared in connection with Euler’s divergent series in Sec tion 2.5, see (2.5.14). □
In 1973 Chamayou [56] found a probabilistic interpretation of the Dickman function
ρ(x) which is suitable for computing it by Monte Carlo simulatio n.
Theorem 3.5.2. (Chamayou 1973) LetX1,X 2,X 3,... be a sequence of independent iden-
tically distributed random variables with uniform distrib ution on [0, 1]. Set
P (u) := Prob [X1 +X1X2 +X1X2X3 + · · · ≤u.]
This function is well deﬁned for u ≥ 0 and its derivative P ′(u) satisﬁes
ρ(u) = eγP ′(u).
A discrete identity relating the Dickman function and eγ was noted by Knuth and
Trabb-Pardo [180], which complements the continuous ident ity (3.5.7).
Theorem 3.5.3. (Knuth and Trabb-Pardo 1976) For 0 ≤x ≤ 1 the Dickman function
satisﬁes the identity
x +
∞∑
n=1
(x +n)ρ(x +n) = eγ. (3.5.10)
In particular, taking x = 0,
ρ(1) + 2ρ(2) + 3ρ(3) + · · · =eγ.
Proof. The identity (3.5.10) immediately follows from (3.5.7), us ing the integral equation
(3.5.2) for uρ(u). □
We conclude this section by using formulas above to deduce a c urious identity relating
a special value of this Laplace transform to the Euler-Gompe rtz constant δ given in
Section 2.4; compare also Theorem 3.16.2.
Theorem 3.5.4. The Laplace transform ˆρ(s) of the Dickman function ρ(u) is given at
s = 1 by
ˆρ(1) :=
∫ ∞
0
ρ(u)e−udu =e− δ
e.
in which δ :=
∫ 1
0
dv
1−logv is the Euler-Gompertz constant.
42 JEFFREY C. LAGARIAS
Proof. By deﬁnition ˆρ(1) =
∫ ∞
0 ρ(u)e−udu. We start from Hardy’s formula (2.5.11) for
the Euler-Gompertz constant:
δ =s(1) =
∫ ∞
0
e−w
1 +wdw.
Comparison with (3.5.9) then yields
E1(1) = J(1) =
∫ ∞
0
e−1−t
1 +tdt = δ
e.
Now (3.5.8) evaluated at s = 1 gives
Ein(1) = γ + E1(1) = γ + δ
e, (3.5.11)
which can be rewritten using (3.5.5) as
∫ 1
0
1 −e−t
t dt =γ + δ
e. (3.5.12)
We conclude from Theorem 3.5.1 that
ˆρ(1) = eγ−Ein(1) =e− δ
e,
which is the assertion. □
Hildebrand and Tenenbaum [165] and Granville [140] give det ailed surveys including
estimates for Ψ( x,y ), a ﬁeld sometimes called psixyology, see Moree [224]. It has re-
cently been uncovered that Ramanujan had results on the Dick man function in his ‘Lost
Notebook’, prior to the work of Dickman, see Moree [225, Sect . 2.4].
