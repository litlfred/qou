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

Searched: `folio/`, `docs/audits/`, `computations/`, `library/INDEX.md`, `library/*/sections`,
the beans on `cat/cat-harness/beans` (head `6d35b34ae2`), and `folio/references/`. The
`corpus-search` CLI was not run: the platform clone is not set up in this worktree, and the greps
below cover the same roots by text.

**Verdict: PARTLY STATED.**

- *Stated already (cited, not re-derived as new):* the q-version as a mixed iterated integral. Bean
  `qou-3mzf`, entry 2026-11-21: "with the symmetric q-difference operator $D_q t^n=[n]_q t^{n-1}$,
  $D_q\ln_q(1+t)=1/(1+t)$. So $-\mathrm{Li}_2^q(-z)=\int_0^z (1/t)\,(D_q\text{-primitive of }
  ds/(1+s))(t)\,dt$". The same bean records that $z_i$ is defined only in an older proof, as
  $z_i=|V_i(q)|$, and that the Lean keeps $z$ opaque. The table block
  `gb-spectral-sequence-table-data.md` writes the towers with argument $-\|\hat V_i\|$.
- *Not stated in the corpus:* the reading of $-\mathrm{Li}_2(-z)$ as the $e_0e_1$ coefficient of
  three-point KZ transport, and the question whether it survives the closed trace. Bean `qou-8p6w`
  only lists this test as Job 2.
- *Literature held in `library/`:*
  - Drinfeld 1991 (`drinfeld1991-quasitriangular`), §2, eq. (2.1): $\Phi_{KZ}=G_1^{-1}G_0$ for
    $G'=(A/x+B/(x-1))G$, and Theorem A″: an associator with rational coefficients exists.
  - Le and Murakami 1996 (`le-murakami-1996-universal-vassiliev-kontsevich`), §8, Theorem 8 and
    Corollary (pp. 12–16): any two associators differ by a twist. So "all such invariants, when
    restricted to the sets of framed oriented links, are the same", and the universal invariant of
    framed links "has rational coefficients". This is the literature form of T2b: the associator's
    transcendental constants, the dilogarithm values among them, do not survive closing.
  - Schlesinger, math/0111022 (`arxiv-math-0111022v1`): q-deformed multiple polylogarithms with
    denominators $(1-q^k)^{n}$ and the asymmetric Jackson derivative. That is a different
    deformation from $\mathrm{Li}_2^q$, which has one undeformed $n$ and one symmetric $[n]_q$.
  - Toledano Laredo, math/0205185: review of the Kohno–Drinfeld theorem (monodromy of KZ equals the
    quantum-group braiding up to equivalence).
- *Coordinator's two leads:*
  - M. Kim, math/0409456 (reference `kim2005-motivic-siegel`). The reference entry exists, but its
    own note says it was read from an owner copy that is not in `library/`, at depth "introduction
    and statement read; proofs skimmed". arXiv is blocked from this container (proxy 403, measured).
    So the §3 pinpoint (the connection $A\,dz/z+B\,dz/(z-1)$ with $\mathrm{Li}_2$ as a depth-two
    coefficient) is **not verified here**. It is consistent with T2a, and the citable source for the
    same fact that is held is Drinfeld §2, eq. (2.1). Cite Kim §3 only after someone reads it.
  - H. Kim, S. Kim and Yoon, arXiv 1612.02928, Thm 5.8. This one is **not held**: no library
    directory, no reference entry, and arXiv is blocked. Not checked, not cited.

## Results

Probe: [`computations/probes/dilogarithm_kz_coefficient_probe.py`](../../computations/probes/dilogarithm_kz_coefficient_probe.py),
witness `dilogarithm_kz_coefficient.witness.json`. All checks hold, and none was relaxed after a run.
Arithmetic is exact sympy throughout. The three mpmath quadratures (at the session precision of at
least 60 digits) only confirm the associator coefficients $AB=-\zeta(2)$, $AAB=-\zeta(3)$ and
$ABB=+\zeta(3)$.

### T2a: PASS

For $dG=\Omega G$, $\Omega=e_0\,dt/t+e_1\,dt/(1+t)$, with the leftmost letter integrated last:

- coefficient of $e_0e_1$: $\int_0^z\frac{dt_1}{t_1}\int_0^{t_1}\frac{dt_2}{1+t_2}=-\mathrm{Li}_2(-z)$;
- coefficient of $e_1e_0$ (regularised at the tangential base point): $\log z\log(1+z)+\mathrm{Li}_2(-z)$.

Both hold exactly through $z^{40}$. Their sum is the shuffle product $\log z\cdot\log(1+z)$, so the
dilogarithm sits entirely in the **commutator** part of $\log G$ at depth two, with coefficient
$\tfrac12(c_{01}-c_{10})=-\mathrm{Li}_2(-z)-\tfrac12\log z\log(1+z)$. On $x=-s$ the path from $0$ to
$-1$ is Drinfeld's equation with $A=e_0$, $B=e_1$, and the $e_0e_1$ coefficient at the endpoint is
$-\mathrm{Li}_2(1)=-\zeta(2)$. So the clue is correct at $q=1$.

