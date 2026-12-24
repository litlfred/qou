# Preregistration: is C1's third singular site x = q⁻² apparent? (bean qou-qbe9x)

**Date:** 2026-12-22. **Status:** preregistered; nothing has been run. This file is committed before the
probe exists. The probe may not change anything below except by a dated amendment at the end.
**Owner authority:** card R1, option A, tapped 2026-12-22 (decision record DR-1162): "one preregistered exact
probe of C1 at x = q⁻²".

## 1. What is settled, and the open question

C1 is the operator `L1 = (q²x − 1)σ² − (q−1)σ − (q−1)`, `σ: x ↦ qx`. Its leading coefficient vanishes at
`x = q⁻²`. On 2026-08-08 (`docs/audits/2026-08-08-rsz-c1-infinity-route-closed.md`) the MODULE was shown to be
singular there in a gauge-invariant sense: `deg div(det A)|_{ℂ*} = −1` while a gauge changes it by degree 0.

The bean leaves open the finer, classical question: **is the site apparent**, i.e. do all local solutions stay
holomorphic across it, or does some solution acquire a pole? A module can be non-normalisable at a point and
still have only holomorphic solutions there (the Casoratian then vanishes there), so the two questions are
independent.

## 2. Literature first

- S. A. Abramov, M. A. Barkatou, M. van Hoeij, *Apparent singularities of linear difference equations with
  polynomial coefficients*, arXiv:math/0409508: for shift operators, a zero of the leading coefficient may be
  apparent; apparent singularities are exactly those removable by a left multiple.
- C. Koutschan, Y. Zhang, *Desingularization in the q-Weyl algebra*, arXiv:1801.04160: the q-analogue
  (removing apparent factors of the leading coefficient by a left multiple); order bound, Theorem 4.8.
- J.-P. Ramis, J. Sauloy, C. Zhang, Astérisque 355 (2013): local analytic classification; `x = 0` is Fuchsian
  for C1.
- Not found: any treatment of C1 itself, or of this site, outside the corpus (searched the two papers above,
  the library, and the corpus audits for `q⁻²` with "apparent").

## 3. Objects (fixed now)

- Fuchsian exponents at `x = 0`: `t = q^λ` with `P(t) = t² + (q−1)t + (q−1) = 0`, roots `t₁, t₂`.
- Local solutions `y_i(x) = x^{λ_i} Σ_{n≥0} a_n x^n`, `a_0 = 1`,
  `a_n = a_{n−1} · t²q^{2n} / P(t qⁿ)` (from substituting into `L1`).
- On the orbit `x = q^{−k}`: `x^{λ} = t^{−k}` (the branch fixed by `σ`).
- **The obstruction functional** `ℓ(y) = y(q⁻¹) + y(q⁻²)`. Evaluating `L1 y = 0` at `x = q⁻²` gives
  `0 · y(1) = (q−1) ℓ(y)`. So a solution holomorphic near 0, continued outward, is holomorphic at `x = 1` iff
  `ℓ(y) = 0`.

## 4. Hypotheses (fixed now)

- **H1 (|q| < 1, symbolic).** `a_n/a_{n−1} → 0`, so both `y_i/x^{λ_i}` are entire, both solutions are
  holomorphic along the whole identity orbit, `ℓ ≡ 0`, and the site is **apparent** for `|q| < 1`. Checked
  exactly at `q = 1/2, 1/3` (ratio bound), and stated as a proof in the audit.
- **H2 (1 < q < 5, sample points).** At `q ∈ {11/10, 3/2, 2, 3}`, `ℓ(y₁) ≠ 0` (hence `ℓ(y₂) = conj ℓ(y₁) ≠ 0`,
  since `t₂ = t̄₁` there). So the site is **not apparent** for these `q`: each local solution at 0 has a pole at
  `x = 1`, and exactly a one-dimensional subspace is holomorphic there.
- Either outcome is reported. A result where `|S_N|` does not clear the tail bound at some `q` is reported as
  **undecided at that q**, not as support.

## 5. Method and arithmetic

- Exact arithmetic in `ℚ(√D)`, `D = (q−1)(q−5) < 0` for `1 < q < 5`, elements as pairs of `Fraction`s; `|z|²`
  is the exact norm. No floats in any decision.
- Partial sum `S_N` of `ℓ(y₁)` with `N = 60`; tail bound
  `T = |a_N| · B · Σ_{n>N} (|t|^{−1} q^{−n} + |t|^{−2} q^{−2n})`, where `|t|² = q − 1` and
  `B ≥ Π_{k>N} r_k`, `r_k ≤ 1/(1 − ε_k)`, `ε_k = s q^{−k} + q^{−2k}`, `s` a rational upper bound for `√(q−1)`,
  using `Π(1+x_k) ≤ 1/(1 − Σx_k)`. All bounds rational.
- Decision: `ℓ(y₁) ≠ 0` iff `|S_N|² > T²` (exact rational comparison).
- Probe: `computations/probes/c1_third_site_apparent_probe.py` → `c1-third-site-apparent.witness.json`.
- No measured value enters; `q₀` is not used.
