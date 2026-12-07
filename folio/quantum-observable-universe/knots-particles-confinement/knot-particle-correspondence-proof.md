**Proof.** The point of the proposition is a mismatch of sizes. On one side are
the irreducible summands of $V^{\otimes n}$, a finite list fixed by $n$; on the
other are the link types of $n$-strand closures, an infinite set. The Markov
trace connects them as a weighted sum over the summands, so every summand is
seen by every closure, but a finite list cannot be put in bijection with an
infinite set.

*Summands.* By $q$-Schur--Weyl duality for $\mathcal{U}_q(\mathfrak{su}(2))$
at generic $q$, $V^{\otimes n} \cong \bigoplus_\lambda V_\lambda \otimes S^\lambda$
over partitions $\lambda \vdash n$ with at most $\dim V = 2$ rows. Such a
partition is $(n - j, j)$ with $0 \le j \le \lfloor n/2 \rfloor$, so there are
$\lfloor n/2 \rfloor + 1$ summands.

*Trace.* Any trace on $H_n(R, q)$ that is semisimple there is a linear
combination of the irreducible characters $\chi_\lambda$, since these span the
space of trace functions on a split semisimple algebra. The Markov trace is
such a trace, with weights $y_\lambda$, and the link invariant of $\hat\beta$
is a normalisation of $\mathrm{tr}_M(\beta)$; this is the content of
[the eigenbasis proposition](#prop:knot-eigenbasis-complete). Hence each
summand enters the invariant of every closure through the term
$y_\lambda\chi_\lambda(\beta)$.

*No bijection.* The torus link $T(2,k)$ is the closure of $\sigma_1^k \in B_2$,
and adding $n - 2$ unbraided strands gives an $n$-strand braid whose closure is
$T(2,k)$ together with $n - 2$ split unknots; for $n = 2$ nothing is added. The
links $T(2,k)$, $k \ge 1$, are pairwise distinct (their determinants are
$\lvert k\rvert$), so the $n$-strand closures realise infinitely many link
types. A map from $\lfloor n/2 \rfloor + 1$ summands onto them cannot exist,
which is the content of the Lean statement `QOU.Braiding.no_surjection_onto_infinite`.
$\square$
