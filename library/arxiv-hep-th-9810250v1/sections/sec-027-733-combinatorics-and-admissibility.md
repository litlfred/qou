---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-027-733-combinatorics-and-admissibility
section_title: "Combinatorics and Admissibility"
section_number: 7.3.3
pages: 39-41
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
In general Theorem 7.2.3 is not yet an existence theorem, since Ak,n+1(Z) could be
empty. Indeed, for many pairs (k, n) this is the case and we shall demonstrate this next.
Let Ω∈Ak,n+1(Z). Since Ωis reduced there is a k by k minor determinant that
is odd.
By permuting columns if necessary this minor can be taken to be the ﬁrst k
columns.
Now consider the mod 2 reduction Mk,n+1(Z)−−→Mk,n+1(Z2). We have the
39
following commutative diagram
7.3.1
GL(k, Z) × Mk,n+1(Z)
−−→
Mk,n+1(Z)
y
y
GL(k, Z2) × Mk,n+1(Z2)
−−→
Mk,n+1(Z2).
Let ˜Ω∈Ak,n+1(Z2) denote the mod 2 reduction of Ω∈Ak,n+1(Z). Since the ﬁrst k by k
minor determinant of Ωis odd, the mod 2 reduction of this minor in ˜Ωis invertible. Thus,
we can use the GL(k, Z2) action to put ˜Ωin the form
7.3.2
˜Ω=





1
0
. . .
0
a1
k+1
. . .
a1
n+1
0
1
. . .
0
a2
k+1
. . .
a2
n+1
...
...
...
...
...
· · ·
...
0
0
· · ·
1
ak
k+1
. . .
ak
n+1





with ai
j ∈Z2.
Lemma 7.3.3: The set Ak,n+1(Z) is empty for n > k + 1 and k > 4.
Proof: The second admissibility condition is equivalent to the condition that every k by
k + 1 submatrix of ˜Ωhas rank k. By considering k −1 of the ﬁrst k columns and 2 of
last n + 1 −k columns, this condition implies (aj
l , aj
m)̸ = (0, 0) for all j = 1, · · ·, k, and
k + 1 ≤l < m ≤n + 1. Similarly, by considering k −2 of the ﬁrst k columns and 3 of last
n + 1 −k columns 7.3.2 implies
7.3.4
 ai
l
ai
m
ai
r
aj
l
aj
m
aj
r
̸
=

1
1
1
1
1
1

,
 ai
l
ai
m
ai
r
aj
l
aj
m
aj
r
̸
=

0
1
1
0
1
1

,
where the last inequality is understood to be up to column permutation. Hence, it follows
that, up to column and row permutations, that any four triples of the last n −k columns
of an admissible ˜Ωmust have the form
7.3.5



1
1
1
0
1
1
1
0
1
1
1
0


.
So we see that we cannot add another row without violating the above conditions. It
follows that k ≤4.
Similar analysis shows that
Lemma 7.3.6: The set Ak,n+1(Z) is empty if k > 1 and n −k ≥4.
Remark 7.3.7: In view of the above lemmas and the fact that in the remainder of this
section we will be interested only in the smooth and compact quotients we are left with
the following possibilities:
(i) Trivial case of n = k. Then there are many admissible matrices Ωbut dim(S(Ω)) = 3
and it follows that S(Ω) = S3/Zp, where p = p(Ω) depends on Ω. This case is of little
interest.
40
(ii) Bi-quotient geometry with k = 1 and n > 1 arbitrary. Here Ωis just a row vector p.
The admissibility condition means that the entries are non-zero and pairwise relatively
prime. The quotient S(p) turns out to be a bi-quotient of the unitary group U(n+1)
and we shall discuss its geometry and topology in the next subsection.
(iii) The most interesting, 7-dimensional case of k = n −1. Here one easily sees that
there are many admissible matrices and we analyze the geometry and topology of the
quotients in a separate subsection.
(iv) “Special” quotients: (k, n) = {(2, 4), (2, 5), (3, 5), (3, 6), (4, 6), (4, 7)}. These quotients
are 11- or 15-dimensional and we give examples of admissible weight matrices in each
case. We shall show also that they provide counterexamples to certain Betti number
relations that are satisﬁed in the regular case [G-Sal].
