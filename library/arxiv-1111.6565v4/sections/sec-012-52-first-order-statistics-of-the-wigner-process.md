---
doc_id: arxiv-1111.6565v4
doc_title: "THE (q, t)-GAUSSIAN PROCESS"
section_id: sec-012-52-first-order-statistics-of-the-wigner-process
section_title: "First-order statistics of the Wigner process"
section_number: 5.2
pages: 26-27
source_pdf: arxiv-1111.6565v4.pdf
source_sha256: c4292535b5f29889
toc_source: outline
doc_brief: "THE (q, t)-GAUSSIAN PROCESS — The (q, t)-Fock space Fq,t(H ), introduced in this paper, is a deformation of the q-Fock space of Bo˙zejko and Speicher."
---
a Wigner matrix WN = [wi,j] ∈MN(L∞−(R, B, P)) to be a self-adjoint random matrix with
elements {wi,j}1≤i≤j≤N forming a jointly independent collection of centered random variables with
unit variance and uniformly bounded moments, i.e. for all i, j ∈[N], E(wi,j) = 0, E(|wi,j|2) = 1
and E(|wi,j|n) ≤cn ∈R for all n ∈N. The asymptotics of the distribution of WN remain an object
of extensive study, taking root in the work of Wigner [49] and further evolving over the following
decades. In particular, considering an expectation functional ϕN : MN(L∞−(R, B, P)) →R given
by ϕN = 1
N Tr ⊗E, the following result is known as Wigner’s Semicircle Law.
Theorem (e.g. Theorem 2.1.1 and Lemma 2.1.6 in [50]). For WN a Wigner matrix, the empirical
spectral measure of ˜WN := WN/N converges in probability to the semicircle distribution, with
lim
N→∞ϕN( ˜W 2n−1
N
)
=
0
lim
N→∞ϕN( ˜W 2n
N )
=
1
n + 1
2n
n

In particular, WN converges in moments to the familiar semicircular element s0,1. It is natural
to expect that by introducing some correlation into Wigner’s framework, some deformation of the
semicircle law, with an analogous reﬁnement of the Catalan numbers, may be achieved. Indeed,
this was obtained by Khorunzhy [24] and further developed by Mazza and Piau [25] in relation
to the following setup. Let a Wigner process refer to the sequence of {WN,ρ(k)}k∈N of Wigner
matrices satisfying the following conditions:
• The moments of WN,ρ(k) are uniformly bounded in k, i.e. for all n ∈N and all i, j ∈[N],
E(|wi,j(k)|n) ≤cn ∈R, where wi,j(k) corresponds to the (i, j)th entry of the matrix WN,ρ(k)
and cn does not depend on k.
• The processes (wi,j(k))k∈N for i ≤j form a triangular array of independent processes.
• Each process (wi,j(k))k∈N is ρ-correlated, i.e. for some |ρ| ≤1 and any 1 ≤k ≤m,
E(wi,j(k)wi,j(m)) = ρm−k.
(35)
Note that for ρ = 0, {WN,0(ρ)} is a sequence independent, identically distributed Wigner matrices,
whereas for ρ = 1, the situation reduces to having copies of the same matrix with WN,1(1) =
WN,1(k) for all k ∈N. Let
Bn,N := ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(n)
N

.
The convergence in N of the sequence Bn,N was previously established in [24, 25] and the corre-
sponding limits computed explicitly. The surprise is that the limiting moments are, in fact, those
of the t-semicircular element.
Proposition 2. For n ∈N and |ρ| ≤1,
lim
N→∞ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(2n −1)
N

=
0
(36)
lim
N→∞ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(2n)
N

=
ρn
X
V ∈NC2(2n)
ρ2 nest(V ).
(37)
In particular, for ρ ∈(0, 1],
lim
N→∞ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(n)
N

