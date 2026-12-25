---
doc_id: arxiv-1303.1856v6
doc_title: "EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS"
section_id: sec-014-36-eulers-constant-and-sieve-methods-the-buchsta
section_title: "Euler's constant and sieve methods: the Buchstab function"
section_number: 3.6
pages: 42-44
source_pdf: 1303.1856v6.pdf
source_sha256: f1b94683051164c1
toc_source: outline
---
stant also arises in sieve methods in number theory in the com plementary problem where
one removes integers having some small prime factor. Let Φ( x,y ) count the number of
integers n ≤ x having no prime factor p ≤ y. In 1937 Buchstab [52] (see also [53])
established for u> 1 an asymptotic formula
Φ(x,x
1
u ) ∼uω (u) x
logx,
for a certain function ω(u) named by de Bruijn [49] the Buchstab function.
The Buchstab function is deﬁned for u ≥ 1 by the properties:
(1) (Initial conditions) For 1 ≤u ≤ 2, it satisﬁes
ω(u) = 1
u.
(2) (Diﬀerential-diﬀerence equation) For u ≥ 2,
(uω (u))
′
=ω(u − 1).
This function is alternatively characterized as the soluti on on the real line to the integral
equation
uω (u) = 1 +
∫ u−1
1
ω(t)dt, (3.6.1)
as shown in de Bruijn [49, (2.1)], who determined properties of this function. Another
explicit formula for this function, valid for u> 2, is
uω(u) = 1 +
∑
2≤k≤⌊u⌋
1
k!
∫
1/u≤yi≤1
1/u≤1−(y1+y2+···+yk−1)≤1
dy1dy2 · · ·dyk−1
y1y2 · · ·yk−1(1 − (y1 +y2 + · · · +yk−1)).
EULER’S CONSTANT: EULER’S WORK AND MODERN DEVELOPMENTS 43
It is known that the function ω(u) is oscillatory and satisﬁes
lim
u→∞
ω(u) = e−γ.
The convergence to e−γ is extremely rapid, and satisﬁes the estimate
ω(u) = e−γ +O(u−u/2) for u ∈ [2, ∞). (3.6.2)
Proofs of these results can be found in Montgomery and Vaugha n [223, Sec. 7.2] and in
Tenenbaum [293, Chap. III.6].
The convergence behavior of the Buchstab function to eγ as x → ∞ played a crucial
role in the groundbreaking 1985 work of Helmut Maier [210] sh owing the existence of
large ﬂuctuations in the density of primes in short interval s; this work was mentioned at
the end of Section 3.3. Maier [210, Lemma 4] showed that ω(u)−e−γ changes sign at least
once on each interval [ a − 1,a ] for any a ≥ 2. In 1990 Cheer and Goldston [57] showed
there are at most two sign changes and at most two critical poi nts on an interval [a−1,a ],
and Hildebrand [164] showed that the spacing between such si gn changes approaches 1
as u → ∞,
A consequence of the analysis of de Bruijn [49] is that the con stante−γ appears as a
universal limiting constant for sieve methods, for a wide ra nge of sieve cutoﬀ functions
y =y(x) growing neither too slow nor too fast compared to x.
Theorem 3.6.1. (de Bruijn 1950) Suppose that y = y(x) depends on x in such a way
that both y → ∞ and logy
logx → 0 hold as x → ∞. Under these conditions we have
Φ(x,y ) ∼e−γ x
logy. (3.6.3)
Proof. This result can be deduced from de Bruijn [49, (1.7)]. This as ymptotic formula
also follows as a corollary of very general estimate ([293, I II.6.2, Theorem 3]) valid
uniformly on the region x ≥y ≥ 2, which states
Φ(x,y ) = ω( logx
logy ) x
logy − y
logy +O
( x
(logy)2
)
.
The formula (3.6.3) follows using the estimate (3.6.2) for ω(u), which applies since the
hypotheses x/y → ∞ when x → ∞ imply logx
logy → ∞. □
The one-sided Laplace transform of the Buchstab function is given as
ˆω(s) :=
∫ ∞
0
e−suω(u)du, (3.6.4)
where we make the convention that ω(u) = 0, for 0 ≤ u < 1. Under this convention,
this Laplace transform has a simple relation with the Laplac e transform of the Dickman
function.
Theorem 3.6.2. (Tenenbaum 1995) The one-sided Laplace transform ˆω(s) deﬁned for
Re(s) > 0 by (3.6.4), extends to a meromorphic function on C, given explicitly by the
form
1 + ˆω(s) = 1
sˆρ(s), (s ⁄= 0). (3.6.5)
When s is not real and negative,
1 + ˆω(s) = eJ(s), (3.6.6)
with J(s) =
∫ ∞
0
e−s−t
s+t dt =E1(s).
44 JEFFREY C. LAGARIAS
Proof. The Laplace transforms individually have been evaluated ma ny times in the sieve
method literature, see Wheeler [316, Theorem 2, ﬀ], who also gives references back to
the 1960’s. One has explicitly that
ˆω(s) = 1
s exp(−Ein(s)), (3.6.7)
in terms of the complementary exponential integral. The ide ntity (3.6.5) connecting
them seems to be ﬁrst explicitly stated in Tenenbaum [293, II I.6, Theorem 5]. □
Combining this result with Theorem 3.5.1 gives
ˆω(s) ∼ e−γ
s , as s → 0.
We also obtain using (3.6.6), (3.6.7) along with (2.5.16) th at
ˆω(1) :=
∫ ∞
0
ω(u)e−udu =e−γ exp(−E1(1)) = e−γe−δ/e, (3.6.8)
where δ is the Euler-Gompertz constant.
Wheeler [316, Theorem 2] also observes that the solutions to the diﬀerential-diﬀerence
equations for the Dickman function and the Buchstab functio n are distinguished from
those for general initial conditions by the special propert y that their Laplace transforms
analytically continue to entire (resp. meromorphic) funct ions of s ∈ C.
For a retrospective look at the work of N. G. de Bruijn on ρ(x) and Ψ( x,y ) in Section
3.6, and of ω(x) and Φ( x,y ) in this section, see Moree [225].
