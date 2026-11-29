**Proof sketch.** Only existence is shown below. Uniqueness, which the statement also asserts, is not proved: in the completed one-variable model it follows from the coefficient recursion $a_{n-1} = [n]_q\,a_n$ forced by $D_q f = f$ together with $a_0 = \epsilon(f) = 1$, but for a general $\mathcal{H}_q$ it is the content of [uniqueness of the $q$-exponential](#prop:q-exponential-unique), which is conditional on flow rigidity.

Over any base ring $R$ in which the Jackson integers $[n]_q$ are
invertible (for instance
$R = \mathbb{Z}[q, q^{-1}]\bigl[\tfrac{1}{[n]_q!} : n \ge 1\bigr]$)
the element

$$
  \exp_q \;=\; \sum_{n \ge 0} \frac{x^n}{[n]_q!} \;\in\; \mathcal{H}_q
$$

is grouplike (via the $q$-binomial identity
$\Delta_q(x^n) = \sum_{k} \binom{n}{k}_q x^k \otimes x^{n-k}$) and
flow-invariant (via $D_q(x^n) = [n]_q x^{n-1}$, which shifts the
series by one index while preserving the sum), with
$\epsilon(\exp_q) = 1$ from its constant term.  Over $\mathbb{C}$, the non-root-of-unity condition
$q \notin \mu_\infty$
([existence of aether parameter](#thm:aether-parameter-exists),
Step 3) keeps each $[n]_q! \ne 0$, and the resulting series converges
to the analytic $q$-exponential
(the Taylor series of $\exp_q$, derived in the information-theory chapter).  Over
$\mathbb{F}_p$ the hypothesis fails
(the finite-field obstruction, remarked below);
a truncated existence result holds modulo $x^p = 0$.  Over
$\mathbb{Q}_p$ and $\mathbb{C}_p$ existence follows from the
Witt-vector lift (the $p$-adic $\exp_q$, remarked below).
