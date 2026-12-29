# Must the curvature weight equal the parameter q of the ring? (2026-12-26)

Follows `2026-12-26-charge-from-deformation-parameter.md`. There κ/c = 2/(T(q − 1)²) rests on one rule: the weight q(p) = 1 + c|f| equals the parameter q of the ring. Measured values are not used.

## Answer

**The rule does not follow from the conditions that define a quantum observable universe. It is false for every solution without matter in contact dimension 3 or 5**, with A varied freely (not required to
vanish on the Reeb field) and a braiding that satisfies the Hecke relation. For the charged solutions on S³ it is consistent, but it is a choice, and κ/c changes if the
weight function is changed.

Lean for the algebra: `QOU/Gravity/WeightEqualsDeformation.lean`.

## 1. It does not follow from the definitions

The five conditions of `def:quantum-observable-universe` are on a category, its Hopf object and a transcription. None mentions a contact form, a curvature or an action. So any such model can be set next to any
solution (A, θ, ψ). With c = 1 and T = 1/2 the solution of scale l = 1 has q(p) = 3/2 (κ = 16), and the one of scale l = 1/2 has q(p) = 2 (κ = 4) (`two_weights`). One ring parameter q cannot equal both.
This uses that a model with q² ≠ 1 exists.

`rem:c-aether-via-levi`, `rem:levi-generalisation` and `def:q-yang-mills-levi` identify q with the weight by stipulation, and `def:reeb-bundle` ties q to a connection, but not to this A. None of them derives the rule.

## 2. What it forces

- **The weight is constant**, if the category is one and the same over M. Then q is a root of x² − δx + 1, with δ the closed-loop value of V. If δ is one scalar and q(p) ≥ 1, only one root is allowed, so |f| is constant (`weight_constant`). A weight that varies
  needs functions on M among the scalars, or a category for each point, as `ex:aether-parameter-brings` reads it. Then q(p) may vary, but q(p)² ≠ 1 still holds at each point.
- **The curvature is not zero.** `def:quantum-observable-universe` asks for a braiding whose square is not the identity, so q² ≠ 1 when the braiding satisfies the Hecke relation
  (`thm:aether-parameter-exists`). At a point with f = 0 the weight is 1 (`curvature_ne_zero_of_chiral`).

**So without matter it is false**, in the scope stated above. There q(p) = 1 on every solution when A is varied, in contact dimensions 3 and 5 (`2026-12-26-vacuum-coupling-drops-out.md`). A quantum observable universe that obeys the rule and both
field equations must contain charged matter. The solutions on S³ pass both tests, with q > 1.

## 3. The answer depends on the weight function

`rem:c-aether-via-levi` says that replacing 1 + x by exp(x) "does not change the structural theory" (a sentence on the coupling is now added there). It changes the coupling. For a weight W(|f|) with derivative D at x = |f|, the trace equation is R = κD|f|³, and on the S³
solutions κTDx² = 2 (`coupling_of_general_weight`); T is the same: W enters the equation of ψ only through ħ = 1 − 1/W,
which is constant here and divides out. The amplitude and N do change. With W equal to q:

| Weight | κ (unit of θ as in the weight) |
|---|---|
| 1 + x | 2 / (T (q − 1)²) |
| exp(x) | 2 / (T q (log q)²) |

The first lies in ℚ(q) and the second is not a rational function of q. They agree to leading order as q → 1, and their ratio is 1 + (q − 1)²/12 + ….

## 4. Reading the braiding from the holonomy of A does not work

One would like to read the braiding directly off the holonomy of A. That fails for two reasons. A connection with curvature has path-dependent holonomy and gives no braid representation, while the rule needs
f ≠ 0. And the holonomy of a unitary connection has eigenvalues of modulus 1, while q is real and greater than 1. The conjecture block `conj:hecke-monodromy-step-two` states the first, and the second for real-level
Knizhnik–Zamolodchikov connections and unitary local systems; for a general unitary connection it is elementary. A flat connection with a non-unitary level could give q, but its level is then an input, and it is not
the A of the action. This closes only the direct reading.

## What this leaves

κ/c = 2/(T(q − 1)²) holds under two further choices, the rule and the weight 1 + x, besides the doublet, its sign, S³, the metric and dimension 3. None is derived. A proof would need a new definition that ties the category to the curvature.

## Limits

- Part 1 shows independence from the definition as written, by pairing data that the definition does not link. It does not exclude a better definition.
- "Without matter" means that A and θ are both varied. In dimension 5 the result fails to follow if F_A must also vanish on the Reeb field.

**Not in Lean:** the trace equation for a general weight (the variation of ∫W(|f|)f² under θ ↦ u²θ gives −2D|f|³), the two rows of the table, that T is unchanged, that the two solutions exist (Lean checks only their trace equation and weight), the step from the conditions on the braiding to q² ≠ 1, and everything listed in the preceding notes. An
independent review checked the note and led to corrections, which are included.
