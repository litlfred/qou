import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount.ClassicalB3NonposOfProduct

/-!
# The classical part of the ruled log binding law is a merge count

Brief C2 of the compute-accuracy epic (`qou-myts`), towards the open kernel `qou-brng`.
Audit: `docs/audits/2026-11-27-classical-log-binding-cycle-count.md`; probe:
`computations/probes/classical_log_binding_cycle_count/classical_log_binding_cycle_count_probe.py`.

## Setting

The ruled binding law is `B = E₀ · log (tr_free / tr_atom)` (`QOU.Nuclear.LogFormUniqueness`).
At `q = 1` the convention-D Markov trace of a braid word is the normalised trace of the
underlying permutation `σ` on `(ℂ²)^{⊗n}`, namely `2^{c(σ)} / 2^n`, with `c = orbitCount`
(`MathlibExt.TensorTraceCharacter.trace_permMatrixOf_two`; the Hecke-to-`ℂSₙ` specialisation is
Schur–Weyl at `q = 1`, the same step 1 `ClassicalTraceFloor` uses). `ClassicalTraceFloor`
evaluated the retired **linear** difference `tr_free − tr_atom` on that trace. This file
evaluates the **ruled log** law on it. That was planned as "S2" in
`docs/audits/2026-09-07-route-c-step3-and-kz-level-plans.md` §2 and never formalised.

## What is proved

1. `classicalLogBinding_eq` — `B_cl = E₀ · log 2 · (c(σ_free) − c(σ_atom))`. The classical
   log binding is `E₀ log 2` times a whole number: the number of closure components the bonds
   merge.
2. `classicalLogBinding_of_trivial_free` — when the free word is classically trivial
   (`σ_free = 1`, as for the γγ nucleon `V³`), `B_cl = E₀ · log 2 · orbitDefect σ_atom`, where
   `orbitDefect = n − c` is the transposition (Cayley) length.
3. `orbitDefect_le_card_sub_one`, `classicalLogBinding_le_ceiling` — at most `n − 1` merges, so
   on `n = k·A` strands `B_cl ≤ E₀ · log 2 · (k A − 1) < A · E₀ · log (2^k)`; for three strands
   per nucleon the per-nucleon ceiling is `E₀ · log 8`. `ceiling_attained` shows the bound is
   reached exactly by a one-component closure.
4. `orbitDefect_mul_le` — the Cayley length is subadditive. Hence
   `classicalB3_nonpos_of_product`: if the three-nucleon atom permutation is the product of the
   three pair-bond permutations (on classically trivial nucleons), then the classical connected
   three-body term `b₃ = B₁₂₃ − B₁₂ − B₁₃ − B₂₃` is `≤ 0`. A positive classical `b₃` needs an
   atom permutation that is not a product of its pair bonds.
5. `classicalB3_quantised` — whatever the words, the classical `b₃` is `E₀ log 2` times an
   integer.
6. Concrete words (`decide`): the γγ nucleon `V³ = (σ₀σ₁⁻¹)³` is classically the identity; on
   the six-strand deuteron the selected bond `V(2)³` merges **zero** components, while the
   single vertex `V(1)` merges **two**. This is the structural reason the selected γγ deuteron
   binds by keV: its whole binding is a `q`-deformation correction. Every vertex is a 3-cycle,
   so every pure-junction bond is an even permutation and merges an even number of components
   (`merges_even_of_sign_one`, `vertex_sign`).

## What is NOT claimed

Nothing here is evaluated at `q₀`, and nothing is compared with data. The ceiling is a
statement about the `q = 1` part of the trace only; the probe measures how far the `q₀` trace
departs from it. No empirical number enters any statement.

## Base ring (§7c)

Per-theorem strangler (shard S1-nuclear): the permutation counting (items 3–4 combinatorics,
item 6) is in `QOU.Core.ClassicalLogBindingCycleCount` (same namespace). This file keeps the log
law on the `q = 1` traces.

Permutation statements are over a generic `[Fintype α] [DecidableEq α]`. The log statements
are over `ℝ` because `Real.log` is archimedean; they use no ordering beyond that and no
anchor.

The earlier steps of this file are a chain of modules under `ClassicalLogBindingCycleCount/`, one
archimedean step each (issue #12834).

Archimedean step: T1 selected_deuteron_classical_binding_zero
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

variable {α : Type*} [Fintype α] [DecidableEq α]
/-- **6d. So the selected deuteron's classical log binding is exactly zero**: its binding at
`q₀` is entirely a `q`-deformation effect. -/
theorem selected_deuteron_classical_binding_zero (E₀ : ℝ) :
    classicalLogBinding E₀ 1 ((vertex 2 (by omega) : Perm (Fin 6)) ^ 3 * freeDeuteron) = 0 := by
  rw [classicalLogBinding_of_trivial_free, selected_bond_merges_none]
  simp

end QOU.MassTheory.ClassicalLogBindingCycleCount
