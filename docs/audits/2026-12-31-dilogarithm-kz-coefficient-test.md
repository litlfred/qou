# Dilogarithm clue: is −Li₂(−z) a KZ coefficient that survives the closed trace?

Date: 2026-12-31. Owner card: "and test dilogarithm clue". Bean: `qou-8p6w` (Job 2), with `qou-3mzf`.
Conjecture under test: `conj:topological-mass-dilogarithm`
([`topological-mass-dilogarithm.md`](../../folio/meqou-geometry-and-mass/mass-endomorphism/topological-mass-dilogarithm.md)),
which posits an exceptional-divisor summand $-\mathrm{Li}_2^q(-z_i)$ with
$\mathrm{Li}_2^q(z)=\sum_{n\ge1} z^n/(n\,[n]_q)$, $[n]_q=(q^n-q^{-n})/(q-q^{-1})$.

The clue (unchecked when this test was set): $-\mathrm{Li}_2(-z)=\int_0^z \ln(1+t)\,dt/t$ is the
depth-two iterated integral of $dt/(1+t)$ followed by $dt/t$. These are the two residue forms of the
three-point KZ connection on $\mathbb{P}^1\setminus\{0,-1,\infty\}$. So at $q=1$ the posited density
would be a coefficient of KZ transport along an open path from $0$ to $z$.

## Preregistration (committed before any computation)

Arithmetic: exact only (sympy rationals and formal series in $z$, $q$, $h$). Where a number is
evaluated, mpmath at 60 digits. No float64, no fitting, no comparison with any measured mass.

**T1. Literature and corpus.** Search the corpus, beans and library for the clue.
*Criterion:* report STATED (cite it, test only what remains) or NOT STATED. No pass/fail.

**T2a. Classical coefficient.** For $dG=\Omega G$, $\Omega=e_0\,dt/t+e_1\,dt/(1+t)$, with
$G(z)\sim\exp(e_0\log z)$ at $0$, compute the coefficients of the words $e_0e_1$ and $e_1e_0$
as exact power series in $z$.
*PASS* iff the $e_0e_1$ coefficient equals $-\mathrm{Li}_2(-z)$ and the $e_1e_0$ coefficient
equals $\log z\log(1+z)+\mathrm{Li}_2(-z)$, exactly through $z^{40}$.

**T2b. Survival under the closed trace (the decisive test).** Smallest honest case: $B_3$ on
$V^{\otimes 3}$, $V=\mathbb{C}^2$, $e_0=\kappa\Omega_{12}$, $e_1=\kappa\Omega_{23}$, weight
$K^{\otimes3}$, $K=\mathrm{diag}(1,q^2)$ as in `prop:mass-identity-kz-every-coupling`.
*SURVIVES* iff a closed-braid trace $\mathrm{Tr}(K^{\otimes3}\,\mathrm{hol})$ depends on $z$ or
carries $-\mathrm{Li}_2(-z)$ for a continuous $z$.
*DOES NOT SURVIVE* iff all three hold: (1) the trace of the holonomy of a closed loop based at $z$
is independent of $z$, exactly; (2) the trace of the depth-two commutator $[\Omega_{12},\Omega_{23}]$
against $K^{\otimes3}$ is zero, exactly; (3) for the loop round $\infty$, the associator constants
cancel in the trace through order $\kappa^4$ (the $\zeta(3)$ coefficient is zero and the rest equals
$\mathrm{Tr}\exp 2\pi i(e_0+e_1)$).

**T3a. q-version as a mixed iterated integral.** *PASS* iff $-\mathrm{Li}_2^q(-z)$ equals one
symmetric Jackson integration of $ds/(1+s)$ followed by one ordinary integration against $dt/t$,
exactly through $z^{30}$ with $q$ symbolic.

**T3b. Ordinary KZ at coupling $\kappa$.** *PASS* iff, order by order in $h=\log q$, the
coefficient of $-\mathrm{Li}_2^q(-z)+\mathrm{Li}_2(-z)$ lies in the span of iterated integrals of
$dt/t$, $dt/(1+t)$ (functions branched only at $0,-1,\infty$ with no rational-function prefactor).
*FAIL* iff a rational function of $z$ appears, or $-\mathrm{Li}_2^q(-z)$ has branch points outside
$\{0,-1,\infty\}$.

**T4. What $z$ is.** *DERIVED* iff the KZ reading fixes $z$ from the braid. *IDENTIFICATION* iff
$z$ is a free endpoint of an open path that a closed trace does not see.

A negative on any test is a full result and is recorded as such.

## Literature and corpus (T1)

*(filled in after the preregistration commit)*

## Results

*(filled in after the preregistration commit)*
