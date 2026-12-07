**Proof sketch.** The induction below is valid once the increments $18$ and $21$ are known for every $(Z,N)$, but they are established only for the computed transitions; the recurrence for all $(Z,N)$ needs a general argument for the $u = 0$ pole order of $\mathrm{tr}_M$ of the atomic word under appending one nucleon block, including a proof that the leading term does not cancel, and the pole counts $+9$ and $+10.5$ quoted for that purpose are not derived.

The per-new-nucleon increment is the same in the six computed transitions
($A : 2 \to 3$, $A : 3 \to 4$, etc.) for both :refterm[proton]{#categorical-proton} and :refterm[neutron]{#categorical-neutron}
additions, regardless of starting atom. Given these increments, the
closed form follows by induction:

- *Base case:* $\mathrm{shift}(D) = 40 = 18 \cdot 1 + 21 \cdot 1 + 1$.
- *Step (+proton):*
  $\mathrm{shift}(Z+1, N) = \mathrm{shift}(Z, N) + 18 = 18(Z+1) + 21N + 1$.
- *Step (+neutron):*
  $\mathrm{shift}(Z, N+1) = \mathrm{shift}(Z, N) + 21 = 18Z + 21(N+1) + 1$.

The base-case $+1$ originates from the **single mixed (p, n)
interface** in pppnnn ordering, contributing
$\alpha((\sigma+\sigma^{-1})/2) = 1$ from the compound-shift theorem.
This matches
[Pole order at $q=0$ of the torus-knot character: $\alpha_{\mathrm{shift}}(T_{p,k}) = k(p-1)$ on $V_{(1^p)}$](#prop:alpha-shift-torus-knot)'s
simplest interface case $\alpha = 1$ for the Hecke-symmetric
average.

### Generator-decomposition reading of (18, 21)

Each new generator's DP-max contribution to the $q=0$ pole is $1$,
so the DP-max increment per new nucleon is $12$. The actual pole
increments are:
- **per-new-proton:** pole $+9$ (cancellation $= 12 - 9 = 3$),
  shift $= 2 \cdot 9 = 18$.
- **per-new-neutron:** pole $+10.5$ (cancellation $= 1.5$,
  half-integer), shift $= 2 \cdot 10.5 = 21$.

#### Exact pole orders for the proton and the deuteron

Both the per-proton coefficient $18$ and the multi-nucleon
combination $18 + 21 + 1 = 40$ follow from an exact symbolic
Hoefsmit pole-order computation:

- **Proton ($A = 1$, $H_3$):**
  computing $\chi^\lambda_q(\mathcal{B}_p)$ for each $\lambda \vdash 3$
  in the Hoefsmit seminormal basis, summing
  $\mathrm{tr}_M(\mathcal{B}_p) = \sum_\lambda y_\lambda(q) \chi^\lambda_q(\mathcal{B}_p)$
  with the Jones–Markov weights and substituting $q = u^2$
  gives $\mathrm{ord}_{u=0}(\mathrm{tr}_M(\mathcal{B}_p)) = 19$,
  matching $18 \cdot 1 + 21 \cdot 0 + 1$ exactly.
- **Deuteron ($A = 2$, $H_6$):**
  computing $\chi^\lambda_q(\beta_D)$ symbolically in $H_6(q)$ and the
  per-term orders $\mathrm{ord}_{u=0}(y_\lambda \cdot \chi^\lambda)$, the
  per-term maximum is **uniquely $40$ at $\lambda = (4, 1, 1)$**
  (next-highest $39$ at $(4, 2)$); since the maximum is unique,
  lower-order terms cannot cancel it, so
  $\mathrm{ord}_{u=0}(\mathrm{tr}_M(\beta_D)) = 40 = 18 \cdot 1 + 21 \cdot 1 + 1$
  rigorously.

**Reading note.** The per-irrep maximum $\mathrm{ord}_{q=0}^{(-)}\chi^\lambda_q(\mathcal{B}_p) = 11$
(at $\lambda = (2, 1)$); the "$18$" in the formula is the
per-proton additive coefficient of the **full summed** $u$-pole
order of $\mathrm{tr}_M$, NOT the q-pole order of any single per-irrep
$\chi^\lambda_q$.

The cancellation count enumerates the $\sigma^2$-relation reductions
($\sigma^2 = h\sigma + 1$ in the Hecke quadratic) in the new
nucleon's intrinsic $\sigma^{\pm 1}$-adjacencies plus its incoming interface contribution. $\square$
