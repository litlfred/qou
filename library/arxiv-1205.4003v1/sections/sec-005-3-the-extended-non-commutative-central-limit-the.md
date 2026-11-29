---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-005-3-the-extended-non-commutative-central-limit-the
section_title: "The Extended Non-commutative Central Limit Theorem"
section_number: 3
pages: 7-12
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
The goal of this section is to extend the “deterministic formulation” of the non-commutative
Central Limit Theorem of Speicher [9]. The deterministic result diﬀers from the previously stated
Theorem 1 in that the sequence of commutation signs (s(i, j))i,j, taking values in {−1, 1} and
associated with the commutation relations bϵ
ibϵ′
j = s(j, i)bϵ′
j bϵ
i, is now ﬁxed. In [9], an analogous
Wick-type formula is nevertheless shown to exist, provided the existence of the following limit:
lim
N→∞
1
N2n
X
i(1),...,i(2n)∈[N] s.t.
(i(1),...,i(2n))∼V
Y
(wj,wk,zj,zk)∈Cross(V )
s(i(wj), i(wk))
:= λV
for each pair partition V ∈P(2n).
At present, the focus is on a sequence (bi)i∈N of non-commutative random variables satisfying a
more general type of commutation relations, where for all i̸ = j and ϵ, ϵ′ ∈{1, ∗},
bϵ
ibϵ′
j
= µϵ′,ϵ(j, i) bϵ′
j bϵ
i
for some µϵ′,ϵ(i, j) ∈R.
(27)
At the outset, the sequence of commutation coeﬃcients {µϵ,ϵ′(i, j)}i̸=j,ϵ,ϵ′∈{1,∗} must satisfy certain
properties. In particular, interchanging the roles of i and j in the commutation relation implies
that
µϵ,ϵ′(i, j) =
1
µϵ′,ϵ(j, i).
(A)
Similarly, conjugating (via the ∗operator) both sides of the commutation relation yields
µ∗,∗(i, j) = µ1,1(j, i),
µ1,∗(i, j) = µ1,∗(j, i),
µ∗,1(i, j) = µ∗,1(j, i).
(For example, bibj = µ1,1(j, i)bjbi and therefore b∗
jb∗
i = (bibj)∗= µ1,1(j, i)b∗
i b∗
j, but also b∗
jb∗
i =
µ∗,∗(i, j)b∗
i b∗
j.) Therefore, by (A),
µ∗,∗(i, j) =
1
µ1,1(i, j),
µ∗,1(i, j) =
1
µ1,∗(i, j).
(B)
The second key ingredient in a non-commutative CLT is a moment-factoring assumption. As in
[9], the factoring is assumed to follow the underlying partition structure. Drawing on the notation
of Section 2, viz. the equivalence relation “∼” on the set [N]r of r-tuples in [N] := {1, . . . , N}, the
two relevant ways in which the moments may be assumed to factor are deﬁned as follows.
Deﬁnition 2. Consider a sequence {bi}i∈N of random variables, elements of some non-commutative
probability space (A, ϕ). The element bϵ(1)
i(1) . . . bϵ(n)
i(n), for ϵ(1), . . . , ϵ(n) ∈{1, ∗} and i(1), . . . , i(n) ∈N,
is said to be an interval-ordered product if (i(1), . . . , i(n)) ∼V where V = {{1, . . . , k1}, {k1 +
7
1, . . . , k2}, . . . , {k|V |−1 + 1 . . . , k|V |}} is an interval partition of [n]. The same element is said to be
a naturally ordered product if, in addition, i(1) < i(k1 + 1) . . . < i(k|V |−1 + 1).
The state ϕ is said to factor over naturally (resp. interval) ordered products in {bi}i∈N if
ϕ(bϵ(1)
i(1) . . . bϵ(n)
i(n)) = ϕ(bϵ(1)
i(1) . . . bϵ(ki)
i(k1)) . . . ϕ(b
ϵ(k|V |−1+1)
i(k|V |−1+1) . . . b
ϵ(k|V |)
i(k|V |))
whenever bϵ(1)
i(1) . . . bϵ(n)
i(n) is a naturally (resp. interval) ordered product.
The following remark ensures that the commutation relations (27) are consistent with the moment
factoring assumptions.
Remark 1. In assuming ϕ factors over naturally ordered products, one must be able to bring a
moment ϕ(bϵi
i bϵ′
i
i bϵj
j b
ϵ′
j
j ) for i > j into naturally-ordered form. Alternatively, should it be further
assumed that ϕ factors over interval-ordered products of the sequence {bi}i∈N, one must allow that
ϕ(bϵi
i bϵ′
i
i bϵj
j b
ϵ′
j
j ) = ϕ(bϵj
j b
ϵ′
j
j bϵi
i bϵ′
i
i ) for all i, j and ϵ, ϵ′ ∈{1, ∗}. When commutation coeﬃcients are
constrained to take values in {−1, 1}, it is in fact the case that bϵi
i bϵ′
i
i commutes with bϵj
j b
ϵ′
j
j , and the
moment-factoring assumptions are consistent with the commutativity structure. However, this need
not be the case for the general setting. In particular,
ϕ(bϵi
i bϵ′
i
i bϵj
j b
ϵ′
j
j ) = µϵi,ϵ′
j(j, i)µϵi,ϵj(j, i)µϵ′
i,ϵ′
j(j, i)µϵ′
i,ϵj(j, i) ϕ(bϵj
j b
ϵ′
j
j bϵi
i bϵ′
i
i ).
The reader may verify that any sequence of real-valued commutation coeﬃcients for which the above
product evaluates to unity regardless of the choice of ϵ, ϵ′ must in fact take values in {−1, 1}.
Instead, rather than imposing additional restrictions on the sign sequence, the alternative ap-
proach is that of restricting the range of ϕ when applied to the sequence {bi}. In particular, by
(A)–(B),
µϵi,ϵ′
j(j, i)µϵi,ϵj(j, i)µϵ′
i,ϵ′
j(j, i)µϵ′
i,ϵj(j, i) = 1
whenever ϵ̸ = ϵ′. Thus, by imposing that ϕ(b∗
i b∗
i ) = ϕ(bibi) = 0 for all i ∈N, the assumption
on the factoring of naturally-ordered second moments conveniently becomes equivalent to factoring
of interval-ordered second moments.
Note that factoring an interval-ordered product containing
higher moments generally still incurs a product of commutation coeﬃcients.
However, as will
become apparent shortly, the contribution of such expressions vanishes in the limits of interest.
The stage is now set for the main result of this section.
Theorem 3 (Extended Non-commutative CLT). Consider a non-commutative probability space
(A, ϕ) and a sequence {bi}i∈N of elements of A satisfying Condition 2, with the real-valued com-
mutation coeﬃcients {µϵ′,ϵ(i, j)} satisfying the consistency conditions (A)–(B). For n ∈N, ﬁx
ϵ(1), . . . , ϵ(2n) ∈{1, ∗} and, letting P2(2n) denote the collection of pair partitions of [2n], assume
that for all V = {(w1, z1), . . . , (wn, zn)} ∈P2(2n) the following limit exists:
λV ,ϵ(1),...,ϵ(2n)
:=
lim
N→∞N−n
X
i(1),...,i(2n)∈[N] s.t.
(i(1),...,i(2n))∼V





