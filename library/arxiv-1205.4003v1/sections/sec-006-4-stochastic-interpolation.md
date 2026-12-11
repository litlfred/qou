---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-006-4-stochastic-interpolation
section_title: "Stochastic Interpolation"
section_number: 4
pages: 12-15
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
Recall that, analogously to Theorem 1 in [9], the “deterministic version” of the non-commutative
CLT hinges on an existence of the limit (28), which is determined by the sequence of commutation
coeﬃcients {µϵ,ϵ′(i, j)}. Rather than providing more explicit conditions for the existence of the
above limit, this section follows the philosophy of [9] and instead considers the scenario where
the coeﬃcients “may have been chosen at random”.
The outcome will be that, starting with
a probability law for a single coeﬃcient and extending it to a product measure on the entire
coeﬃcient sequence, almost any choice of commutation coeﬃcients will yield a ﬁnite and easily
describable limit. For this, it is ﬁrst necessary to deﬁne a suitable product measure on the coeﬃcient
sequence that is consistent with the dependency structure given by (A)–(B), which is accomplished
in Remark 3. In turn, Remark 4 considers the eﬀect on the limit achieved by imposing the vanishing
of certain second moments.
Finally, Lemma 3 is the remaining ingredient in the “almost sure
version” of the non-commutative CLT (viz. the present Theorem 2).
Remark 3. Deﬁning a measure on the sequence of commutation coeﬃcients by focusing on the
triangular sequences {µ∗,∗(i, j)}1≤i<j and attempting to ﬁx the remaining coeﬃcients via (A)–(B)
still leaves one degree of freedom. Namely, µ∗,∗(i, j) was not until now explicitly related to µ∗,1(i, j).
The need for a third relation governing the sign sequence comes into play when considering positivity
requirements. Generally, ϕ is assumed to be positive, that is, if ϕ(aa∗) ≥0 for all a ∈A . Then,
ϕ(bib∗
i ) ≥0 and ϕ(bibjb∗
jb∗
i ) ≥0 for all i, j ∈N. But, by the commutation relations and the factoring
of naturally ordered moments,
ϕ(bibjb∗
jb∗
i ) = µ∗,1(i, j)µ∗,∗(i, j)ϕ(bib∗
i )ϕ(bjb∗
j).
If the sequence b1, b2, . . . is such that ϕ(bib∗
i ) > 0 for all i, the commutation signs must therefore
also satisfy the following, third, requirement:
µ∗,1(i, j)
| µ∗,1(i, j) | =
µ∗,∗(i, j)
| µ∗,∗(i, j) |.
(C)
In the random setting, (C) translates to µ∗,1(i, j) = γ(i, j)µ∗,∗(i, j) for some random sequence
{γ(i, j)} supported on (0, ∞).
In assuming {γ(i, j)} to be independent of µ∗,∗(i, j) in line with the general philosophy of this
section, the reader may soon verify that only the expectation of γ(i, j) will matter from the perspec-
tive of Lemma 3. Furthermore, since the expectations of µ∗,∗(i, j) and µ∗,1(i, j) will be taken to not
depend on the index (i, j), one is free to set t := E(γ(i, j)). Then, for i < j, (C) becomes:
µ∗,1(i, j) = tµ∗,∗(i, j),
t > 0.
(C’)
Remark 4. Beyond the existence of the limit (28), the goal of the present section is to develop a
probabilistic framework in which this limit takes on a particularly natural form. For this purpose,
12
the basic setting of Theorem 3 will need to fulﬁll an additional requirement. Speciﬁcally, by the
assumption of factoring of naturally-ordered moments, ϕ(bibjb∗
i b∗
j) and ϕ(bib∗
jb∗
i bj) for i < j are
both brought into their naturally ordered form by performing a single commutation. In the former
case, the commutation incurs a factor µ∗,1(i, j) and, in the latter, the factor µ∗,∗(i, j). Yet, in the
combinatorial formulation, both products are in the equivalence class (in the sense of “∼”) of the
pair partition π =
and both are brought into their naturally ordered form by commuting the
single crossing in π. Thus, in order for the combinatorial invariant to be preserved, either:
• the expected values of µ∗,1(i, j) and µ∗,∗(i, j) must be the same,
or,
• one of the two mixed moments vanishes, i.e. ϕ(bib∗
i ) = 0 or ϕ(b∗
i bi) = 0 for all i ∈N.
By Remark 3, one may without loss of generality let µ∗,1(i, j) = t µ∗,∗(i, j). Thus, as the reader
may soon be able to verify, opting to make equal the means of µ∗,1(i, j) and µ∗,∗(i, j) by letting
t = 1 reduces the statistics of the desired limit to those of crossings and the outcome is the same
as in the case of randomly chosen commutation signs in [9]. The formulation of Lemma 3 instead
opts for the second alternative, and the introduction of the second parameter t will give rise to the
appearance of a second combinatorial statistic, that of nestings.
Note that while ϕ is assumed to be positive, it is not assumed to be faithful, and there is no
contradiction in assuming that ϕ(b∗
i bi) = 0 while ϕ(bib∗
i )̸ = 0. As further discussed in the following
section, letting ϕ(b∗
i bi) = 0 and ϕ(bib∗
i ) = 1 will provide an asymptotic model for a family of
“twisted” annihilation operators, whereas making the opposite choice would yield the corresponding
analogue for the creation operators.
Lemma 3. Fix 0 ≤|q| < t and let {µ(i, j)}1≤i<j be a collection of independent, identically dis-
tributed non-vanishing random variables, with
E(µ(i, j)) = qt−1 ∈R,
E(µ(i, j)2) = 1.
Letting µ∗,∗(i, j) = µ(i, j) for 1 ≤i < j, populate the remaining µϵ,ϵ′(i, j) for ϵ, ϵ′ ∈{1, ∗} by
µ1,1(i, j) =
1
µ∗,∗(i, j),
µ1,∗(i, j) =
1
µ∗,1(i, j),
µ∗,1(i, j) = t µ∗,∗(i, j),
µϵ′,ϵ(j, i) =
1
µϵ,ϵ′(i, j).
Then, for any V ∈P2(2n) and ϵ(1), . . . , ϵ(2n) ∈{1, ∗}, the limit (28) exists a.s. Moreover, if V
is such as to satisfy (ϵ(w), ϵ(z)) = (1, ∗) for all blocks (w, z) ∈V , the corresponding limit is given
by
λV ,ϵ(1),...,ϵ(2n) = qcross(V ) tnest(V )
a.s.
where cross(V ) = |Cross(V )| and nest(V ) = |Nest(V )| denote, respectively, the numbers of cross-
ings and nestings in V (cf. Deﬁnition 1).
Proof. Fix V = {(w1, z1), . . . , (wn, zn)} and, recalling that i(wm) = i(zm) for all m ∈[n], consider
the (classical) random variable XN given by
XN
:=
N−n
X
i(1),...,i(2n)∈[N] s.t.
(i(1),...,i(2n))∼V


