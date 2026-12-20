**The duality of strata fails on the centre.** A duality of strata
accompanying [the collapse proposition](#prop:spectral-sequence-collapse)
would transport the annihilator duality from $A$ to the *strata* of the
centre $Z = \mathrm{HH}^0$, with those strata read off the central
idempotents $e_\lambda$. On that basis the pairing is **diagonal**, not
anti-diagonal, so distinct strata pair to **zero**: for any linear
functional $\varphi$,
$\varphi(e_\lambda e_\mu) = \varphi(\delta_{\lambda\mu} e_\lambda)$.
An exact computation in $\mathbb{Q}(q)$ at $n = 3$ with the explicit $H_3(q)$
central idempotents gives all six off-diagonal entries identically $0$, the
diagonal entries $\tau(e_\lambda)$ nonzero, and
$\sum_\lambda \tau(e_\lambda) = 1$.
So each stratum is **self**-dual and the annihilator of a stratum
within $Z$ is the span of the *complementary* idempotents — a set
complement, not a rank-reindexed stratum. The asserted pairing is
identically zero exactly where it claims to be perfect, whenever
$\ell \neq N - \ell$.

**Structural invariant:** this exclusion rests on mutual annihilation of
distinct central primitive idempotents, which holds for *every*
linear functional and every $n$. So no choice of filtration and no
choice of Frobenius form restores a cross-stratum pairing here, and
**supplying the missing $J^\bullet$ bridge would not repair it**:
this defect is independent of the gap described next.

**Not refuted:** $(J^\ell)^\perp = J^{N - \ell}$ as a statement about
the filtration of $A$ itself, which is a different claim and is
untouched here; and [the Wedderburn-weighted projection onto the centre](#rem:spectral-sequence-collapse-centre-projection),
which uses the Wedderburn sum and not this duality. Same defect as
[Partial argument for the stratified quantum dilogarithm](#rem:quantum-dilogarithm-stratified-partial-argument)
Step 1.

**Grading of the centre.** A grading of the **centre** by *partition*
depth cannot be read off a proposition that stratifies $H_n(R,q)$ by the
:refterm[curvature rank]{#curvature-rank} of **words**. That identification is not stated in the cited
proposition, and the three readings of $J^\bullet$ considered in the framework are
each excluded: the ideal-power reading is provably $\bot$ above degree $0$;
the Coxeter-length reading fails a dimension count at $n \leq 3$; and the
rewrite-depth reading is identically zero once the
[Hecke normal form](#def:hecke-normal-form) fixes $T_w$ as the unique
normal-form basis indexed by $S_n$.
**Not claimed:** that the proposition's conclusion is false — only that the step
it rests on is unestablished, and that the obvious ways to establish it do
not work.
