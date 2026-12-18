# Hypercharge classes: can `SecondCrossingInvariant` and `HyperchargeInputs` have instances? (2026-12-14)

Thread "Choose an attack to close the open tables", option S-A / E-B. Owner card 2026-12-14 13:41Z: "One item from each, in parallel". Analysis only; no math PR without an owner card.

## Preregistration (written before any Lean is compiled)

Scope (a): a failed claim constrains the route and excludes nothing.

### Literature first

- Hypercharge as the abelian generator commuting with `SU(3) × SU(2)` inside `SU(5)` on `Λ(5)`: Georgi–Glashow 1974; Baez–Huerta, "The algebra of grand unified theories" (2010), §3.
- Charge quantisation from anomaly freedom plus one neutral lepton: Geng–Marshak 1989; Babu–Mohapatra 1989; Foot–Joshi–Lew–Volkas 1990 (already cited in `QuarkHyperchargeFromDeterminant.lean`).
- Milnor triple linking `μ̄₁₂₃` (Milnor 1954), the intended second invariant of `SecondCrossingInvariant.lean`.

### What the classes say (read from main at 8e94c409b)

- `SecondCrossingInvariant S Q I3 w` (`QOU/StandardModel/SecondCrossingInvariant.lean`): there are `B : S → ℤ` constant along morphisms and `a b : ℤ`, `b ≠ 0`, with `I3 = w/2`, `Q = I3 + (a·w + b·B)/2`, and `a·w + b·B` not a function of `w`.
- `HyperchargeInputs yV yW h` (`QOU/StandardModel/QuarkHyperchargeFromDeterminant.lean`): `2 yV + 3 yW = 0`, `2 h = 1`, and one member of the lepton doublet is neutral.

### Claims

| # | Claim | Expected | Kind |
|---|---|---|---|
| C1 | Any witness is fixed by the data: `b·B = 2Q − (1 + a)·w` pointwise. Hence `a·w + b·B = 2Q − w`, and the non-factoring clause holds iff `Q` does not factor through `w`. The class identifies no `B` beyond `Q` and `w`. | holds | Lean, any groupoid |
| C2 | If `Q = I3` pointwise (the Coulomb reading `Q = w/2` together with `I3 = w/2`), the class has no instance. | holds (corollary of C1: `2Q − w = 0` is a function of `w`) | Lean |
| C3 | If `S` has a state with `2Q ∉ ℤ` (the up quark, `Q = 2/3`), the class has no instance on `S`, because `2Q − (1 + a)·w = b·B` must be an integer. So the class can only live on states of integer or half-integer charge, which excludes single quarks. | holds | Lean |
| C4 | `HyperchargeInputs ℚ (1/2) (−1/3) (1/2)` is an instance (non-vacuity), and with the convention `Qℓ = −1` it is the only one over any field of characteristic zero. This is non-vacuity, not a derivation: the neutral-lepton premise stays the one input that fixes the scale (`neutral_lepton_iff_neutral_vLine`). | holds | Lean |

### What each outcome means

- C1 to C3 hold: `SecondCrossingInvariant` cannot be the home of the hypercharge. Its only content is "charge is not a function of writhe", and its integrality clause excludes quark states. The hypercharge rows are then carried by the determinant route (`QuarkHyperchargeFromDeterminant`), whose one premise is the neutral lepton. The owner decides on a card whether to retire the class to fsh-guts or restate it; nothing is retired without that card.
- C1 fails: the class has more content than read here; report what.
- C4 fails: the determinant route has a gap; report it.

No measured value enters any claim. No probe is run; the claims are Lean statements.

## Results

All four claims hold as preregistered. Lean: `QOU/StandardModel/HyperchargeClassInstances.lean`, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound` only, compiled with `scripts/lean-direct-cone.sh` (exit 0). `scripts/strangler-ratchet-diff.py`: clean (13 ratchets). Over any commutative ring except where the class itself is stated over `ℚ`.

| # | Outcome | Lean |
|---|---|---|
| C1 | Holds. Every witness has `a·w + b·B = 2Q − w`, so the non-factoring clause is equivalent to `Q` not factoring through `w`. Conversely, `I3 = w/2`, `2Q − w` an integer invariant, and `Q` not a function of `w` give an instance with `a = 0`, `b = 1`. | `witness_eq`, `not_factor_Q`, `of_charge` |
| C2 | Holds. `Q = I3` pointwise excludes every instance; with `I3 = w/2` this is the Coulomb reading `Q = w/2`. | `not_of_Q_eq_I3` |
| C3 | Holds. A state with `2Q ∉ ℤ`, in particular an up quark with `Q = 2/3`, excludes every instance. | `not_of_nonintegral`, `not_of_up_quark` |
| C4 | Holds. `HyperchargeInputs ℚ (1/2) (−1/3) (1/2)` is an instance, and over any commutative ring the convention `Qℓ = −1` forces `2 yV = 1`, `3 yW = −1`, `2 h = 1`. | `hyperchargeInputs_rat`, `hyperchargeInputs_unique` |

## What this changes

- `SecondCrossingInvariant` is not where the hypercharge can be derived. Its content is exactly "the charge is not a function of the writhe", the witness `B` is forced to be `(2Q − (1 + a)w)/b`, and nothing in the class points at `μ̄₁₂₃`. Its integrality clause also excludes single quarks. A label count or `μ̄₁₂₃` would be an instance only by being equal to `2Q − w` on the states in question.
- The derivation of the hypercharge lives in the determinant route: the abelian charge preserving `Λ⁵(V ⊕ W*) ≅ 𝟙` is fixed up to scale by the two volume forms (N34 and `Λ²V ≅ 𝟙`), and the scale by one neutral lepton, equivalently one neutral line of `V`. That premise is now the only input of the hypercharge rows, and it is satisfiable (C4).
- Proposed, for an owner card: (a) restate eightfold item 2 and the SM ledger's hypercharge row as "derived up to the neutral-lepton premise", pointing at `QuarkHyperchargeFromDeterminant`; (b) retire `SecondCrossingInvariant` to fsh-guts, or keep it with a docstring that names C1 to C3. Nothing is changed in the paper until the owner chooses.
