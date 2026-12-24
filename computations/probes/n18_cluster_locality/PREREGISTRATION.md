# Preregistration: does N18 follow from locality? (issue #12692)

Committed before any Lean file or check for this issue is written. Scope (a): diagnostic. Nothing is wired, and
no measured value enters any statement.

## The choice under test

N18 (register, `intro-named-choices.md`): the cost is additive over independent parts. On a link the parts are
the pieces of its canonical decomposition, so `M(A # B) = M(A) + M(B)` and `M(A ⊔ B) = M(A) + M(B)`. On a slot the
parts are its levels (the former N17).

## Inputs on main

- PR #12656, `QOU/Nuclear/BondCountExtensivity.lean`: a bond sum with bounded coordination has `0 ≤ A·α ≤ 2z`
  (`bounded_of_coordination`, `BoundedPairWeight`). These are growth bounds.
- PR #12649, `CableCut.lean` and `LocalityRenewal.lean`: the trace factorises across a cable cut
  (`cable_cut`), and an observation past radius `N` is the same law times `ρᴺ` (`observation_renewal`).
- `QOU/Core/WholeWordRatioBound.lean`: the slot value satisfies `0 ≤ f(x) ≤ f(1)` on `0 < x ≤ 1`, so the
  whole-word mass is bounded by `f(1)·[2]_q²` whatever the number of pieces.

## Route

Two pieces of a link can be pulled apart to any separation `d` without changing the link: a split union is the
same link at every separation, and a connected sum is the same knot for every length of the joining band. So:

- **P1 (derivation).** If the mass is a link invariant (ruled) and its cross term
  `K_d = M(A ⊔_d B) − M(A) − M(B)` tends to 0 as `d` grows (cluster locality, a hypothesis), then `K_d = 0` for
  every `d`: N18 holds on the link pieces. Stated over an Archimedean ordered field, with no real analysis. The
  geometric form `|K_d| ≤ C ρᵈ`, `0 ≤ ρ < 1`, is a corollary. The same statement is made for `#`.
- **P2 (whole-word no-go).** If the mass is one function `G` of a multiplicative invariant (`x(A ⊔ B) = x(A)x(B)`,
  as the cable cut gives), `G` is bounded, and `G ≠ 0` somewhere on the image, then `G` is not additive. So
  the whole-word form fails cluster locality, and the slot value must be applied per piece.
- **P3 (growth is not enough).** There is a functional with linear upper and lower bounds in the number of
  pieces, a zero unit and invariance, that is not additive. So the bond-count bounds of #12656 cannot give
  N18 by themselves.
- **P4 (slot levels).** Prediction: locality does not reach the slot-level half of N18. Levels are not pieces that
  can be pulled apart, so P1 does not apply. This half is expected to stay a choice.

## Exact check (written after this file, `check.py`)

With `Z(x) = Π_{m<M} (1 + x q^{−(2m+1)})`, `q = 11/10`, `M = 20`, `fractions.Fraction` only, the whole-word slot
value is additive on two pieces exactly when `Z(xy)·Z(1) = Z(x)·Z(y)`.

- **C1:** `Z(xy)·Z(1) > Z(x)·Z(y)` strictly, for every `x, y ∈ {1/10, 1/4, 1/2, 3/4, 9/10}`. Reason:
  `t ↦ ln Z(eᵗ)` is convex, and `s, t < 0` have the same sign. Any equality or reversed inequality falsifies C1.

## Pass criteria

- The Lean file compiles with lean-direct with no errors and no `sorry`, and `#print axioms` lists only propext,
  Classical.choice and Quot.sound.
- C1 holds at all 25 points (or 15 unordered pairs), exactly.

## What would change the register

- If P1 holds and the cluster hypothesis is strictly weaker than N18 on links without invariance, the link half of
  N18 can be restated as cluster locality (a downgrade). This goes to the owner on a card.
- If P1 needs N18 itself, nothing changes and the audit records why.
- P3 is reported either way.
