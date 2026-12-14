# Is the N24 sign derived? Preregistration and results, 2026-12-14

Milestone `qou-nt00` ("N-table to zero"), lead "N24 positivity" of
[`2026-12-12-ntable-all-leads-preregistration-and-results.md`](2026-12-12-ntable-all-leads-preregistration-and-results.md)
(status there: not run). Analysis only: no fitting, no measured value, no change to the paper.

## 1. Preregistration (written and committed before any check was run)

**Objects.** As in `def:mass-tower-colour-fidelity`:
`M(W) = Σ_k w_k (f(x_k) − f(1))`, `w_k = τ(P_k) = [k+1]_q/[2]_q^k`, `x_k = 1/R̂_k ∈ (0,1]`,
`f(x) = h Σ_{m≥0} ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`, `h = q − q⁻¹`. Binding
`B = M(pieces) − M(bound)`, and the mass of a bound system is
`m(bound) = Σ m(pieces) − U·B`, `U > 0`.

**Question.** N24 is counted as one sign bit. Two different signs could be meant:

- (S1) the *chart sign*: the inequality `M(W) ≤ 0` for the tower term as defined;
- (S2) the *coupling sign* `ε ∈ {±1}` with which the tower term enters the mass,
  `m = m_0 + ε·U·Σ_k w_k (f(x_k) − f(1))` (equivalently the overall sign of `f`, equivalently the
  sign of the subtraction).

**Hypotheses and pass/fail criteria.**

- **H1 (S1 is derived).** From `w_k > 0`, `x_k ∈ (0,1]` and `f` increasing on `(0,1]`,
  `M(W) ≤ 0`, with equality iff every `x_k` with `w_k > 0` equals 1. *Pass* if a proof uses no
  premise beyond those three facts and the definitions. *Fail* if any named choice is needed.
- **H2 (S1 does not use the q-orientation bit).** `f` is increasing on `[0,1]` for every real
  `q > 0`, not only for `h > 0`. *Pass* if proved from the power-series coefficients
  `(−1)^{n+1}/(n [n]_q)` (bar-invariant, `prop:mtower-verma-origin`). *Fail* if `q > 1` is needed.
- **H3 (S2 is not derived from the listed premises).** Every premise of the mass tower other than
  items 7 and 9 of `rem:mtower-assumed-principles` (items 1–6, 8, 10, 11; `P_f`; piece-locality;
  N13, N18, N20) is preserved by the involution `ι: f ↦ −f`. *Pass* (that is, a no-go) if each is
  checked closed under `ι`; then no derivation of `ε` from them exists, since `ι` maps a model to a
  model with the opposite `ε`. *Fail* (that is, a derivation) if some premise is an inequality on
  `f` or on `M` that `ι` breaks.
- **H4 (one bit, not two).** The bits named "the orientation (the overall sign of `f`)",
  "the sign of the vacuum subtraction" (item 4 of the chart), the stretch principle (item 7) and the
  vacuum form (item 9) are the same `Z/2`: each is mapped to its opposite by `ι`, and only the product
  with `ε` is observable. *Pass* if every one flips under `ι` and nothing else does.

**Decision rule.** If H1–H4 all pass: N24's counted bit is S2 (the coupling sign), S1 is a theorem,
and the register row should name S2. If H3 fails: N24 is derived, and the row can be retired.

**Checks to run.** Exact symbolic checks only (`sympy`, rational `q`), as a sanity aid; the proofs
are written in §2 and do not rest on them.

## 2. Results

**Literature.** Positivity of the Markov trace on the Jones–Wenzl tower for real `q > 0`:
Wenzl \cite{wenzl1988}; the trace-preserving conditional expectation: Umegaki, Pimsner–Popa (as cited
in the chart). Additivity forces a logarithm only up to a scalar factor (Cauchy's functional
equation): any additive cost of a product is `λ · ln`, `λ ∈ ℝ`. The usual sign convention of
statistical mechanics, `F = −kT ln Z` (Gibbs; Landau–Lifshitz, *Statistical Physics* §31), is a
convention, not a theorem: it is the same unfixed `sgn λ`. No source derives the sign of a model's
energy term from its algebra alone (as the 2026-12-07 rewording note also found).

**H1: pass (S1 is a theorem).** For real `q > 0`, `[J+1]_q > 0`, so `ω̂_k` is a positive state and
Cauchy–Schwarz over the channels gives `x_k ∈ (0,1]` (chart, item 2). `w_k = [k+1]_q/[2]_q^k > 0`.
By H2, `f` is strictly increasing on `[0,1]`, so `f(x_k) − f(1) ≤ 0`, with equality iff `x_k = 1`.
The sum converges absolutely (`Σ w_k = [2]_q²`, each bracket bounded by `f(1)`), so
`M(W) ≤ 0`, with equality iff `x_k = 1` for every `k`. No named choice beyond the *definition* of `M`
(which contains `f` with its sign) is used. The order step is already in Lean
(`QOU.MassTheory.VacuumFormSign.tower_nonpos`, `sum_neg_of`); the monotonicity of `f` is not.

