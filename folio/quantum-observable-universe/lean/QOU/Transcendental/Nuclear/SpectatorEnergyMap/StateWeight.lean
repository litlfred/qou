import QOU.Transcendental.Nuclear.SpectatorEnergyMap.DictionaryUnit
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 9 of 10: `state_weight`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 state_weight
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-! ## S is not an extra axiom (owner: "should follow from QOU, no hidden symmetry axioms")

S follows from two things the corpus already has:
* **the trace is multiplicative on disjoint strand sets** (`markov-axioms-primitive`, derived
  there from the Markov axioms): for the convention-D quantum trace this is `trace_kron` below,
  since `K^{⊗(n+m)} = K^{⊗n} ⊗ K^{⊗m}` (K is grouplike) and `[2]^{n+m} = [2]^n·[2]^m`;
* **energy is additive over non-interacting parts.** In the corpus's own energy reading of the
  trace (`prop:beta-eq-ln-q-dictionary`, `E = −ln y / β`) this holds outright; and in general it
  is the statement that the energy generator `H = log_q K` is primitive because `K` is grouplike.

`spectator_of_additive`: an energy map additive over products is spectator invariant. So S is a
consequence, and together with continuity it is equivalent to additivity
(`eq_log_of_spectatorInvariant`). The one assumption left is that a continuous ε → energy map
exists at all, which is the question being asked. -/

/-! ## The Gibbs reading on T³ sectors (the step named in §10)

The dictionary is stated for Wedderburn blocks λ with weight y_λ. Under Schur–Weyl a block's
`U_q(sl₂)` factor `V_λ` has a `K`-eigenbasis with weights `q^μ`, so the block's own weight is
already a sum over those states: `Tr(K|V_λ) = Σ_μ q^μ`. Each `q^μ` is a Boltzmann weight at
`β = ln q` with energy `−μ` (`state_weight`). So the `T³` sectors are the microstates the block
weight is built from, not a new reading. -/

/-- **A `K`-weight state is a Boltzmann state at `β = ln q`:** `e^{−(ln q)·(−μ)} = q^μ`. -/
theorem state_weight (q : ℝ) (hq : 0 < q) (μ : ℤ) :
    Real.exp (-Real.log q * (-(μ : ℝ))) = q ^ μ := by
  rw [show -Real.log q * (-(μ : ℝ)) = (μ : ℝ) * Real.log q by ring,
    ← Real.log_zpow, Real.exp_log (zpow_pos hq μ)]


end QOU.QBeta.SpectatorEnergyMap
