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
