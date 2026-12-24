---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-002-12-relation-to-clifford-algebras-classification
section_title: "Relation to Clifford algebras. Classification."
section_number: 1.2
pages: 7-9
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
Relation to Cliﬀord algebras. Classiﬁcation.
Given a composition algebra A we deﬁne subspace A0 ⊂A of pure imaginary
elements with respect to the Cayley conjugation (1.6):
A0 = {y ∈A; y∗= −y}.
(1.21)
It is a subspace of co-dimension one, orthogonal to the unit 1 of A . For any
x ∈A we deﬁne its imaginary part as
x0 = 1
2(x −x∗) = x−< x, 1 >⇛< x0, 1 >= 0.
(1.22)
From the expression N(x) = xx∗(1.8) and from the deﬁning property (1.21)
of imaginary elements it follows that
x0 ∈A0 ⇒x2
0 = −N(x0).
(1.23)
In other words, if the composition algebra A is n-dimensional then its (n−1)-
dimensional subalgebra A0 gives rise to a Cliﬀord algebra. If the norm N
is positive deﬁnite then 3 A0 = Cℓ(0, n −1) = Cℓ(1−n).
In the case of
split complex numbers, quaternions and octonions one encounters instead
the algebras Cℓ1 ≡Cℓ(1, 0), Cℓ(2, 1) and Cℓ(4, 3), respectively.
It turns out that the classiﬁcation of the Cliﬀord algebras Cℓ(1−n) implies
the classiﬁcation of normed division rings of dimension n. So we recall it in
6
n
Cℓ(1−n)
Irreducible spinor
n
Cℓ(1−n)
Irreducible spinor
1
R
S1 = R
5
H[2]
S5 = H2
2
C
S2 = C
6
C[4]
S6 = C4
3
H
S3 = H
7
R[8]
S7 = R8
4
H ⊕H
S+
4 = H, S−
4 = H
8
R[8] ⊕R[8]
S+
8 = R8, S−
8 = R8
Table 1: Irreducible spinors in the Cliﬀord algebras Cℓ(1−n).
Table 1. Here we use the notation A[n] for the algebra of n × n matrices
with entries in the (associative) algebra A. As discovered by ´Elie Cartan in
1908 Cℓ(−ν−8) = Cℓ−ν ⊗R[16] so that the above Table 1 suﬃces to recon-
struct all Cliﬀord algebras of type Cℓ−ν. We see that the (real) dimension
of the irreducible representation of Cℓ(1−n) coincides with n for n = 1, 2, 4, 8
only, thus implying Hurwitz theorem (see [B] Theorem 1 and the subsequent
discussion).
Proceeding to the split alternative composition algebras we note that the
type of Cℓ(p, q) only depends on the signature p −q which is 1 (similar to
−7 modulo 8); we have: Cℓ(1, 0) = R⊕R, Cℓ(2, 1) = R[2]⊕R[2], Cℓ(4, 3) =
R[8] ⊕R[8], for all above cases
Cℓ(p, p −1) ∼= R[2(p−1)] ⊕R[2(p−1)].
(1.24)
We note here the diﬀerence in the treatment of the representations of Cℓ(p, p−
1) in the cases p = 1, 2, in which we are dealing with real associative composi-
tion algebras Cs and Hs, and p = 4 of the split octonions. In the associative
case we deal with the action of Cℓ(p, p −1) on the direct sum Rn ⊕Rn,
n = 2(p−1) (for p = 1, 2) while in the non-associative case it acts on the
irreducible subspace Rn (n = 8), thus again ﬁtting the dimension of the
corresponding alternative algebra.
Remark 1.1. The spinors Sn are here understood as quantities transform-
ing under the lowest order faithful irreducible representation of the (compact)
group Spin(n) which consists of the norm one even elements of Cℓ−n. In fact,
the even part Cℓ0(p, q) of Cℓ(p, q) is isomorphic, for q > 0, to Cℓ(p, q −1).
Spin(n) is the double cover of the rotation group SO(n). The group of all
norm one elements Cℓ(1−n) is the double cover Pin(n −1) of the full orthog-
onal group O(n −1) and its irreducible representations are called "pinors" -
3We adopt the sign convention of [L], [G], [T];
the opposite sign convention, Cℓ(n−1)
for the positive deﬁnite N(x), is used e.g. in [B].
7
see [B], (Sect.2.3).
In summary, the alternative algebras are classiﬁed as follows ([R08] Propo-
sition 1.6):
Theorem 1 Let (A, N) be a composition algebra. For µ = ±1, denote by
A(µ) the algebra A(µ) = A ⊕eA with e2 = −µ and product (1.16). Then
• A(µ) is commutative iﬀA = K;
• A(µ) is associative iﬀA is associative and commutative;
• A(µ) is alternative iﬀA is associative.
Theorem 2 ([R08] Theorems (1.7)-(1.10)). A composition algebra is, as a
vector space, 1, 2, 4 or 8 dimensional. There are four composition algebras Aj
over C of dimension 2j, j = 0, 1, 2, 3. There are seven composition algebras
over R; the division algebras A+
j , (j = 0, 1, 2, 3) with N(x) ≥0 and x−1 =
x∗
N(x) for x̸ = 0, and the split algebras As
j, j = 1, 2, 3 of signature (2j−1, 2j−1).
All above algebras are unique up to isomorphism.
The multiplication
rule (1.16) varies in diﬀerent expositions. Diﬀerent conventions are related
by algebra automorphisms. (Our notation diﬀers from Roos [R08] only by
the sign of µ, as we set e2 = −µ.) The only nontrivial automorphism of the
algebra of complex numbers is the complex conjugation. The automorphism
group of the (real) quaternions is SO(3) realized by
x →uxu∗,
u ∈SU(2) (u∗= u−1).
(1.25)
Similarly, the automorphism group of the split quaternions is SO(2, 1):
H ∋x →gxg−1,
g ∈SL(2, R).
(1.26)
We shall survey the octonions and their automorphisms in the next section.
