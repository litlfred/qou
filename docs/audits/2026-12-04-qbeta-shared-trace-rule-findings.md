# Q_β: no shared trace on `H₃` closes both gaps (findings)

Date 2026-12-04. Issue #11183. Preregistration:
[`2026-12-04-qbeta-shared-trace-rule-preregistration.md`](2026-12-04-qbeta-shared-trace-rule-preregistration.md)
(commit `6e87c66ae`, pushed before computing). Probe
`computations/qbeta/qbeta_shared_trace_rule_probe.py` (8/8, proton pin, 50 digits).
Lean `QOU/Confinement/QBetaSharedTraceRule.lean`. Beans `qou-99qc`, `qou-8t9i` stay open;
issue #10846 stays open. Nothing wired; no ACCURACY.md number changes.

## 1. The two gaps are one object

The ε route and the 9-strand route both read one block-weighted trace on `H₃(q)`. Because
`χ₍₂,₁₎(σ₁σ₂σ₁) = 0`:

    τ(J) = y₃ − y₁₁₁            (ε route)
    τ_e  = q³·y₃ − q⁻³·y₁₁₁     (electron anchor, ruled unit Λ = m_e/(−ln τ_e))
    τ_e − q³·τ(J) = (q³ − q⁻³)·y₁₁₁

Neither sees `y₂₁`. On a positive trace (`y₁₁₁ ≥ 0`, `q ≥ 1`) this gives
**`τ_e ≥ q³·τ(J)`**, with equality on convention D (`y₁₁₁ = 0`). This is the ruled
formula `τ_e = q³·y_D` the C9-Λ probes already use.

## 2. Result: P1–P4 hold as preregistered

The unique `(y₃, y₁₁₁)` that meets both targets:

| pair | `y₃` | `y₂₁` | `y₁₁₁` | positive? |
|---|---|---|---|---|
| R1, order-zero `E₀` | 0.3495 | 0.5950 | **−0.5396** | no |
| R1, tower `E₀` | 0.3596 | 0.5806 | **−0.5208** | no |
| R2, order-zero `E₀` | −0.4600 | 1.4046 | **−1.3492** | no |
| R2, tower `E₀` | −0.4500 | 1.3902 | **−1.3304** | no |

Targets: `τ(J)` 0.889126 / 0.880397; `τ_e` 0.872576 (R1, Λ = 7.3365 m_e) /
0.357431 (R2, Λ = 0.97199 m_e). In every pair `τ_e < q³·τ(J)` (`q³ = 1.36757`), so the
needed values violate the inequality of §1 (**P1**).

Each gap alone does have a positive solution with `y₁₁₁ = 0` (**P2**): the ε gap needs
`y₃ = 0.889`, the electron gap needs `y₃ = 0.638` (R1) or `0.261` (R2). The convention-D
trace has `y₃ = 0.5054`. The two gaps pull `y₃` in **opposite directions under R2** and to
**different values under R1**, so one trace cannot serve both.

**P3** is the Lean statement. **P4**: `h[2]/2 = sinh(2 ln q)`, so the ε route is
`Q_β = sinh(x)·τ(J)·E₀` and R1 is `Q_β = x·Λ`, `x = 2 ln q`. With one temperature the
routes differ by `sinh(x)/x = 1.00727`. The needed common factor on `E₀` is 0.88913
(ε) against 0.89559 (R1).

This is a scope-(b) exclusion inside Rule S, with positivity of the trace as the invariant.

## 3. Lean

`QOU/Confinement/QBetaSharedTraceRule.lean`:

* `braid_rel`, `hecke_rel_S1`, `hecke_rel_S2`, `chi21_w0_eq_zero`: the 2-dimensional
  representation and `χ₍₂,₁₎(σ₁σ₂σ₁) = 0` (field).
* `tauE_sub_tauJ`: the identity of §1 (commutative ring).
* `tauE_ge_tauJ`, `shared_trace_needs_negative_sign_block`: the inequality and the joint
  exclusion (ordered field, `1 ≤ q`).

No measured value enters any statement. Verified lean-direct (`scripts/lean-verify.sh`, `-DautoImplicit=false`): exit 0, sorry-free; `#print axioms` = propext, Classical.choice, Quot.sound.

## 4. What this means for the missing rule

* **The missing rule is not a choice of trace on `H₃` shared by both routes.** Rule S is the
  corpus's current practice (both use `tr_D`), so the exclusion is about the corpus as it
  stands, not about a straw man.
* What is left, each of which needs its own stated reason (none is proposed here):
  1. a rule on the energy scale (`E₀` or Λ) rather than on the trace; with one temperature
     the routes already disagree by `sinh(x)/x`, about 0.73 %;
  2. a rule on the release form (R1 vs R2 or another), which rounds 6–11 have not found;
  3. different functionals for decay and for the electron anchor. That is two rules, not
     one, and would need a reason why the decay channel and the electron sector are read
     by different states of one algebra.
* The 8G backup (R1, −0.12 %) and the ruled unit (−63.10 %) are unchanged.

## 5. Literature

See preregistration §3. Correction to it: the section numbers given there for
Goodman–de la Harpe–Jones 1989 (§2.2) and Bratteli–Robinson II (5.3.4) were written from
memory; neither book is in `library/`, so they are unverified. The held source for the
weight-vector description of traces is Wenzl 1988 §1 (`library/wenzl1988`, p. 5: a trace on
a finite-dimensional C*-algebra is determined by its weight vector), and its p. 3 for the
classification of positive Markov traces. No source found that lets one algebra carry two
different states for two observables of one process without a stated physical reason.
