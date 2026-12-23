# N69: the electron-vertex form factors do not depend on the projection (2026-12-23)

The N69 row of [`intro-named-choices.md`](../../folio/quantum-observable-universe/introduction/intro-named-choices.md) takes as the charge part of a vertex the centre projection, in `H_3`, of its Markov conditional expectation, and says that other projections are admissible. The two form-factor values rested on an exact computation for `n = 3, 4, 5`. The Lean statement [`c2_electron_vertex_tower_stable`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ExtensivitySpinOrbitClassAndDiracG2.lean) assumes that the second form factor vanishes on `H_3`, so it did not prove the value.

## What is proved

Lean: [`QOU/StandardModel/ElectronVertexChargePart.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectronVertexChargePart.lean). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`.

`R` is a commutative ring, `q` a unit, `A` an `R`-algebra with two elements `σ₀, σ₁` that satisfy the Hecke relations, and `τ` a trace on `A`, that is, a linear map with `τ(xy) = τ(yx)`. So `A` can be `H_n` for any `n ≥ 3`. Put `e = σ₀σ₁σ₀`, and let `S` and `N` be the symmetriser and the antisymmetriser of `H_3`.

A **charge part** of `X` is an element `Y` such that

1. `Y` commutes with `σ₀` and `σ₁`;
2. `τ(SY) = τ(SX)` and `τ(NY) = τ(NX)`.

Every trace-preserving projection onto elements that commute with `σ₀, σ₁`, linear over `S` and `N`, gives one (`IsChargePart.of_projection`). The row's projection is of this kind.

| Statement | Lean |
|---|---|
| `[2][3] τ(eY) = τ(SX) - τ(NX)` for every charge part `Y` of `X`. So the first form factor `τ(eY)` depends only on `X`. | `charge_forced` |
| `1` is a charge part of `V = σ₀σ₁⁻¹`, and the second form factor `τ(eV) - τ(eY)` is `0` for every trace and every charge part. | `vertex_chargePart`, `vertex_pauli_zero` |
| So the coefficient of `σ₀σ₁⁻¹` in the electron's response to the photon (`vertexAmplitude`) is the trace of `e` against any charge part. | `vertexAmplitude_eq` |
| For a vertex `σ₁σ₂⁻¹` and the Markov trace, the second form factor is `-q/(q²+1)³`. | `outside_vertex` |

The last three assume that `[2][3]` is not a zero divisor.

**Why.** If `Y` commutes with `H_3`, then `x ↦ τ(xY)` is a trace on `H_3`, so it is determined by its values on `1`, `σ₀` and `σ₀σ₁`. In those values, `[2][3] e` and `S - N` agree. This gives the first line. For the second, `eσ₀ = σ₁e`, so `eV = σ₁eσ₁⁻¹` is conjugate to `e` and has the same trace, while `V` acts as `1` on `S` and on `N`.

## What this leaves of the choice

The choice is the pair of requirements 1 and 2, not a projection. The projection to the centre of `H_4` meets requirement 1. It gave `±3/5` at `n = 4`, so by `vertex_pauli_zero` it fails requirement 2: it does not keep the trace of the vertex against the shapes of the electron's own three strands.

Missing: a reason, from the definition of the model, why the charge part of a vertex must satisfy 1 and 2. No anomalous moment is derived.

## New wording of the N69 row (owner card 2026-12-23)

> What is chosen is the pair of requirements on the charge part: it commutes with `H_3`, and it has the same trace as the vertex against the idempotents of the shapes `(3)` and `(1,1,1)` of `H_3`. Given these, the form factors do not depend on the projection, and the vanishing holds for every trace and every number of strands. The centre of `H_4` meets the first requirement but not the second; it gave `±3/5` at `n = 4`.

## Checks and literature

The formulas were first computed exactly in the regular representation of `H_3` for a general trace, and agree with the [preregistered computation](../../computations/probes/lepton_charge_channel/FINDINGS.md). That the traces on `H_3` form a free module of rank three on minimal-length representatives of the conjugacy classes is the known description of the cocentre of a Hecke algebra (Geck and Pfeiffer); it is not used as an input. No literature search was made for the form-factor statement.