### T2b: DOES NOT SURVIVE

Smallest honest case: $B_3$ on $(\mathbb{C}^2)^{\otimes3}$, $e_0=\kappa\Omega_{12}$,
$e_1=\kappa\Omega_{23}$, $\Omega_{ab}=P_{ab}-\tfrac12$, weight $K^{\otimes3}$, $K=\mathrm{diag}(1,q^2)$,
as in `prop:mass-identity-kz-every-coupling`. All three preregistered conditions hold:

1. **$z$-independence.** The holonomy of a closed loop based at $z$ is $T(z)MT(z)^{-1}$, where the
   transport $T(z)$ carries $-\mathrm{Li}_2(-z)$. Its $K^{\otimes3}$-trace, computed with
   $-\mathrm{Li}_2(-z)$, $\log z$ and $\log(1+z)$ kept as free symbols, depends on none of them
   (exact, through $\kappa^2$). The reason is general: $K^{\otimes3}$ commutes with every
   $\Omega_{ab}$, and the trace is invariant under conjugation.
2. **The commutator is traceless.** $[\Omega_{12},\Omega_{23}]\neq0$ as an operator, but
   $\mathrm{Tr}(K^{\otimes3}[\Omega_{12},\Omega_{23}])=0$. So even the trace of the **open**
   transport loses $-\mathrm{Li}_2(-z)$ at depth two. Only the shuffle part survives:
   $\mathrm{Tr}(K^{\otimes3}T(z))$ at $\kappa^2$ is a quadratic form in $\log z$, $\log(1+z)$ alone
   (recorded in the witness).
3. **Associator constants cancel.** For the loop round $\infty$,
   $\mathrm{Tr}(K^{\otimes3}\,e^{2\pi iA}\,\Phi^{-1}e^{2\pi iB}\Phi)=\mathrm{Tr}(K^{\otimes3}e^{2\pi i(A+B)})$
   exactly through $\kappa^4$, with $\zeta(3)$ kept as a symbol and $\zeta(2)=\pi^2/6$. The $\zeta(3)$
   coefficient vanishes for both placements of $\Phi$, so at this order that check does not tell the
   placements apart. Equality with the target holds only for Drinfeld's placement
   $M_1=\Phi^{-1}e^{2\pi iB}\Phi$; the other placement fails at the $\zeta(2)$ terms. That confirms
   the convention, so the $\zeta(2)=-\mathrm{Li}_2(1)$ content enters the trace only as a power of
   $2\pi i$, which is a power series in $\kappa$ of $q=e^{2\pi i\kappa}$.