Y
(wj,wk,zj,zk)
∈Cross(V )
µϵ(zj),ϵ(wk)(i(zj), i(wk))
Y
(wj,wm,zm,zj)
∈Nest(V )
µϵ(zj),ϵ(zm)(i(zj), i(zm))µϵ(zj),ϵ(wm)(i(zj), i(wm))




,
(28)
where Cross(V ) and Nest(V ) denote, respectively, the sets of crossings and nestings in V (cf.
Deﬁnition 1) and where the equivalence relation ∼is given by (19).
8
Then, for every n ∈N and all ϵ(1), . . . , ϵ(2n) ∈{1, ∗},
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n−1)
N
) = 0,
(29)
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n)
N
) =
X
V ∈P2(2n)
λV ,ϵ(1),...,ϵ(2n)
n
Y
i=1
ϕ(bϵ(wi)bϵ(zi)),
(30)
for SN ∈A as given in (1) and with each V ∈P2(2n) written as V = {(w1, z1), . . . , (wn, zn)} for
w1 < . . . < wn and wi < zi (i = 1, . . . , n).
Proof of Theorem 3. The notation and the development follow closely those of [9].
Fix r ∈N and ϵ(1), . . . , ϵ(r) ∈{1, ∗} and recall that the focus is the N →∞limit of the
corresponding mixed moment of SN. Namely, let
MN := ϕ(Sϵ(1)
N
. . . Sϵ(r)
N ) =
1
Nr/2
X
i(1),...,i(r)∈[N]
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

