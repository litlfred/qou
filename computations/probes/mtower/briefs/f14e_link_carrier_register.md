# F14e: Lean carrier types for links — pre-registration

Committed before the Lean. Sibling F14, 2026-12-01. Owner: *"Mark now, build later"* (classical results,
owner-rulings #10720), relayed by the lead. Formalise first (#10604).

## Reuse survey (done before this file)

`grep` over `folio/quantum-observable-universe/lean/QOU`:
- `BraidGroup`: only ad hoc B₃ presentations.
  - `QOU/Observations/ConnectorVol41Chain.lean`: `PresentedGroup braidRel` on two generators.
  - `QOU/StandardModel/PathIntegrals.lean`: a `BraidGroupB3` record.
- `MarkovTrace`: a Hecke-side structure (`PathIntegrals.lean`, `MTower/Links12.lean`, `MTower/CableTrap.lean`). There is no braid closure and no
  Markov moves.
- Mathlib has no braid groups (only braided monoidal categories).

So a general `B_n` and its closure are new. Nothing existing is changed. The B₃ files can later be bridged by
a hom; that is not in scope here.

## Module `QOU/BraidsAndKnots/LinkCarrier.lean` (namespace `QOU.LinkCarrier`)

1. `Braid m`: the Artin braid group on m + 1 strands, as `PresentedGroup` on generators `Fin m`, with
   - σᵢσⱼσᵢ = σⱼσᵢσⱼ for j = i + 1;
   - σᵢσⱼ = σⱼσᵢ for |i − j| ≥ 2.
2. `stab m : Braid m →* Braid (m+1)`: the strand-adding inclusion σᵢ ↦ σᵢ.
3. `writhe m : Braid m →* Multiplicative ℤ`: the exponent sum. Proved:
   - writhe ∘ stab = writhe;
   - writhe σᵢ = 1;
   - writhe is a class function.
4. `AnyBraid := Σ m, Braid m`, the "⊕_n B_n" carrier.
   `MarkovStep`: conjugation ⟨m, g b g⁻¹⟩ ~ ⟨m, b⟩ and stabilisation ⟨m+1, stab b · σ_m^{±1}⟩ ~ ⟨m, b⟩.
   `MarkovEquiv := EqvGen MarkovStep`; `BraidClosure := Quot MarkovStep`, the closure as a quotient.
5. Minimal link type: `structure LinkModel` with a `carrier` type and `close : AnyBraid → carrier` (the closure
   map). No geometry. Defined as Props, NOT axioms, both Lean-pending:
   - `MarkovTheorem M`: ∀ a b, M.close a = M.close b ↔ MarkovEquiv a b.
   - `AlexanderTheorem M`: Function.Surjective M.close.
6. Proved:
   - Easy direction. For any Markov trace (a conjugation-invariant `tr : ∀ m, Braid m → R` with
     tr(stab b · σ) = z₊ tr b and tr(stab b · σ⁻¹) = z₋ tr b), and units λ, μ with λ z₊ μ = 1 = λ⁻¹ z₋ μ, the
     normalised invariant V(b) = λ^{writhe b} μ^m tr b satisfies MarkovEquiv a b → V a = V b. So V descends to
     `BraidClosure`.
   - `closure_equiv`: MarkovTheorem M ∧ AlexanderTheorem M → BraidClosure ≃ M.carrier. This is conditional, not an axiom.
7. No `sorry`, no new `axiom`. The two hard theorems appear only as `Prop` definitions with these exact statements.
