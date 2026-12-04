**Lemma 3.6.** *Letting $(M,\xi)$ be as above, the rank of $\xi$ at any $x\in M$ is divisible by $4$.*

*Proof.* This is an easy exercise in multi-linear algebra for the reader. $\square$

> **Erratum E3.1 (settled by the author, 2026-12-04).** The lemma is false. On $M=\mathbb{R}^8$ ($8 = 4\cdot 2$), the constant 4-vector field $\xi = e_0\wedge e_1\wedge e_2\wedge e_3 + e_2\wedge e_3\wedge e_4\wedge e_5$ has vanishing Schouten bracket, since its coefficients are constant, so $(M,\xi)$ is quatrisson. Its contractions by $e^1\wedge e^2\wedge e^3$, $e^0\wedge e^2\wedge e^3$, $e^0\wedge e^1\wedge e^3$, $e^0\wedge e^1\wedge e^2$, $e^2\wedge e^3\wedge e^5$, $e^2\wedge e^3\wedge e^4$ are $\mp e_0,\dots,\mp e_5$, and every contraction lies in $\langle e_0,\dots,e_5\rangle$, so the rank is $6$ at every point. The proof offered is pointwise multilinear algebra, so no reading of "as above" that keeps it repairs the statement. (Lean: `FothLeitner2003.RankErratum.rank_xi`, `rank_xi_not_dvd_four`.)

**Corrected statement (this edition, erratum E3.1).** Lemma 3.6 is withdrawn. Where the rank of a quatrisson structure appears later (for instance, that the Bruhat quatrisson structure on $\mathbb{HP}^1$ has rank four away from the North pole), it is computed directly and does not rely on the lemma.