= ϕ0,t(s0,t(h)n),
for t = ρ2 and ∥h∥H = √ρ.
26
Proof. Expressions (36) and (37) can be recovered from [24, 25] (cf. Theorem 1 [25]) via Lemma 13.
The following self-contained sketch is included for completeness. First note that the general form
of both expressions follows analogously to Wigner’s proof of the Semicircle Law. In particular,
unrolling the normalized trace ϕN,
ϕN(WN,ρ(1)WN,ρ(2) . . . WN,ρ(n)) = 1
N
X
i1,...,in∈[N]
E(wi1,i2(1)wi2,i3(2) . . . win,i1(n)).
(38)
For a ﬁxed choice of i1, . . . , in ∈[N], the typical argument then proceeds by considering index
pairs {ij, ij+1} which repeat and viewing the corresponding pattern as a partition of [n]. Since
the individual elements wi,j(k) are centered, any partition containing a singleton, i.e.
a block
formed by a single element, does not contribute to the sum. Next, by counting all the choices of
indices i1, . . . , in ∈[N] corresponding to a given partition and taking into account the normalization
factors, it can be shown that only the non-crossing pair partitions contribute in the limit. (Note
that the counting argument is warranted by the fact that there are uniform bounds, in the time
variable n, on the higher moments.) This yields (36) and the general form of (37).
Considering the left-hand side of (38), note that for any index choice i1, . . . , in ∈[N] such that the
repetitions in {i1, i2}, {i2, i3}, . . . , {in, i1} encode a pair-partition, the expectation E(wi1,i2(1)wi2,i3(2)
. . . win,i1(n)) factors into second moments. Furthermore, recalling that for all i, j, E(wi,j(k)wj,i(m)) =
ρm−k, one obtains that
lim
N→∞ϕN
WN,ρ(1)
N
WN,ρ(2)
N
. . . WN,ρ(2n)
N

=
X
V ∈NC2(2n)
ρb1−a1 . . . ρbn−an,
where V = {(a1, b1), . . . , (an, bn)} with 1 = a1 < . . . < an and ai < bi.
It remains to rewrite the above sum in terms of nestings. But, that V is non-crossing implies
that for any i ∈[n], ρbi−ai = ρ1+2×nest(ai,bi;V ), where nest(ai, bi; V ) denotes the number of nestings
that include the pair (ai, bi), i.e. nest(ai, bi; V ) := |{j ∈[n] | ai < aj < bj < bi}|. Thus, for any
V ∈NC2(2n), it follows that ρb1−a1 . . . ρbn−an = ρn+2 nest(V ). This yields (37) and completes the
sketch.
□
Remark 9. Taking a process formed from a copy of the same matrix, viz. WN,1(n) = WN a.e. for
all n ∈N, yields ρ = 1 = t and recovers the result of Wigner. In particular, denoting ˜WN = WN/N,
the t-Catalan numbers become the (usual) Catalan numbers and
lim
N→∞ϕN
WN,1(1)
N
WN,1(2)
N
. . . WN,1(n)
N

= lim
N→∞ϕN( ˜WN n) = ϕ0,1(s0,1 n),
i.e. {limN→∞ϕN( ˜WN n)}n∈N is the moment sequence of the semicircular element in free probabil-
ity. However, for ρ ∈(0, 1], it is not obvious that {limN→∞ϕN( ˜WN,ρ(1) ˜WN,ρ(2) . . . ˜WN,ρ(n))}n∈N
should still form a moment sequence. Yet, this is indeed the case, and the moments turn out to be
those of a t-semicircular element with t = ρ2. A deeper principle underlying this fact is presently
unclear. Nevertheless, given their ties to an array of fascinating algebraic and combinatorial ob-
jects, their appearance in relation to limits of Wigner processes, and their fundamental role in
the generalized non-commutative Central Limit Theorem [26], the (q, t)-Gaussians may harbor an
additional potential for capturing a broader range of behaviors.
Acknowledgements
The author is grateful for the encouragement and advice received from
Philippe Biane, Todd Kemp, and Roland Speicher. Thanks are also due to Michael Anshelevich,
for pointers towards the physics literature and reference [39] to related work.
