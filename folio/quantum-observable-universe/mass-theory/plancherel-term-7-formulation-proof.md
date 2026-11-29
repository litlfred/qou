Each $\{\lambda : \mathrm{depth}(\lambda) = k\}$ is finite, so each
$\Phi_k$ is a finite $R$-valued sum.  By
[curvature-rank stratification](#conj:curvature-rank-gb-stratification),
the central idempotent $e_\lambda$ has GB-filtration depth
$\mathrm{depth}(\lambda)$ — **assumed, not established; see the gap note
below** — so binning
$\sum_\lambda w_\lambda(q) \cdot
\log|\int_{A_\lambda} \rho(\beta_\mathcal{K}) \cdot \mathcal{T}|$ by
$\mathrm{depth}(\lambda)$ is the canonical :refterm[curvature-rank]{#curvature-rank}
decomposition of the (logarithmic) :refterm[Frobenius pairing]{#frobenius-pairing}.  The threshold
$k \geq 4$ is part of the definition of $\mathfrak{m}^{\geq 4}_{q,\mathcal{K}}$
and is not derived here.

The total sum is bounded: $\sum_{\lambda \vdash n} w_\lambda(q)$
is finite for every $n$ and equals $1$ exactly at $q = 1$; for
$q \neq 1$ it need not equal $1$
([boundedness and normalization of Plancherel weights](#prop:plancherel-weight-boundedness),
remark on the $q$-deformed alternative). Boundedness of $\Phi_k$ follows
from finiteness of the $w_\lambda(q)$ together with finiteness
of the per-block log-Frobenius pairings; the absolute-convergence
constant is $\sup_\lambda w_\lambda(q) \cdot \#\Lambda_k \cdot
\sup_\lambda |\log|\!\int||$, not $1$ as for the classical
Plancherel measure.

**Comparison with the deprecated bare hook product.**
*An older form of "Term 7" used the Hopf hook polynomial
$H_q(\lambda) = \prod_{x \in \lambda}[h_x]_q$ summed naively across
deep partitions; that form diverges as $q^{n^2/2}$.  The Wedderburn-
weighted log functional above is the categorically correct
replacement — it descends from the Hochschild-cohomology spectral
sequence's collapse at $E_1$
([spectral sequence collapse](#prop:spectral-sequence-collapse)),
with $\mathrm{HH}^0 = Z(H_n(R, q))$ paired against the logarithmic
Frobenius integral.*

**Naming note.** *The weight $w_\lambda(q) =
\dim_q^2/[n]_q!$ is not a "q-Plancherel weight", and
$\sum_\lambda w_\lambda(q) \neq 1$: the "q-Plancherel identity"
$\sum_\lambda \dim_q^2 V_\lambda = [n]_q!$ does not
hold in $H_n(R, q)$ at generic $q$ — the Hecke algebra is a flat
deformation with $\dim_{\mathbb{Q}(q)} H_n = n!$ and Wedderburn–Artin
gives the classical Plancherel identity
$\sum_\lambda (\dim V_\lambda)^2 = n!$, whose Plancherel weight is
$w_\lambda(1) := (\dim V_\lambda)^2/n!$
([boundedness and normalization of Plancherel weights](#prop:plancherel-weight-boundedness)).
The current proposition uses $w_\lambda(q)$ as the
q-deformed Wedderburn-block weight, not the Plancherel measure;
they coincide at $q = 1$.*

> **Open step (centre grading versus word filtration).** The step above reads a grading of the **centre** by
> *partition* depth off a proposition that stratifies $H_n(R,q)$ by the
> :refterm[curvature rank]{#curvature-rank} of **words**. That identification is not stated in the cited
> proposition, and the three readings of $J^\bullet$ considered in the framework are
> each excluded: the ideal-power reading is provably $\bot$ above degree $0$
>; the Coxeter-length reading
> fails a dimension count at $n \leq 3$; and the rewrite-depth reading is
> identically zero once the [Hecke normal form](#def:hecke-normal-form) fixes $T_w$ as the unique
> normal-form basis indexed by $S_n$.
> **Not claimed:** that the proposition's conclusion is false — only that the step
> it rests on is unestablished, and that the obvious ways to establish it do
> not work.

$\square$
