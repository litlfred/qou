**Proposition.** *Let $K$ be a commutative ring, $q \in K$ a unit, $Q = q^2$, and suppose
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
$n(\mu) = \sum i$ (`ocneanuWeight_wenzlZR`, already in the corpus). At $N = 2$, $z_2 = q^3/(q^2+1)$
is convention D, which keeps only shapes with at most two rows; the proposition is the same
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

*Consequence (not stated formally here).* Over a field with $q \neq 0$ and $q^2$ not a root of unity, the bridge
together with the vanishing criterion for the principal Schur specialisation
(`wenzlWeight_eq_zero_iff`) gives the full row cap at every level $N \ge 1$: $w_\mu(q, z_N) = 0$ exactly when
$\mu$ has more than $N$ rows.

**Formal statements.** Item (1) is `ocneanuWeight_colourPoint_eq_zero_of_four_rows`. Item (2) is
`ocneanuWeight_colourPoint_oneCubed_isUnit` and `ocneanuWeight_colourPoint_oneCubed_ne_zero`. The
identification $z_{N+1} = q^{2N+1}/[N+1]_Q$ of the corpus parameter $Q^{N+1}/(q[N+1]_Q)$ is
`wenzlZR_succ`. These are in `BraidKnotOctonion/OcneanuWeightColourPoint.lean`, over a generic
commutative ring. The cell identity is `ocneanuNumFactor_wenzlZR` and the level-$N$ bridge is
`ocneanuWeight_wenzlZR`, both in `BraidKnotOctonion/OcneanuMarkovTraceEveryZ.lean`; the vanishing
criterion `wenzlWeight_eq_zero_iff` is in `HeckeTemperleyLieb/WenzlWeightLevelR.lean`.

**Scope.** The weight family is the Markov trace on the Hecke tower at Markov parameter $z$; over a field with $q$ generic it
is a Markov trace at every $z$ (`markov_ocneanuWeight`, `BraidKnotOctonion/OcneanuMarkovTraceEveryZ.lean`). In HOMFLY variables, level $N$ is the point
$a = q^N$. Two cited facts identify it as the trace that factors through the image of $H_n(q)$ in
$\mathrm{End}\bigl((K^N)^{\otimes n}\bigr)$, the $U_q(\mathfrak{gl}_N)$ commutant: Wenzl's weight
formula \cite{wenzl1988}, as restated by Orellana \cite{orellana1998}, and the quantum Schur–Weyl
decomposition
$(K^N)^{\otimes n} = \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le N} L^N_\lambda \otimes V_\lambda$
\cite{crampe-poulain-dandecy2020}. That identification is cited from the literature; its Lean statement is pending. At $N = 3$
the surviving shapes at $n = 3$ are $(3)$, $(2,1)$ and $(1,1,1)$, matching
$(K^3)^{\otimes 3} = \mathrm{Sym}^3 \oplus 2\cdot\mathrm{ad} \oplus \Lambda^3$ of
[the three-strand commutant](#prop:sm-colour-schur-weyl-commutant). The colour singlet $\Lambda^3$
is killed at the two-row point and kept at the three-row point.
