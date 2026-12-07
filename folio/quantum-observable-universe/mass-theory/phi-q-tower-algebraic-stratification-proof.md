This proof is conditional on pentagon ascension, the hypothesis of the
proposition, and it takes the mass formula of the
[mass endomorphism tower](#conj:mass-endomorphism-tower) as the object
being stratified. Its point is that every ingredient of that formula can
be indexed by a set $S$ of crossings and built inside $H_n(R, q)$, so the
grading by $|S|$ needs no 3-manifold. Throughout,
$\mathrm{Li}_2^q(x) = \sum_{m \geq 1} x^m/(m\,[m]_q)$ is read as a formal
power series in $x$.

1. **The strata are braid words.** Fix a braid word for $\beta$ and, for a
   set $S$ of its letters, let $\beta_S$ be the result of the oriented
   skein smoothing $L_\pm \mapsto L_0$ at the crossings in $S$. In a braid
   diagram both strands at a crossing $\sigma_i^{\pm 1}$ run downward, so
   the oriented smoothing replaces the letter by two vertical strands,
   which deletes it. Hence $\beta_S$ is again a word in the generators of
   the :refterm[braid group]{#braid-group} $B_n$, and $\rho(\beta_S)$ is an
   explicit product of Hecke generators and their inverses in
   $H_n(R, q)$.

2. **The mass formula is graded by $|S|$.** The formula of the mass
   endomorphism tower is
   $\bigl\lvert\prod_i \hat V_i\bigr\rvert - \sum_i \mathrm{Li}_2^q(-|\hat V_i|) - z^2 \sum_{(i,j)} \mathrm{Li}_2^q(-|\hat V_i \hat V_j|)$.
   Its terms are indexed by how many crossings they single out: the
   leading term by none, the first sum by one crossing $i$, the second by
   a pair $\{i, j\}$. By Step 1 each index set $S$ names a word
   $\beta_S$, so the three groups of terms are the strata
   $|S| = 0, 1, 2$ of the displayed sum.

3. **Higher strata are absorbed.** The formula as written stops at
   $|S| = 2$, while a full expansion over all $S$ would also produce
   strata with $|S| \ge 3$. Pentagon ascension, the hypothesis, says
   exactly that their sum equals a correction $\delta_S$ on the strata
   with $|S| \le 2$ plus a residual in $J_{n+1}$. Reading each
   low-order summand as corrected by $\delta_S$ and working modulo
   $J_{n+1}$ therefore removes every term with $|S| \ge 3$, which gives
   the displayed identity. Without the hypothesis this step fails: the
   series $\mathrm{Li}_2^q(-x)$ is non-zero for small $x \neq 0$, so the
   higher strata do not vanish on their own.

4. **What lies in the ground ring.** Each $\hat V_S$ is a Laurent
   polynomial in $q^{1/2}$ with integer coefficients
   ([algebraic quantum volume](#def:algebraic-quantum-volume)), so the
   inputs of every stratum are ring elements. The argument above does not
   show that the summands themselves are: the coefficients
   $1/(m\,[m]_q)$ of $\mathrm{Li}_2^q$ are not in $\mathbb{Z}[q^{\pm 1/2}]$,
   the series is infinite, and a Frobenius norm involves a square root.
   The last sentence of the statement is therefore not established here.
   No convergence condition on $|q|$ is used in Steps 1 to 3.

The [Φ$_q$-tower JSJ archimedean bridge](#rem:phi-q-tower-jsj-bridge)
interprets each stratum $S$, under $\tau_{\mathrm{arch}}$, as a JSJ piece
of $\widehat\beta$. Steps 1 to 3 do not use that interpretation, nor any
hyperbolic volume or geometrisation input; they are conditional only on
pentagon ascension. $\square$