.
Making use of the previously-deﬁned equivalence relation, MN can be rewritten as
MN =
X
V ∈P(r)
1
Nr/2
X
i(1),...,i(r)∈[N] s.t.
(i(1),...,i(r))∼V
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

=
X
V ∈P(r)
1
Nr/2 MV
N ,
where
MV
N :=
X
i(1),...,i(r)∈[N] s.t.
(i(1),...,i(r))∼V
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

.
Focusing on MV
N , suppose ﬁrst that V contains a singleton, i.e. a single-element part {k} ∈V
for some k ∈[r]. Via the commutation relation (10), bϵ(1)
i(1) . . . bϵ(r)
i(r) can be brought into a naturally
ordered form (incurring, in the process, a multiplying factor given by the corresponding product
of the commutation coeﬃcients). In turn, by the assumption on the factoring of the naturally
ordered products (cf. Deﬁnition 2), ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

factors according to the blocks in V . Since
ϕ(bk) = ϕ(b∗
k) = 0, it follows that for all N ∈N, MV
N = 0 for all partitions V containing a singleton
block.
Focus next on partitions of [r] containing blocks with two or more elements or, equivalently,
partitions V ∈P(r) with |V | ≤⌊r/2⌋, where |V | denotes the number of blocks in V . Recalling
that, by the assumption on the existence of uniform bounds on the moments, we have that for all
V ∈P(r),

ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)


 ≤αV
for some αV ∈R. Thus, for a partition V with ℓblocks, summing over all i(1), . . . , i(r) ∈[N] with
(i(1), . . . , i(r)) ∼V yields
|MV
N | ≤
N
ℓ

ℓ! αV ,
and therefore
|MN| ≤
X
V ∈P(r)
 N
ℓ

ℓ!
Nr/2 αV .
Noting that (1) the above sum is taken over a ﬁxed (ﬁnite) index r, (2) that the only N-dependent
term in the above expression is the ratio
 N
ℓ

/Nr/2 and (3) that
 N
ℓ

/Nr/2 →0 as N →∞for
ℓ< ⌈r/2⌉, it follows that only those partitions V with |V | ≥⌈r/2⌉contribute to the N →∞limit
of MN. But, since |V | ≤⌊r/2⌋, it follows that the only non-vanishing contributions are obtained
9
for r even and partitions with exactly r/2 blocks — i.e. pair-partitions, V ∈P2(r). Therefore, for
r odd,
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(r)
N ) = 0
and, otherwise,
lim
N→∞|MN| =
X
V ∈P2(r)
lim
N→∞N−r
2
X
i(1),...,i(r)∈[N] s.t.
(i(1),...,i(r))∼V
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