**H2: pass (S1 does not use `q > 1`).** By `prop:mtower-verma-origin`,
`f(x) = Σ_{n≥1} (−1)^{n+1} xⁿ / (n [n]_q)`, with bar-invariant coefficients, radius
`max(q, q⁻¹) ≥ 1`. For `q > 0`, `[n+1]_q − [n]_q ≥ 1` (pair the terms `q^j + q^{−j}`, increasing in
`j ≥ 0`), so `x^{n−1}/[n]_q` decreases strictly to 0 on `[0,1]`, and Leibniz's bound gives
`f'(x) = Σ (−x)^{n−1}/[n]_q ≥ 1 − x/[2]_q ≥ 1 − 1/[2]_q ≥ 1/2 > 0` (as `[2]_q = q + q⁻¹ ≥ 2`).
For `q > 1` the product form also gives `f'(x) = h Σ_m K_m/(1 + x K_m) > 0` directly. So the chart
sign holds at `q` and at `q⁻¹` alike: **N24 is not the `q`-orientation bit of N5**, contrary to the
grouping "(N5, N24)" in `2026-12-13-n18-n20-extensivity-and-gentile-totality.md` (sign-bit
paragraph). Exact rational checks: [`computations/probes/n24-sign-check.py`](../../computations/probes/n24-sign-check.py) (q ∈ {1/3, 1/2, 9/10, 1, 11/10, 2, 3, 7}).

**H3: pass (no-go: S2 is not derived).** Let `ι: f ↦ −f`. It fixes `w_k`, `x_k`, `R̂_k`, `E_Z`,
`U` and every channel, and sends `M ↦ −M`, `B ↦ −B`. Premise by premise:

| Premise | Form | Closed under `ι`? |
|---|---|---|
| N18 extensivity (items 2, 3, 4; absorbs N17) | additivity: linear in the cost | yes; it fixes `f = λ·ln(slot product)` only up to `λ` |
| `P_f` bar covariance | coefficients invariant under `q ↦ q⁻¹`: linear | yes |
| N20 / item 5 totality | `t`-adic convergence of the series (a ring condition, closed under negation); real view: slot product `> 0`, and `P > 0 ⇔ 1/P > 0` | yes |
| item 11 Molien measure | fixes the cable weights inside the product | yes (untouched) |
| N13, item 1 (`w_k`), item 8 (`E_Z`), item 10 (`x_k = 1/R̂_k`) | not about `f`'s sign | yes (untouched) |
| item 6 (`U > 0`) | the unit; `|λ|` is absorbed here | yes (untouched) |
| unit law (`unknot_mass_zero`) | `M(vacuum) = 0`: linear | yes |

Every premise is an equation linear in the cost or a condition on `x_k`, `w_k` and `U`; none is an
inequality on `f` or `M`. So `ι` maps every model of them to a model with the opposite binding,
and **`sgn λ` is independent of them**. This also settles the 2026-12-12 lead "N24 positivity":
Markov positivity gives `w_k > 0` and `x_k ≤ 1`, hence S1, but it cannot reach `λ`.

**H4: pass (one bit).** Under `ι`: "the overall sign of `f`" flips; "the sign of the vacuum
subtraction" flips (`(−f)(x) − (−f)(1) = f(1) − f(x)`); the stretch principle (item 7) flips
(binding ↔ excess `R̂`); the vacuum form (item 9) flips. Nothing else does. These are four names of
the single `Z/2` `sgn λ`. The chart's closing sentence "Chosen: the orientation (the overall sign of
`f`) and the sign of the vacuum subtraction" lists it twice.

## 3. Verdict

- **S1, the chart sign `M(W) ≤ 0`, is derived** (for every real `q > 0`), given `f` as written.
- **The counted bit is S2:** the sign `λ = ±1` with which the logarithm of the slot product enters
  the mass (extensivity fixes the cost as `λ · ln`; `|λ|` is the unit `U`; `sgn λ` is free). In words:
  *the slot cost is `+ln Z`, not the free energy `−ln Z`*; equivalently, the tower term enters the
  mass with `+`; equivalently, the vacuum is the maximum of the tower term.
- N24 stays one named choice (the count does not change). It is not the `q`-orientation bit.
  It keeps its observation tie (owner ruling 2026-12-11: the deuteron exists).

**Proposed follow-ups (each needs the owner's card; none applied here).**
1. Reword N24 to name S2 (`sgn λ`) and say S1 is a theorem.
2. Merge the double listing in the chart's "Chosen:" sentence into one bit.
3. Lean: `f` strictly increasing on `[0,1]` for `q > 0` (from the coefficient series), and the
   no-go as an involution lemma on the premise set.