**The unipotent point (coordinator's question), settled.** In a unipotent representation the trace
does not see the depth-two coefficient at all, exactly. In the $3\times3$ nilpotent representation
$e_0=E_{12}$, $e_1=E_{23}$, the representation in which the dilogarithm is a matrix entry, the
transport has $-\mathrm{Li}_2(-z)$ as its $(1,3)$ entry and trace $3$. Every closed-loop monodromy
based at $z$ also has trace $3$ (both checked exactly). The mass representation is **not**
unipotent: there the residues $\kappa\Omega_{ab}$ are semisimple and the trace is a non-trivial
Laurent polynomial in $q$. The dilogarithm drops out there for the three different reasons above,
and not because the trace equals the dimension. In both settings the outcome is the same: the
closed trace kills the $z$-dependent depth-two coefficient. This agrees with
`prop:mass-identity-kz-every-coupling`, which proves that the mass is the framing-corrected
Jones–Markov trace (a Laurent polynomial in $q$) for every $\kappa$, and with Le–Murakami's
rationality theorem.

Scope (b): the invariants are the conjugation invariance of the trace (with $K^{\otimes3}$ central
for the $\Omega_{ab}$) and the flatness of KZ, so the holonomy depends only on the homotopy class.
What this excludes: a $z$-dependent $-\mathrm{Li}_2(-z)$ term in the mass of any closed braid
obtained as a trace of KZ holonomy. What it does not exclude: the conjecture's own route, a
multiplicative integral over the divisor $E_i$, which is not a KZ trace and is still undefined
(`qou-8p6w` G2/G3).

### T3a: PASS (already observed in `qou-3mzf`; verified exactly here)

With the symmetric operator $D_q f(t)=\dfrac{f(qt)-f(q^{-1}t)}{(q-q^{-1})t}$, the series
$\ln_q(1+t)=\sum(-1)^{n+1}t^n/[n]_q$ satisfies $D_q\ln_q(1+t)=1/(1+t)$, and
$\int_0^z\ln_q(1+t)\,dt/t=-\mathrm{Li}_2^q(-z)$. Both hold through $t^{30}$ and $z^{30}$ with $q$
symbolic. The **reverse order** (an ordinary inner integration of $ds/(1+s)$, then a symmetric
Jackson integration against $dt/t$) gives the same series, since both orders produce $n[n]_q$.
New structural facts, exact:

$$
\mathrm{Li}_2^q(z)=-(q-q^{-1})\sum_{k\ge0}\log\bigl(1-zq^{-2k-1}\bigr),\qquad
\mathrm{Li}_2^q(q^2z)-\mathrm{Li}_2^q(z)=-(q-q^{-1})\log(1-qz).
$$

So $\mathrm{Li}_2^q$ is $(q-q^{-1})$ times the logarithm of a $q$-Pochhammer product. It is governed
by a first-order $q$-difference equation in $z$, with logarithmic branch points at
$z=q^{2k+1}$, $k\ge0$; for the conjecture's argument, at $z=-q^{2k+1}$.

### T3b: FAIL (ordinary KZ cannot give $\mathrm{Li}_2^q$)

With $q=e^h$: $\dfrac1{n[n]_q}=\dfrac1{n^2}+\dfrac{h^2}{6}\cdot\dfrac{1-n^2}{n^2}+\dfrac{h^4}{360}\cdot\dfrac{(n^2-1)(7n^2-3)}{n^2}+O(h^6)$. Hence

$$
-\mathrm{Li}_2^q(-z)=-\mathrm{Li}_2(-z)+\frac{h^2}{6}\Bigl(-\mathrm{Li}_2(-z)+\frac{z}{1+z}\Bigr)+O(h^4),
$$

exact through $z^{40}$. The $h^2$ term contains the rational function $z/(1+z)$, which has a
**pole** at $z=-1$. Every higher order adds further negative-index polylogarithms (rational
functions). Iterated integrals of $dt/t$ and $dt/(1+t)$ grow at most logarithmically at the
punctures, so no coefficient of ordinary KZ, at any coupling and any word length, produces a pole.
Independently, the branch points $-q^{2k+1}$ lie outside $\{0,-1,\infty\}$ for $q\neq1$. Two
invariants exclude it, each on its own. Scope (b). This confirms swarm manager #2's expectation.

### T4: IDENTIFICATION

In the KZ reading, $z$ is the free endpoint of an open path, a choice of base point. T2b(1) shows
that a closed trace does not depend on it. Nothing in the braid fixes $z$. The only definition on
record, $z_i=|V_i(q)|$ (the older proof, quoted in `qou-3mzf`), is a choice made outside the KZ
data. Setting $z$ to $|\hat V_i|$ would be an identification, not a derivation.

## Verdicts

| test | preregistered criterion | result |
|---|---|---|
| T1 | stated or not | partly stated: the Jackson shape is in `qou-3mzf`; the KZ reading is new to the corpus; Drinfeld §2 and Le–Murakami §8 are held |
| T2a | $e_0e_1$ coefficient is $-\mathrm{Li}_2(-z)$ | **PASS** |
| T2b | survives the closed trace | **DOES NOT SURVIVE** (all three conditions hold; the unipotent case gives trace = dimension exactly) |
| T3a | one Jackson plus one ordinary integration | **PASS** (either order) |
| T3b | ordinary KZ gives $\mathrm{Li}_2^q$ | **FAIL** (pole $z/(1+z)$ at order $h^2$; branch points at $-q^{2k+1}$) |
| T4 | $z$ derived or chosen | **IDENTIFICATION** |

Precision gates: `scripts/precision-gates.sh --changed` was run on this branch after installing
`tools/qou-substrate` (the first run stopped at the preflight because that package was missing). It
exits 1 with twelve red gates, and none of them names this probe or its witness: `grep dilogarithm` over
the log finds only the branch name. The red gates list files from other arcs already on `main`
(for example the tautological-assertion ratchet, 8 against a bound of 1). They are not caused by this
change and are not fixed here. The probe computes in exact sympy, and its only mpmath values are the
three quadrature checks, which are written to the witness as booleans.

Lean: none. This container has no `lean` binary (`which lean` empty). Nothing was formalised, and no
content block was edited.

## Bottom line

The clue is right as classical mathematics: $-\mathrm{Li}_2(-z)$ is exactly the $e_0e_1$
coefficient of three-point KZ transport from $0$ to $z$. It lives in the commutator part of that
transport. For that reason it cannot reach the mass. The mass of a closed braid is a trace of KZ
holonomy round closed loops, and that trace does not depend on $z$. The depth-two commutator is
traceless against $K^{\otimes3}$. The associator constants it leaves behind ($\zeta(2)$, and
$\zeta(3)$ by explicit cancellation) collapse into powers of $2\pi i$, as Le–Murakami's rationality
theorem says. In a unipotent representation the trace is simply the dimension. So the clue does not
turn `conj:topological-mass-dilogarithm` into a statement about the closed-trace mass. If the
posited summand exists, it must come from somewhere other than a KZ trace.

The q-version does not come from ordinary KZ either. $\mathrm{Li}_2^q$ is a mixed iterated integral
(one symmetric Jackson integration and one ordinary integration, as `qou-3mzf` already observed) and
the logarithm of a $q$-Pochhammer product, governed by a $q$-difference equation with branch points
at $-q^{2k+1}$. That points toward a $q$-difference (qKZ-type) structure rather than KZ; this test
did not construct one. $z$ remains an identification.