.
Next, ﬁxing i(1), . . . , i(r) ∈[N] and recalling that V is a pair-partition of [r], consider the following
algorithm for transforming bϵ(1)
i(1) . . . bϵ(r)
i(r), via the commutation relation (10), into an interval-ordered
product. Starting with i(1) and recalling that V is a pair-partition of [r], let 1 < k1 ≤r denote the
unique index for which i(k1) = i(1). Consider element bi(1) to be already in place and commute
bi(k1) with the elements to its left until bi(k1) is immediately to the right of bi(1), recording all the
while the commutation coeﬃcients incurred in each transposition. The next iteration, proceeding
in the analogous manner, is carried out on the string of length r−2 given by i(2), . . . , i( ˘k1), . . . , i(r),
where i( ˘k1) indicates that i(k1) has been suppressed from the string. Continuing in this manner,
the algorithm terminates when the remaining string is the empty string. The resulting moment is
of the form
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

= βϵ(1),...,ϵ(r)
i(1),...,i(r) ϕ

bϵ(w1)
i(w1)bϵ(z1)
i(z1) . . . b
ϵ(wr/2)
i(wr/2)b
ϵ(zr/2)
i(zr/2)

,
where V = {(w1, z1), . . . , (wr/2, zr/2)} with w1 < . . . < wr/2 is the underlying pair-partition and
βϵ(1),...,ϵ(r)
i(1),...,i(r) denotes the product of the commutation coeﬃcients incurred in this transformation.
Note that though i(wj) = i(zj) for all j = 1, . . . , r/2, in general ϵ(wj)̸ = ϵ(zj) and the above
expression therefore also (artiﬁcially) distinguishes between i(wj) and i(zj).
While it need not be the case that i(w1) < . . . < i(wr/2), and the moment
ϕ

bϵ(w1)
i(w1)bϵ(z1)
i(z1) . . . b
ϵ(wr/2)
i(wr/2)b
ϵ(zr/2)
i(zr/2)

therefore need not be naturally ordered, ϕ nevertheless factors over the pairs.
Speciﬁcally, as
ϕ(bjbj) = ϕ(b∗
jb∗
j) = 0, it can be assumed that ϵ(wj)̸ = ϵ(zj) for j = 1, . . . , r/2. By Remark 1, it
then follows that
ϕ

bϵ(1)
i(1) . . . bϵ(r)
i(r)

= βϵ(1),...,ϵ(r)
i(1),...,i(r) ϕ

bϵ(w1)
i(w1)bϵ(z1)
i(z1)

. . . ϕ

b
ϵ(wr/2)
i(wr/2)b
ϵ(wr/2)
i(zr/2)

