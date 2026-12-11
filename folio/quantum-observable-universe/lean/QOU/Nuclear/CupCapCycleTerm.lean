/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

/-!
# The cup–cap cycle term: the ring identities behind it

Pure algebra over a commutative ring `R` with `q * qi = 1` and loop value `d = q + qi`
(Mathlib only, no `ℝ`, no empirical input).

Owner ruling 2026-12-07: the bond between two nucleons is the Temperley–Lieb cup–cap `e = q − σ`,
so `σ = q − e`, `σ⁻¹ = qi − e`, `e² = d e`, and the Markov trace gives `τ(e) = 1/d`,
`τ(e₁e₂) = τ(e₂e₁) = 1/d²`. The exact diagram computation is in
`computations/probes/cupcap_cycle_term/cycle_term.py`; the audit is
`docs/audits/2026-12-11-cupcap-cycle-term.md`.

Human-readable statements:

* `bare_context_trace`: closing every strand except the middle nucleon's three turns the triangle (K3)
  bond word into `d⁻² · Y` with `Y = e₁ + e₂ − q e₂e₁ − qi e₁e₂` (over transport). Its trace is
  `τ(Y) = 1/d`, so a bare middle cell gives back the tree law `d⁻³`: three bonds, three `ln[2]_q`.
* `hopf_closure`: the closure of `σ²` on two strands (the Hopf link) has bracket
  `q² d² + (qi − q) d = d q (q² + qi²)`.
* `k4_bare_factor`: the ⁴He "D+D pairing a" route with bare cells gives `τ · d⁶ = (q² + 1)(q⁴ + 1)`,
  which is `q²` times the Hopf bracket. The strand graph of that route has a 4-cycle; the cycle closes
  into a Hopf link, and that link, not a loop count, is the bare cycle term.
-/

set_option autoImplicit false

namespace QOU.Nuclear.CupCapCycleTerm

variable {R : Type*} [CommRing R]

/-- **A bare middle cell gives the tree law.** If `τ(e) · d = 1` and `τ(e₁e₂) · d² = 1`, the context
element `Y = e₁ + e₂ − q e₂e₁ − qi e₁e₂` has `τ(Y) · d = 1`. -/
theorem bare_context_trace (q qi te tee : R) (he : te * (q + qi) = 1)
    (hee : tee * (q + qi) * (q + qi) = 1) :
    (te + te - q * tee - qi * tee) * (q + qi) = 1 := by
  linear_combination 2 * he - hee

/-- **The Hopf bracket.** `σ² = q² + (qi − q) e`, and closing gives
`q² d² + (qi − q) d = d q (q² + qi²)`. -/
theorem hopf_closure (q qi : R) (hq : q * qi = 1) :
    q ^ 2 * (q + qi) ^ 2 + (qi - q) * (q + qi) = (q + qi) * q * (q ^ 2 + qi ^ 2) := by
  linear_combination (q + qi) * (q - qi) * hq

/-- **The ⁴He bare route is a Hopf link.** `(q² + 1)(q⁴ + 1) = q² · d q (q² + qi²)`. -/
theorem k4_bare_factor (q qi : R) (hq : q * qi = 1) :
    (q ^ 2 + 1) * (q ^ 4 + 1) = q ^ 2 * ((q + qi) * q * (q ^ 2 + qi ^ 2)) := by
  linear_combination
    (-(q ^ 2 * (q * qi + 1) + q ^ 4 + q ^ 2 * qi ^ 2 + q * qi + 1)) * hq

end QOU.Nuclear.CupCapCycleTerm