Y
(wj,wk,zj,zk)∈Cross(V )
µϵ(zj),ϵ(wk)(i(zj), i(wk))
×
Y
(wℓ,wm,zm,zℓ)∈Nest(V )
µϵ(zℓ),ϵ(zm)(i(zℓ), i(zm))µϵ(zℓ),ϵ(wm)(i(zℓ), i(wm))

,
(32)
where the sequence of random variables {µϵ,ϵ′(i, j)}ϵ,ϵ′∈{1,∗},i,j∈N,i̸=j is obtained by letting µ∗,∗(i, j) =
µ(i, j) and ﬁxing the remaining coeﬃcients as prescribed by (8)-(9). The ﬁrst goal is to compute
13
E(XN). By the independence assumption, since the overall product includes no repeated terms, the
expectation factors over the products. It therefore suﬃces to evaluate E(µϵ(zj),ϵ(wk)(i(wj), i(wk)))
for each crossing (wj, wk, zj, zk) and E(µϵ(zℓ),ϵ(zm)(i(wℓ), i(wm))µϵ(zℓ),ϵ(wm)(i(wℓ), i(wm)) for each
nesting (wℓ, wm, zm, zℓ) of a given pair-partition. At the outset, recall that every pair-partition
V contributing to XN is such that (ϵ(w), ϵ(z)) = (1, ∗). Then, starting with the crossings and
assuming that i(wj) = i(zj) < i(wk) = i(zk), the corresponding commutation coeﬃcient in (32)
and its expectation are given as
µ∗,1(i(zj), i(wk)) = t µ∗,∗(i(zj), i(wk)) = t µ(i(zj), i(wk))
E
7−→t(q/t) = q.
(33)
whose expectation is t(q/t) = q.
When it is instead the case that i(wj) = i(zj) > i(wk) = i(zk), it suﬃces to notice that by (A)–(B),
µ∗,1(i, j) = µ∗,1(j, i). The same conclusion then holds and each crossing therefore contributes a
factor of q on average. Moving on to nestings, let (wℓ, wm, zm, zℓ) be a nesting. If i(wℓ) = zℓ<
i(wm) = i(zm), the corresponding commutation coeﬃcient in (32) and its expectation are given as
µ∗,∗(i(zℓ), i(zm))µ∗,1(i(zℓ), i(wm)) = µ∗,∗(i(zℓ), i(zm)) t µ∗,∗(i(zℓ), i(wm))
= t(µ(i(wℓ), i(wm)))2
E
7−→t.
(34)
If on the other hand i(wℓ) = zℓ> i(wm) = i(zm), by (A)–(B) the commutation coeﬃcient and its
expectation become
µ∗,∗(i(zℓ), i(zm))µ∗,1(i(zℓ), i(wm)) = (µ∗,∗(i(zm), i(zℓ)))−1µ∗,1(i(zℓ), i(wm))
= (µ(i(zm), i(zℓ)))−1 t µ(i(zm), i(zℓ)) = t
E
7−→t.
(35)
Thus, each nesting also contributes a factor of t. It follows that E(XN) is given by
E(XN) = N−n
X
i(1),...,i(2n)∈[N] s.t.
(i(1),...,i(2n))∼V
qcross(V ) tnest(V ) = qcross(V ) tnest(V )N−n
N
n

n!.
(36)
Thus,
lim
N→∞E(XN) = qcross(V ) tnest(V ).
(37)
It now remains to show that limN→∞XN = limN→∞E(XN) a.s., that is, that for every η > 0,
P
T
N≥1
S
M≥N{|XM −E(XM)| ≥η}

= 0. The calculation is analogous to that in [9]. By the
subadditivity of P and a standard application of Markov inequality,
P

[
M≥N
{|XM −E(XM)| ≥η}

≤
X
M≥N
P (|XM −E(XM)| ≥η) ≤1
η2
X
M≥N
E(|XM −E(XM)|2).
(38)
In turn, E(|XM −E(XM)|2) = E(X2
M) −E(XM)2, with E(XM)2 = q2 cross(V ) t2 nest(V ) and
E(X2
M)
=
M −2n
X
i(1),...,i(2n)∈[N] s.t.
(i(1),...,i(2n))∼V ,
j(1),...,j(2n)∈[N] s.t.
(j(1),...,j(2n))∼V
E


Y
(wk,wℓ)∈Cross(V )

µ∗,1(i(wk), i(wℓ))
 
µ∗,1(j(wk), j(wℓ))

Y
(wm,wm)∈Nest(V )

µ∗,∗(i(wm), i(wn)) µ∗,1(i(wm), i(wn))

µ∗,∗(j(wm), j(wn)) µ∗,1(j(wm), j(wn))


,
(39)
where, for convenience of notation, each crossing (wk, wℓ, zk, zℓ) was abbreviated as (wk, wℓ), and
similarly for the nestings. Now suppose that for two choices of indices and the corresponding sets
(not multisets) {i(1), . . . , i(2n)} and {j(1), . . . , j(2n)}, there is at most one index in common, i.e.
suppose that {i(1), . . . , i(2n)} ∩{j(1), . . . , j(2n)} ≤1. In that case, (i(k), i(k′))̸ = (j(m), j(m′))
14
for all k, k′, m, m′ ∈[2n] with k̸ = k′, m̸ = m′.
By the independence assumption, the above
expectation factors over the product (up to the parenthesized terms) and the contribution of each
such {i(1), . . . , i(2n)}, {j(1), . . . , j(2n)} is simply q2cross(V ) t2nest(V ). Thus, the choices of indices
with {i(1), . . . , i(2n)}∩{j(1), . . . , j(2n)} ≤1 do not contribute to the variance E(|XM −E(XM)|2).
It now remains to consider the Θ(M2n−2) remaining terms of the sum (39).
By the Cauchy-Schwarz inequality, the expectation of the product is bounded, and thus
E(|XM −E(XM)|2) ≤M−2nM2n−2C = C
M2 ,
where C does not depend on M. Since P
M≥0 M−2 converges,
lim
N→∞
X
M≥N
E(|XM −E(XM)|2) →0,
and therefore by (38),
P

\
N≥1
[
M≥N
{|XM −E(XM)| ≥η}

= lim
N→∞P

[
M≥N
{|XM −E(XM)| ≥η}

= 0.
This completes the proof.
□