.
Next, βϵ(1),...,ϵ(r)
i(1),...,i(r) can be expressed combinatorially as follows. Fixing some j ∈[r/2] and con-
sidering the corresponding pair (wj, zj) ∈V (where wj < zj), note that for every k ∈[r/2] for
which wj < wk < zj < zk, the above algorithm commutes zj and wk. Additionally note that this
commutation is performed exactly once, on the jth iteration, as the process does not revisit pairs
that were brought into the desired form in one of the previous steps. The corresponding contribu-
tion to βϵ(1),...,ϵ(r)
i(1),...,i(r) is therefore given by µϵ(zj),ϵ(wk)(i(zj), i(wk)). Similarly, for every m ∈[r/2] for
which wj < wm < zm < zj, the above algorithm commutes zj and zm as well as zj and wm, and
both commutations occur exactly once. The corresponding contribution to βϵ(1),...,ϵ(r)
i(1),...,i(r) is therefore
given by µϵ(zj),ϵ(zm)(i(zj), i(zm))µϵ(zj),ϵ(wm)(i(zj), i(wm)). Recall now (cf. Deﬁnition 1) that the
4-tuple given by wj < wk < zj < zk is what is referred to as a crossing in V and encoded by
(wj, wk, zj, zk) ∈Cross(V ), whereas the 4-tuple wj < wm < zm < zj is referred to as a nesting in
V and is encoded as (wj, wm, zm, zj) ∈Nest(V ). Finally, realizing that the algorithm performs no
10
wj
Naturally ordered on 
previous iterations
...
wk
zj
zk
wj
Unaffected
...
wk
zj
zk
commute
Figure 4. The process of bringing a mixed moment into a naturally-ordered form
involves commuting all the inversions and all the nestings in each of the underlying
pair partitions.
In commuting a crossing (wj, wk, zj, zk), as depicted, the corre-
sponding moment incurs a factor µϵ(zj),ϵ(wk)(i(zj), i(wk)).
 
 
wj
...
wm
zj
zm
wj
Unaffected
...
wm
zj
zm
Naturally ordered on 
previous iterations
commute
wj
Unaffected
...
wm
zj
zm
commute
Figure 5. The process of bringing a mixed moment into a naturally-ordered form
involves commuting all the inversions and all the nestings in each of the underlying
pair partitions.
In commuting a nesting (wj, wm, zm, zj), as depicted, the corre-
sponding moment incurs a factor µϵ(zj),ϵ(zm)(i(zj), i(zm))µϵ(zj),ϵ(wm)(i(zj), i(wm)).
other commutations than the two types described, it follows that
βϵ(1),...,ϵ(r)
i(1),...,i(r)
=
Y
(wj,wk,zj,zk)∈Cross(V )
µϵ(zj),ϵ(wk)(i(zj), i(wk)) ×
Y
(wj,wm,zm,zj)∈Nest(V )
µϵ(zj),ϵ(zm)(i(zj), i(zm))µϵ(zj),ϵ(wm)(i(zj), i(wm)).
The encoding of βϵ(1),...,ϵ(r)
i(1),...,i(r) through nestings and crossings of V is illustrated in Figures 4 and 5.
Putting it all together,
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n)
N
) =
X
V ∈P2(2n)
lim
N→∞N−r
2
X
i(1),...,i(r)∈[N] s.t.
(i(1),...,i(r))∼V
ϕ

bϵ(w1)
i(w1)bϵ(z1)
i(z1)

. . . ϕ

bϵ(wn)
i(wn)bϵ(zn)
i(zn)

βϵ(1),...,ϵ(r)
i(1),...,i(r)
(31)
By the assumption on the covariances of the bi’s and the existence of the limit in (28),
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n)
N
) =
X
V ∈P2(2n)
ϕ

bϵ(w1)bϵ(z1)
. . . ϕ

bϵ(wn)bϵ(zn)
lim
N→∞N−r
2
X
i(1),...,i(r)∈[N] s.t.
(i(1),...,i(r))∼V
βϵ(1),...,ϵ(r)
i(1),...,i(r) ,
which yields (30) and completes the proof.
□
Remark 2. The assumption of Theorem 3 that the covariances of the bi’s are independent of i,
namely, that ϕ(bϵ1
i bϵ2
i ) = ϕ(bϵ1
j bϵ2
j ) for all i, j ∈N and ϵ1, ϵ2 ∈{1, ∗}, was not used in obtaining (29)
and (31). Provided the existence of the limit in (31), the additional assumption is solely used for
the purpose of simplifying (31) as (30).
The above Theorem 3 diﬀers from Theorem 1 of [9] in the following ways:
11
(1) The more general commutation relation bϵ
ibϵ′
j = µϵ′,ϵ(j, i) bϵ′
j bϵ
i with µϵ,ϵ′(i, j) ∈R now re-
places the commutation relation bϵ
ibϵ′
j = s(i, j)bϵ′
j bϵ
i with spins s(i, j) ∈{−1, 1}.
(2) For the purpose of factoring naturally ordered second moments as interval-ordered second
moments, it is presently additionally assumed that ϕ(b∗
i b∗
i ) = ϕ(bibi) = 0. (cf. Remark 1.)
(3) The convergence of the moments now hinges on the existence of a more complicated limit,
which is not only a function of the commutation coeﬃcients and of the underlying partition,
as was the case in [9], but also on the pattern of adjoints in the mixed moment of interest
(i.e. on the string ϵ(1), . . . , ϵ(n)).
Note that the assumption on the uniform bounds on the moments is not new, but is instead implicit
in [9].
