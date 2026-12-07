**Proof.** The point is a mismatch of sizes. On one side are the irreducible
summands of $V^{\otimes n}$, a finite list fixed by $n$; on the other are the
link types of $n$-strand closures, an infinite set. A finite set cannot map onto
an infinite one, so no labelling of link types by summands exists.

*Counting the summands.* By $q$-Schur--Weyl duality for
$\mathcal{U}_q(\mathfrak{su}(2))$ at generic $q$,
$V^{\otimes n} \cong \bigoplus_\lambda V_\lambda \otimes S^\lambda$ over
partitions $\lambda \vdash n$ with at most $\dim V = 2$ rows. Such a partition
is $(n - j, j)$ with $0 \le j \le \lfloor n/2 \rfloor$, so there are
$\lfloor n/2 \rfloor + 1$ summands. In Lean these partitions are the type
`TwoRowPartition n`; `card_twoRowPartition` counts them and
`TwoRowPartition.rows_valid` checks that each is a two-row partition of $n$.

*Infinitely many link types.* The torus link $T(2,k)$ is the closure of
$\sigma_1^k \in B_2$, and adding $n - 2$ unbraided strands gives an $n$-strand
braid whose closure is $T(2,k)$ together with $n - 2$ split unknots; for $n = 2$
nothing is added. The links $T(2,k)$, $k \ge 1$, are pairwise distinct, since
their determinants are $k$, so the $n$-strand closures realise infinitely many
link types. The Lean statement takes this infinitude as its hypothesis
`[Infinite K]` on the type $K$ of link types (Lean statement of the
determinant computation pending).

*No surjection.* If a map $f$ from the $\lfloor n/2 \rfloor + 1$ summands onto
$K$ were surjective, $K$ would be finite, contradicting the previous step. This
is `QOU.Braiding.no_surjection_onto_infinite`.

The weighting of every summand in every invariant, recorded after the
statement, is the cited Markov-trace decomposition and is not used in this
argument. $\square$
