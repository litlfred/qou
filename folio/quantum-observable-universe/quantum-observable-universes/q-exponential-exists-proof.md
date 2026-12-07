**Proof.** Existence, the grouplike property and uniqueness are shown below in the completed one-variable model, where uniqueness follows from the coefficient recursion $a_{n-1} = [n]_q\,a_n$ forced by $D_q f = f$ together with $a_0 = \epsilon(f) = 1$. For a general $\mathcal{H}_q$, uniqueness is pending; see [uniqueness of the $q$-exponential](#prop:q-exponential-unique), which is conditional on flow rigidity.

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

The Lean theorem `QOU.QExponentialExists.q_exponential_exists` proves this over any commutative ring in which every $[n]_q$, $n \geq 1$, is invertible, with the symmetric Jackson integers and no fractions: $D_q\exp_q = \exp_q$ and $\epsilon(\exp_q) = 1$ in $R[[x]]$; the grouplike identity coefficientwise, $a_{a+b}\binom{a+b}{a}_q = a_a\,a_b$, from `qbinom_mul_fac`, which proves $\binom{a+b}{a}_q[a]_q!\,[b]_q! = [a+b]_q!$ through the $q$-Pascal rule and $[a+b]_q = q^b[a]_q + q^{-a}[b]_q$; and uniqueness in the one-variable model. $\square$
