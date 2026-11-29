# Deferral of Wedderburn Semisimplicity to `SemisimpleBlockData` & Relocation of `def:frobenius-hopf-aether` to Chapter 1 (`qou-ig2d`)

**Date:** 2026-11-28 · **Bean:** `qou-ig2d` (Owner Ruling `2026-11-19`: *"Deferring Wedderburn semisimplicity past QOU to Chapter 5."*) · **Discipline:** `0 sorry`, `0` custom axioms, `[CommRing R]`, `#never-self-merge`.

## 1. Lean 4 `QuantumUniverse` → `SemisimpleBlockData` Factorisation

1. **`QOU/Core/CategoricalFoundations.lean` (+ synced chapter siblings `quantum-universes/quantum-universe.lean` & `quantum-observable-universes/quantum-observable-universe.lean`):**
   - Excised the 10 finite global Wedderburn fields (`blocks`, `blocksFintype`, `centralIdem`, `centralIdem_idem`, `centralIdem_orthogonal`, `centralIdem_complete`, `frobWeight`, `frobWeight_isUnit`, `dimQ`, `dimQ_isUnit`) from `QuantumUniverse` and `TwistedQuantumUniverse` so that infinite Peter–Weyl coordinate algebras ($\mathcal{O}(\mathrm{SU}(2))$, $\mathcal{O}_q(\mathrm{SU}(2))$) and nilpotent jet thickenings ($R[x]/(x^n)$) inhabit the 3-axiom `QuantumUniverse` / `QuantumObservableUniverse` structures directly.
   - Factored those exact 10 fields into `structure SemisimpleBlockData {R : Type w} [CommRing R] (U : QuantumUniverse.{u, v, w} R)` (and `TwistedSemisimpleBlockData` + `SemisimpleBlockData.toTwisted`).
2. **Concrete Witnesses (`TrivialWitness.lean`, `Z2Witness.lean`, `QFaithfulObservableUniverseWitness.lean`):**
   - Updated `trivialQU`, `z2QOU`, and `qFaithfulQOU` (`0 sorry`) to inhabit the 3-axiom `QuantumUniverse` / `QuantumObservableUniverse` structures cleanly, and proved companion `SemisimpleBlockData` instances (`trivialSemisimpleBlockData`, `z2SemisimpleBlockData`, `qFaithfulSemisimpleBlockData`).
3. **Grothendieck Group, Chern Character, & Cyclotomic Base Ring (`GrothendieckChern.lean`, `QGenericBase.lean`, `QGenericBaseReal.lean`):**
   - Updated `QOU.GrothendieckChern` (`K0`, `blockClass`, `HH0`, `chernCharacter`, `evDimQ`, `dimQK0`, `rank`, `dimQK0_eq_evDimQ_chernCharacter`) to take `(W : SemisimpleBlockData U)` over generic `[CommRing R]`.
   - Added sorry-free positivity/invertibility theorems `qBracketSum_real_pos`, `qBracketSum_real_ne_zero`, and `qBracketSum_real_isUnit` in `QGenericBaseReal.lean` (`0 < q` in `ℝ`, `0 < n`), certifying automatic Dipper–James / Wenzl semisimplicity at every positive real $q$.

## 2. Chapter 1 & Chapter 2 Manuscript Updates

1. **Relocated `frobenius-hopf-substrate.{md,ts,lean,qa.json,jsonld}` (`def:frobenius-hopf-aether`) to `quantum-universes/`:**
   - Placed `"frobenius-hopf-substrate"` right before `"quantum-universe"` in `sec:quantum-universe` (`quantum-universes.ts`), breaking the former `def:quantum-universe` ↔ `def:frobenius-hopf-aether` ↔ `def:frobenius-pairing` cross-chapter 3-cycle (`def:snake-identity` → `def:frobenius-hopf-aether` → `def:quantum-universe` → `def:frobenius-pairing`).
2. **3-Axiom `def:quantum-universe` & Chapter 1 Consumers:**
   - Updated `quantum-universe.md`, `quantum-universe-axiom-motivation.md`, `quantum-universe-exists.md`, `axiom-independence.md`, `grothendieck-group-of-a-qou-remark.md`, and `chern-character.md` to state the 3 axioms (**Temporal braiding**, **Frobenius–Hopf action** + $\Omega^1(A)$, **Symmetric Frobenius**), frame $\dim_q = \mathrm{ev} \circ \mathrm{ch}$ via dualizable categorical traces unconditionally with `SemisimpleBlockData` as the split-semisimple presentation, and preserve the single glyph $\dim_q = \mathrm{tr}(\mathrm{id})$.
   - Updated `quantum-observable-universes/q-generic-ground-ring.md` (`rem:q-generic-ground-ring` in `sec:aether-parameter`) so the relocated cyclotomic generic ring $R = \mathbb{Z}[q, q^{-1}][\Phi_d(q)^{-1} : d \ge 2]$ discussion frames $[m]_q \in R^\times$ via construction-side semisimple block decompositions rather than Axiom 4.
