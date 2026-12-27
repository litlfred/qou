# Preregistration: the scored `Q_β` cell on other weak-vertex words (bean `qou-sbgk`)

Date 2026-12-26. Written before `neutron_weak_vertex_probe.py` exists.

## Why

Bean `qou-sbgk` quotes four `q = 1` values of the scored cell `R = Q_β/m_e`: `T(3,5)V³ → 0`,
`e⁻V³ → 1/4`, the `W*` loop `→ 3/4`, nucleon ⊔ electron `→ 3/32`. They came from a batch PR
that closed without merging. No definition of the functional on more than three strands and no
definition of `e⁻V³` or the `W*` loop is on `main`. So this probe recomputes only what `main`
defines, and states its own extension before running.

## Functional (fixed now)

* `main` defines the cell on three strands (`QOU/Nuclear/FlavourWeightSplit.lean`,
  `QBetaErrorBudget.lean`). `ε_p(X) = q·tr_{W_p}(X)/[2]³` and `ε_n(X) = q⁻¹·tr_{W_n}(X)/[2]³`,
  `ε_flavour = ε_n − ε_p`, and `R(q) = E₀/m_e · (−ε_flavour)` with
  `E₀/m_e = 1/(q(q−1)) / (1 − (1 − q⁻¹)²)`.
* The braid generators act by the Jimbo `Ř` on `(C²)^{⊗N}`: `q` on `|00⟩, |11⟩`, and
  `[[0, 1], [1, q − q⁻¹]]` on `span(|01⟩, |10⟩)`. This restricts to the corpus matrices
  `A₁, A₂` on the weight spaces.
* **Extension to N strands (my choice, stated now).** It is the convention-D quantum trace
  `Tr(K^{⊗N} · X)/[2]^N`, split by the `T³` weight of the nucleon strands 1–3 (proton
  `(2,1)`, neutron `(1,2)`), with any spectator strands traced with their own `K`. On three
  strands this is `main`'s functional.

## Words and predictions

* **P0 (control).** `V³ = (σ₁σ₂⁻¹)³`. `ε_flavour` equals `main`'s closed form `fV3` exactly,
  and `R(1) = 3/4` (`rClosed_one`).
* **P1.** `T(3,5)·V³`, with `T(3,5) = (σ₁σ₂)⁵`. At `q = 1` the word is a 3-cycle with no fixed
  basis vector on either weight space, so the counting term is 0. I predict `R(1) = 0` and
  record the value either way: a first-order difference `tr_{W_n} − tr_{W_p}` could add to it.
* **P2.** Nucleon ⊔ electron: `V³ ⊗ 1` on four strands, electron spectator. The spectator
  trace gives `[2]`, which cancels one `[2]` of the normalisation, so `R` is identical to `V³`
  and `R(1) = 3/4`. The bean's `3/32` must then come from a different functional. It will not
  be reproduced here, and no functional is chosen to reach it.
* **P3.** Every value computed is `≤ 3/4` at `q = 1`, consistent with
  `QOU.Nuclear.WeakVertexCountingBound`.
* **Not computed.** `e⁻V³` and the `W*` loop, because `main` has no definition of either
  object. They stay open in the bean.

## Rules

Exact `sympy` rational functions in `q`; no floats, no measured value. Nothing is wired. No
second functional is tried after seeing the results.
