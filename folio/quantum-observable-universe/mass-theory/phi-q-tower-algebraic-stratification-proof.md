Throughout, $\mathrm{Li}_2^q(x) = \sum_{m \geq 1} x^m/(m\,[m]_q)$ is the
symmetric $q$-dilogarithm of the
[mass endomorphism tower](#conj:mass-endomorphism-tower), read as a
formal power series in $x$.

1. **Algebraic stratification exists.** Fix a braid word for $\beta$
   and, for a set $S$ of its letters, let $\beta_S$ be the word obtained
   by the oriented skein smoothing $L_\pm \mapsto L_0$ at the crossings
   in $S$. In a braid diagram both strands at a crossing
   $\sigma_i^{\pm 1}$ run downward, so the oriented smoothing replaces
   the letter by two vertical strands, that is, deletes it. Hence
   $\beta_S$ is again a word in the generators of the
   :refterm[braid group]{#braid-group} $B_n$, and its image
   $\rho(\beta_S)$ in $H_n(R, q)$ is the corresponding product of
   Hecke generators and their inverses, an explicit element of
   $H_n(R, q)$.

2. **The mass formula sums over levels.** Per the
   [mass endomorphism tower](#conj:mass-endomorphism-tower)
   formula, the categorical mass equals
   $\bigl\lvert\prod_i \hat V_i\bigr\rvert - \sum_i \mathrm{Li}_2^q(-|\hat V_i|) - z^2 \sum_{(i,j)} \mathrm{Li}_2^q(-|\hat V_i \hat V_j|)$.
   The first term corresponds to $\beta_\emptyset$ (level 0); the
   singleton sum to $\beta_{\{i\}}$ (level 1); the pair sum to
   $\beta_{\{i,j\}}$ (level 2). Identification term-by-term. *Direct.*

3. **No level $\geq 3$ contribution at fixed jet level $n$.** Per
   pentagon ascension
   ([jet-tower remark](#rem:mass-endomorphism-jet-tower) §"Pentagon
   ascension"), any would-be order-3 contribution
   $\mathrm{Li}_2^q(-|\hat V_i \hat V_j \hat V_k|)$ rewrites via a pentagon
   identity as a product of order-$\leq 2$ factors at level $n$
   plus a residual that ascends to level $(n+1)$ as a new singleton
   or pair. Iteration covers all higher orders.
   *This step is an argument, not a proof: it is the hypothesis of the
   proposition, expressed algebraically as a regrouping in which the level-$\geq 3$ sum, minus
   the lower-stratum corrections, lies in the next-jet-level submodule $J$. The power series
   $\mathrm{Li}_2^q(-x)$ is non-zero for $x \neq 0$ small, so ascension cannot mean that the
   level-$\geq 3$ summands are identically zero.*

4. **Each summand is in $\mathbb{Z}[q^{\pm 1/2}]$.** $\hat V_S$ is a
   Laurent polynomial in $q^{1/2}$ with integer coefficients
   ([algebraic quantum volume](#def:algebraic-quantum-volume)); each factor
   $(1 - q^{-k}x)^{-1} = \sum_{j \geq 0} q^{-kj} x^j$ has coefficients in
   $\mathbb{Z}[q^{-1}]$, so truncating the product at $k \leq K$ and the
   $x$-expansion at degree $\leq D$, at the GB-filtration level
   appropriate for the partition data, gives a polynomial in $x$ with
   coefficients in $\mathbb{Z}[q^{-1}]$, whose value at an element of
   $\mathbb{Z}[q^{\pm 1/2}]$ lies in $\mathbb{Z}[q^{\pm 1/2}]$. The
   untruncated series does not: its coefficient of $x$ is
   $\sum_{k \geq 1} q^{-k}$. **No convergence
   condition on $|q|$ is required for the algebraic-side statement.**

## Relation to the JSJ archimedean bridge

The conjecture
[Φ$_q$-tower JSJ archimedean bridge](speculative-open-problems:rem:phi-q-tower-jsj-bridge)
states that under $\tau_{\mathrm{arch}}$ each algebraic stratum $S$
maps to a JSJ piece of $\widehat\beta$, with the algebraic value
$\mathrm{Li}_2^q(-|\hat V_S|)$ τ-realising to $\rho_q \cdot \mathrm{Vol}_{\mathrm{hyp}}(S^3 \setminus K_S)$.
That conjecture **interprets** the algebraic stratification on the
3-manifold side. The algebraic stratification does not depend on it; it is
conditional only on pentagon ascension (Step 3), which is not proved.

In terms of the strict Archimedean wall:

* The **statement** of the mass formula uses the algebraic
  stratification (this proposition); 3-manifold language does not
  appear.
* The **interpretation** as a JSJ-piecewise sum is a τ-image
  conjecture, on the right side of τ.
* No **proof** anywhere in the algebraic engine invokes JSJ /
  hyperbolic-volume / Mostow / Thurston as a derivation input. $\square$
