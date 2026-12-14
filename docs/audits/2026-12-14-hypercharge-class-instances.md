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

(Filled in after the Lean compiles.)
