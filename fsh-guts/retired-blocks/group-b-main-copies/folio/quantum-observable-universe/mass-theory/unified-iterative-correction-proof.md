**Proof sketch.** The argument below does not establish the stated result: it identifies a coefficient $u_\lambda^* = C_\lambda S_\lambda$ rather than the stated weight $u_\lambda = w_\lambda/d_\lambda - 1/[k]_q!$, and it never accounts for the resolvent factor $\varrho_\lambda(s_\ast)$ in $B_\lambda$; the $(2,1)$ volume, surface and Coulomb decomposition is likewise left open. The minimality of the subtrahend is proved in the closing paragraph.

By [Frobenius shadow-price mass coefficients](#prop:mass-coefficient-shadow-price),
the BW coefficient of partition $\lambda$ is the LP-dual variable
$u_\lambda^* = C_\lambda \cdot S_\lambda(Z, N, A)$.  The
categorical scale $C_\lambda = m_e \cdot H_q(\lambda)$ (the
$q$-hook product over the Young diagram of $\lambda$) is the
universal constant determined by the partition algebra, with no
nuclear data; the scaling function $S_\lambda(Z, N, A)$ is
realised at each step as $\ln|\mathrm{tr}\,\mathbf{M}_\lambda^{(0..A)}| -
\ln d_\lambda$ via the Young seminormal representation.

For $\lambda = (2,2) \vdash 4$ this recovers the dedicated Wigner
identity ([the Wigner $np$-pairing identity](#prop:wigner-np-pairing)):
$H_q((2,2)) = [3]_q \cdot [2]_q^2$; for $\lambda = (2,1) \vdash 3$
it reproduces the volume / surface / Coulomb decomposition
through their image under the Wedderburn embedding — a step that
is **not** established here.

The obstruction is one of shape.  The Wedderburn embedding is a
concrete construction, but it has
type $\bigoplus_\lambda M_{f^\lambda} \to M_{n!}$: it assembles blocks
into one matrix rather than splitting one block's scalar $C_{(2,1)}$ into
three coefficients.  The landing in $M_{n!}$ is additionally conditional on
the RSK identity $\sum_\lambda (f^\lambda)^2 = n!$, carried as a named
hypothesis and discharged by nothing here.

The objection holds as a **theorem**.  The naive form — "three
independent coefficients cannot come from one scalar" — is false, since
one real encodes three set-theoretically.  Under **linearity**, which
holds for the Markov trace, it is true: that trace
factors through the block *traces*, so a functional of that form
supported at a single $\lambda$ is exactly $c_\lambda \cdot
\operatorname{tr}(x_\lambda)$ — one coefficient against one number — and
any three such are linearly dependent, with an explicit witness.

This does not make the clause false; it rules out the route the clause
names, whenever that route is linear, factors through the Markov trace,
and is localised at $(2,1)$.  It also says where the room is, which is
the more useful half: $f^{(2,1)} = 2$, so the block is $M_2(\mathbb{R})$
— **four** real dimensions, of which the trace reads one.  The
information wanted is present in the block and destroyed by tracing it,
and this is also a theorem: whenever a block
has dimension at least $2$ there are **distinct** decompositions on
which every block trace agrees, so every trace-factoring functional,
the Markov trace included, takes the same value on both.  Instantiating
that at $(2,1)$ needs $f^{(2,1)} = 2$; that value is established
(via the Frame–Robinson–Thrall hook-length formula), so the instance at
$(2,1)$ holds unconditionally.  The general theorems keep the bound as a hypothesis
because they are about any block of dimension $\geq 2$.  The boundary
is real: $f^{(1,1)} = 1$, so at the charge shape the block *is* its
trace and none of this applies.  A derivation reading the block rather than its
trace is not blocked by any of this, and such a derivation is
available: there exist three linearly independent block-reading functionals at
$(2,1)$, the exact complement of the three trace-factoring ones being
dependent.  It does **not** identify those three with volume, surface
and Coulomb; three independent functionals existing is a *necessary*
condition for such a match, not evidence of one.  So the clause is still an open obligation, not a
derivation; for higher
partitions it adds the form-factor, $pn$-correlation, and
${[3,2,1]}$ pn-invisible corrections.

By the [Markov-trace normalization](#prop:wedderburn-trace-identity)
(the per-level budget is the Hecke-level scale $[k]_q!$, $k$ fixed), the dual
shadow prices satisfy a single budget constraint per Hecke
level; by Frobenius reciprocity
([Frobenius shadow-price mass coefficients](#prop:mass-coefficient-shadow-price),
branching corollary), shadow prices at level $k+1$ are
determined by those at level $k$.  Telescoping per-step log-trace
differences across $k = 1, \ldots, A$ yields the closed-form
$B_\lambda$.

The Kerov $q$-hook walk \cite{kerov1996} gives the iterative
Markov-chain interpretation of $\mathrm{tr}\,\mathbf{M}_\lambda^{(0..k)}$
as a transition kernel on the Young lattice; the
Féray–Méliot $q$-Plancherel CLT \cite{feray-meliot2012}
guarantees the asymptotic convergence of the accumulator at
rate $O(1/\sqrt{A})$ across Hecke levels.

The three dedicated mechanisms specialise:
- *deuteron ($A = 2$, dedicated $\alpha_{\mathrm{Borromean}}
  \cdot \hat V_e$):* the $A = 2$ slice of the LP-dual
  accumulator, dominated by the $(2,1)$ and $(2,2)$ shadow
  prices;
- *knot factor ($A = 3, 4$, dedicated $a(N) = 1 - h^2,
  (1 - h^2)^2$):* the $A = 3, 4$ slices of the LP-dual
  accumulator, where the $(2,1)$ and $(3,1)$ contributions
  reproduce the figure-eight and Borromean amphicheiral factors;
- *Wigner energy ($k = 4$, dedicated
  $-\Delta_W \cdot T(T+1)/A$):* the $k = 4$ self-conjugate
  shadow price $\lambda = (2,2)$, which
  vanishes on isolated $pn$ crossings (extremal cancellation,
  [the confined-knot character-ratio binding mechanism](#prop:confined-knot-binding))
  but is nonzero on collective $pn$ patterns.  At $z = q^3/(q^2+1)$
  no self-conjugate partition beyond $k = 4$ can contribute:
  self-conjugacy forces $\ell(\lambda) = \lambda_1$, so the row cap
  $\ell(\lambda) \leq 2$ admits only $(1)$, $(2,1)$ and $(2,2)$, and a
  block with $\tilde w_\lambda = 0$ has $C_\lambda = 0$ and hence
  $u_\lambda^* = 0$ at every $(Z, N)$ — the vanishing is upstream of the
  scaling function, so no $S_\lambda$ restores it.

*Formal asymptotic content. The Féray–Méliot rate $O(1/\sqrt{A})$
has $\ordw(\text{accumulator}) = -\tfrac{1}{2}\,\ordw(A)$ in the surreal valuation.* $\square$

**Minimality of the subtrahend.** The quantum dimension $\dim_q(\lambda) = [k]_q!/\prod_{\square}[h(\square)]_q$ is a Laurent polynomial in $q$, invariant under $q \mapsto q^{-1}$, with non-negative integer coefficients summing to $d_\lambda$: it is the generating function of the standard tableaux of shape $\lambda$ by a symmetric statistic. For $q > 0$, pairing $q^{e}$ with $q^{-e}$ and using $q^{e} + q^{-e} \ge 2$ gives $\dim_q(\lambda) \ge d_\lambda$. Hence
$$
  \frac{w_\lambda}{d_\lambda} = \frac{\dim_q(\lambda)^2}{d_\lambda\,[k]_q!} \;\ge\; \frac{d_\lambda}{[k]_q!} \;\ge\; \frac{1}{[k]_q!},
$$
with equality in the second step exactly when $d_\lambda = 1$, and then $\dim_q(\lambda) = 1$ gives equality in the first. The partitions with $d_\lambda = 1$ are $(k)$ and $(1^k)$. $\square$
