# Preregistration: bounded observers and the colimit duality

Date: 2026-12-07. Committed before any Lean below is written or run.
Owner (voice-typed, corrected): "So the [colimit] idea plus the boundedness of calculation needed
for a resolution of an observation allows for that duality ... as well as [a] more consistent
notion of the universe from [different persons'] perspectives".

Reading. Observables form the colimit A = colim_N A_N of the tower of bounded-resolution algebras
(`MathlibExt/AlgebraTowerColimit.lean`; the brane-tower colimit of `lifting-and-descent`).
States are the dual side: a functional on A is the same as a compatible family of functionals on
the levels, so the state space is a LIMIT. An observer with bounded computation resolves only a
finite level; the colimit is what all of them assemble, with no background assumed.

## Literature first
- Universal property of a direct limit of modules: Mathlib `DirectLimit.Module.lift`, `hom_ext`.
- Duality dual-of-colimit = limit-of-duals: standard (e.g. Bourbaki, Algebra II §6).
- Markov trace as a compatible family on the TL tower: Jones 1983; corpus
  `HeckeTemperleyLieb/TemperleyLiebMarkovNondegenerate.lean` (`MarkovTower`),
  instance `HeckeTemperleyLieb/TLSpinChainMarkovTrace.lean` (`spinMarkovTower`).
- Corpus observer material: `information-theory/graded-observational-completeness.md`
  (observational accuracy tower), `information-theory/bounded-width-trace-cost.md`,
  two-observer parallelogram (`quantum-observable-universes/observation.md`).

## Hypotheses (PASS = sorry-free theorem, standard axioms, generic commutative ring)
H6 (duality). Linear maps Lim → M are in bijection with compatible families (φ_n : A_n → M,
   φ_{n+1} ∘ f_n = φ_n): an equivalence `(Lim →ₗ M) ≃ CompatibleFamily`.
H7 (observers agree). For a compatible family and i ≤ j, φ_j ∘ (A_i → A_j) = φ_i: two observers at
   different resolutions see the same restriction of one global state.
H8 (bounded resolution suffices). Every observable of A is resolved at a finite level, and its
   value under a global state is computed there (from `exists_ofₐ`).
H9 (the Markov trace is a global state). A `MarkovTower` on the TL tower defines a linear
   functional on the colimit that is tracial, Φ(xy) = Φ(yx).

## Out of scope (conjecture)
That A here is the corpus Frobenius–Hopf aether; any metric; physical reading of "observer".

## Results (added after the run; hypotheses unchanged)
All lean-direct (v4.24.0), `#print axioms` = [propext, Classical.choice, Quot.sound], no `sorry`;
`strangler-ratchet-diff.py`: clean on all 11 ratchets.

| H | Verdict | Lean |
|---|---|---|
| H6 | PASS | `MathlibExt/TowerColimitStates.lean`: `AlgebraTowerColimit.stateEquiv` |
| H7 | PASS | `CompatibleFamily.apply_inclLE` |
| H8 | PASS | `exists_level_eval`, `stateEquiv_symm_apply_of` |
| H9 | PASS | `HeckeTemperleyLieb/MarkovColimitState.lean`: `MarkovTower.markovState`, `markovState_comm`, `markovState_one` |
