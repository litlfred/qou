*Let $K$ be a commutative ring, $q \in K$ a unit, $Q = q^2$, and suppose
$[3]_Q = 1 + Q + Q^2$ is a unit. Put*

$$
z_3 = \frac{q^5}{1 + q^2 + q^4} .
$$

*Let $w_\mu(q,z)$ be the Ocneanu weight of a Young diagram $\mu$,*

$$
w_\mu(q,z) = \prod_{(i,j) \in \mu} \frac{q^{2i}(q^2 - 1 - qz) + q^{2j+1} z}{q^{2h(i,j)} - 1},
$$

*with cells $(i,j)$ indexed by row $i$ and column $j$ from $0$, $h(i,j)$ the hook length, and the
quotient read as multiplication by the inverse when the denominator is a unit and by $0$ otherwise.*

1. *Every $\mu$ with four or more rows has $w_\mu(q, z_3) = 0$.*
2. *If moreover $q^2 - 1$, $q^4 - 1$ and $q^6 - 1$ are units, the singlet $\mu = (1,1,1)$ has
   $w_\mu(q, z_3)$ a unit, hence nonzero when $K \neq 0$.*

The point $z_3$ is the level-$3$ member of the family $z_N = q^{2N-1}/[N]_Q$. At every level $N$,
for $q$ and $[N]_Q$ units, the Ocneanu weight at $z_N$ is Wenzl's normalised level-$N$ weight, in hook-content form
$Q^{n(\mu)} [N]_Q^{-|\mu|} \prod_{x} (1 - Q^{N + c(x)})/(1 - Q^{h(x)})$ with $c(i,j) = j - i$ and
$n(\mu) = \sum i$. At $N = 2$, $z_2 = q^3/(q^2+1)$
is the two-row Markov parameter, which keeps only shapes with at most two rows; the proposition is the same
statement one level up, so the flavour point and the colour point sit on one family of traces.

**Proof.** Everything rests on one identity for a single cell, the one behind the level-$N$ bridge.
Write $S = [N]_Q$ and $u = S^{-1}$. Since $(Q - 1) S = Q^N - 1$ and $z_N = q^{2N-1} u$, the numerator
factor of the cell $(i,j)$ is

$$
Q^i(Q-1) - Q^{i+N} u + Q^{j+N} u
= Q^i(Q-1)(1 - Su) + \bigl(Q^{N+j} - Q^{i}\bigr) u
= \bigl(Q^{N+j} - Q^{i}\bigr) u .
$$

So at $z_N$ each cell contributes the difference of two powers of $Q$, times $u$; in particular the factor
vanishes when $i = N + j$.

For (1), take $N = 3$. A diagram with four or more rows contains the cell $(3,0)$, where
$i = 3 = N + j$, so that numerator factor is $(Q^3 - Q^3)u = 0$ and the whole product vanishes. No
hypothesis on the hook denominators is needed.

For (2), the cells of $(1,1,1)$ are $(0,0), (1,0), (2,0)$ with hook lengths $3, 2, 1$. By the cell
identity the numerators are $(q^6 - 1)u$, $q^2(q^4 - 1)u$ and $q^4(q^2 - 1)u$, and the denominators
are $q^6 - 1$, $q^4 - 1$ and $q^2 - 1$. Every factor is a unit, so the weight is a unit, and a unit
of a nonzero ring is nonzero. $\square$

*Consequence (not part of the proposition).* Over a field with $q \neq 0$ and $q^2$ not a root of unity, the bridge
together with the vanishing criterion for the principal Schur specialisation
gives the full row cap at every level $N \ge 1$: $w_\mu(q, z_N) = 0$ exactly when
$\mu$ has more than $N$ rows.

Items (1) and (2), and the identification $z_{N+1} = q^{2N+1}/[N+1]_Q$ of the parameter $Q^{N+1}/(q[N+1]_Q)$, hold over a generic commutative ring.

**The trace at level $N$ is the trace of the colour representation.** The weight family is the Markov
trace on the Hecke tower at Markov parameter $z$; over a field with $q$ generic it
is a Markov trace at every $z$. In HOMFLY-PT variables, level $N$ is the point $a = q^N$.
Let $H_n(q)$ act on $(K^N)^{\otimes n}$ through the Jimbo braiding, for a commutative ring $K$ in which $q$ and
$[N]_Q$ are units. *Every Markov trace with parameter $z_N$ is the normalised weighted trace of this action, with weight
$q^{2b}$ on the colour $b = 0, \dots, N-1$. So an element of $H_n(q)$ that acts as zero lies in the radical of
the trace.*

The reason is uniqueness. The weighted trace is invariant under conjugation, since the braiding commutes with the
diagonal weight. Closing the last strand multiplies it by $\sum_b q^{2b} = [N]_Q$ when the strand is free, and by
$q^{2N-1}$ when it carries the last generator, because the curl sum over $b$ telescopes to a value that does not depend
on the colour of the remaining strand. After dividing by $[N]_Q^n$ these are the rules of a Markov trace with
parameter $q^{2N-1}/[N]_Q = z_N$. The rules determine the trace of every word by induction on the number of strands, so there is
only one such trace.

Over a field, with $q$ not a root of unity, this trace has Wenzl's weights \cite{wenzl1988, orellana1998}, and
the image of $H_n(q)$ in $\mathrm{End}\bigl((K^N)^{\otimes n}\bigr)$ is the $U_q(\mathfrak{gl}_N)$ commutant, with
$(K^N)^{\otimes n} = \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le N} L^N_\lambda \otimes V_\lambda$ by
[quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) \cite{crampe-poulain-dandecy2020}. At $N = 3$
the surviving shapes at $n = 3$ are $(3)$, $(2,1)$ and $(1,1,1)$, matching
$(K^3)^{\otimes 3} = \mathrm{Sym}^3 \oplus 2\cdot\mathrm{ad} \oplus \Lambda^3$ of
[the three-strand commutant](#prop:sm-colour-schur-weyl-commutant). The colour singlet $\Lambda^3$
is killed at the two-row point and kept at the three-row point.
