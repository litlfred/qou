---
doc_id: arxiv-1606.00639v2
doc_title: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen †"
section_id: sec-002-3-results
section_title: "Results"
section_number: 3
pages: 5-7
source_pdf: arxiv-1606.00639v2.pdf
source_sha256: 2797fddb31cd1d60
toc_source: outline
doc_brief: "Product blocking measures and a particle system proof of the Jacobi triple product Márton Balázs∗ Ross Bowen † — We review product form blocking measures in the general fram ework of nearest neighbor"
---
Following Cocozza-Thivent [12], T´ oth and Valk´ o [28], andBal´ azs [5], we ﬁx
(3.1)
θmin : =



− ∞, if ωmin > −∞,
lim
z→−∞
ln f (z), if ωmin = −∞,
θmax : =
{ ∞, if ωmax < ∞,
lim
z→∞
ln f (z), if ωmax = ∞.
For z ∈ I we abbreviate
f (z)! =



z∏
y=1
f (z), for z > 0,
1, for z = 0,
1∏ 0
y=z+1 f (z)
, for z < 0,
so that f (z)! = f (z) · f (z − 1)!.
Deﬁne, for θmin < θ < θ max the distribution
(3.2) µθ(z) : = 1
Z(θ) · eθz
f (z)! ,
with normalization
Z(θ) =
∑
y∈ I
eθy
f (y)! < ∞.
Set θmin < c < θ max, recall p > q , and deﬁne
θi = c + i · (ln p − ln q), (i ∈ Z),(3.3)
µi = µθi , if θmin < θ i < θ max.
Theorem 3.1. Suppose Λ is such that θmin < θ i < θ max for all i ∈ Λ . If ℓ > −∞,
suppose pℓ and qℓ satisfy
(3.4) qℓ(z + 1)
pℓ(z) = f (z + 1)
eθℓ
, ω max ⁄= z ∈ I.
If r < ∞, suppose pr and qr satisfy
(3.5) pr(z + 1)
qr(z) = f (z + 1)
eθr
, ω max ⁄= z ∈ I.
Then the product distribution
(3.6) µc : =
⨂
i∈ Λ
µi
is reversible stationary for the process on the countable st ate space Ω .
Remark 3.2. When θmax < ∞, (3.3) forces r < ∞ in order for the process to have
the above product stationary distribution. Similarly, θmin > −∞ requires ℓ > −∞.
In these cases a natural choice would be pr(y) = lim z→∞ p(y, z ) and qr(y) =
limz→∞ q(y, z ), and similarly pℓ(z) = lim y→−∞ p(y, z ) and qℓ(z) = lim y→−∞ q(y, z ).
In the respective cases these limits always exist and are ﬁni te due to monotonicity
of s and the respective limit conditions (3.1). However, they co uld be zero which
5
we excluded for the boundary rates for irreducibility consi derations. In this case this
natural choice will not work. If the limits are non-zero, the assumptions (3.4) and
(3.5) for these choices to work simply become that θmax or θmin, respectively, become
part of the arithmetic sequence (3.3). When both ℓ and r are ﬁnite, an arithmetic
condition with increment ln p − ln q will decide whether this is simultaneously possible
on both boundaries. If it all works out, then formally the bou ndaries can be thought
of as inﬁnitely many particles at site r + 1 and negative inﬁnitely many particles at
site ℓ − 1.
If either ℓ or r is ﬁnite, then the process is irreducible, and it follows fro m general
Markov chain theory that the above distribution is the uniqu e stationary distribution
of the process (see e.g., Liggett [22, Chapter 2.6]). When bo th ℓ and r are inﬁnite, the
state space separates into the disjoint union of its irreduc ible components Ω n (2.6).
In this case, deﬁne the conditional distribution
ν n : = µc(· | N (·) = n).
Lemma 3.3. When both ℓ and r are inﬁnite, the distributions νn are well deﬁned for
every n ∈ Z and θmin < c < θ max, and do not depend on the value of c.
This is not very surprising as both c and n are directly related to shifts of conﬁg-
urations. To see this, change c by integer amounts of ln p − ln q in (3.3), and see (6.4)
later on for νn.
Notice that ν n arises by conditioning a reversible stationary distributi on of a count-
able Markov chain on one of its irreducible components Ω n. The next statement
therefore follows.
Corollary 3.4. When both ℓ and r are inﬁnite, the distribution ν n is the unique
stationary distribution for the process on Ω n, and it is reversible.
The proof of the above theorem will consist of a simple calcul ation. Formally, that
calculation works out in cases not covered by this work. Name ly, there are models
with θmin = −∞ (or θmax = ∞) and ωmin = −∞ (or ωmax = ∞, respectively). In
these models, we could let ℓ = −∞ (or r = ∞, respectively), and the formal proof
will still work out. However, this would lead to an uncountab le state space with
unbounded densities (i.e., expected particle numbers per s ite). We conjecture that
under suitable assumptions the construction of the dynamic s can be established to
validate the existence of the product stationary blocking m easures (3.6), but this is
left for future work.
There are several models in the literature, see e.g., q-ASEP and KLS in Section
5 with ωmin = 0 and ωmax = 1. Most of these are not covered directly by the above
assumptions as the jump rates depend on more than the occupat ion of the departure
and arrival sites of the jump. However, we introduce the stand-up transformation in
Section 5, which maps some of these models to one for which all our results apply.
Hence the distributions µc or ν n have direct relevance for such models as well.
One notable exemption is the ASEP. Both ASEP itself, and its s tood-up version,
the zero range process are fully covered by the above. As it tu rns out, comparing the
unique stationary distributions that result gives a new pro of of
Theorem 3.5 (Jacobi triple product (for some reals)) . Let 0 < X < 1 and Y ⁄= 0 be
reals. Then
(3.7)
∞∏
i=1
(
1 − X 2i)(
1 + X 2i− 1Y 2) (
1 + X 2i− 1
Y 2
)
=
∞∑
j=−∞
X j2
Y 2j .
We will prove this statement in Section 7, but note that it hol ds for any complex
numbers X, Y with |X| < 1 and Y ⁄= 0.
6
That Jacobi’s triple product appears very naturally in the c ontext of the two most
classical interacting particle systems is somewhat surpri sing. This identity arises in
various areas of mathematics, and has various proofs mostly using number theoretic
arguments, see e.g., Wilf [29], Gasper and Rahman [16], or An drews [2]. It also appears
in a combinatoric context, we refer to the survey of Pak [24]. Probabilistic arguments
do not seem common in connection with this identity. Kemp [19 ] uses it with some
special statistical distributions, Ostrovsky [23] with Ba rnes distributions, and Ismail
[17] in connection with special queuing systems. Recently s imilar summation formulas
have also appeared in exactly solvable particle systems (Co rwin [13], Borodin, Corwin
and Sasamoto [9]).
The rest of this article introduces several examples in Sect ion 4 on which our
results apply, and a few models in Section 5 which are not dire ctly covered but can be
transformed to nevertheless enjoy the results. We then turn to proving the statements,
ﬁrst in general in Section 6, then concentrating on the ﬁnite N case in Section 7.
