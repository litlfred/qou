**Theorem (existence of the graded Markov trace).**
*Let $H_n(R, q)$ carry the Gröbner–Shirshov confinement filtration $J^\bullet(q)$ ([confinement level](#def:confinement-level)). Let $\ell \in \{0, 1, \ldots, \ell(K, q)\}$ be a filtration level at which the Markov trace vanishes on the next level, $\mathrm{tr}_M\bigl(J^{\ell+1}(q)\bigr) = 0$; equivalently, since $J^{\ell+1}(q)$ is a two-sided ideal, $J^{\ell+1}(q)$ lies in the radical of the trace form ([graded Markov trace from the GS filtration](#prop:graded-markov-trace-from-gs-filtration)). At such a level there exists a well-defined real-valued functional*

$$
  \mathrm{tr}_{M, \ell} \colon J^\ell(q) / J^{\ell+1}(q) \;\longrightarrow\; \mathbb{R}
$$

*obtained as the :refterm[descent]{#descent} of the Markov trace $\mathrm{tr}_M$ ([Jones–Markov trace](#thm:markov-trace-ring-level)) along the projection $J^\ell(q) \twoheadrightarrow J^\ell(q) / J^{\ell+1}(q)$, and the values $\mathrm{tr}_{M, \ell}(T_w)$ at these levels depend only on the GS-normal form of $T_w$.*

The condition is not automatic. When the trace form $(x, y) \mapsto \mathrm{tr}_M(xy)$ is non-degenerate, as for generic $q$, it holds only where $J^{\ell+1}(q) = 0$, that is, at the top non-zero level $\ell = \ell(K, q)$. Descent at lower levels needs a degenerate trace form, as at the Markov parameter $z = q^3/(q^2+1)$ for $n \ge 3$, where the radical is non-zero.

**Categorical statement.** The Markov trace acts as a cyclic 0-cocycle on the Hochschild complex. It induces a functional on the associated graded piece $J^\ell/J^{\ell+1}$ exactly at the levels where it vanishes on $J^{\ell+1}$.

**Conjectural status.** With the descent condition as hypothesis, the existence and uniqueness of $\mathrm{tr}_{M, \ell}$ is the [proposition on the GS filtration](#prop:graded-markov-trace-from-gs-filtration). What remains conjectural is that the values depend only on the GS-normal form of $T_w$, and which levels satisfy the descent condition for a given $K$ and $q$. Proving these requires a precise definition of the confinement level and the construction of $\mathrm{gr}^\ell H_n(R, q)$.

**Empirical witness.** The formal derivation emits exact algebraic values for the :refterm[proton]{#categorical-proton}, :refterm[neutron]{#categorical-neutron}, and deuteron atoms. These agree with the Habiro-side values to a relative tolerance of $10^{-9}$.
