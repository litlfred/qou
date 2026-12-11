# Results (Lean `QOU/QuantumGroup/FormalProjectiveCayleyTower.lean`, no sorry, standard axioms)

| # | Outcome |
|---|---|
| R1 | Pass, in formal projective form (no fractions): the arctan law on pairs `(a, b)` becomes coordinatewise multiplication under `[u : v] = [b + ia : b − ia]` (`cayley_mul`); the q-involution `(a, b) ↦ (−a, b)` swaps `u` and `v` (`cayley_bar`); `mul_bar`. |
| R2 | Pass: `X² − Y² = 4 + 2(q + q⁻¹) βγ` in `O_q(SU(2))` (`circle_relation`). |
| R3 | Pass: `XY − YX = −2(q − q⁻¹) βγ` (`cayley_commutator`). |
| R4 | Stated from the matrix corepresentation (`Δα = α⊗α + β⊗γ`, `Δδ = γ⊗β + δ⊗δ`); the tensor coproduct is not formalised here. |
| R5 | As predicted: exact on the torus only; corrections start at stage 2. |
| R6 | Pass: the corrections are `[2] βγ` and `h βγ`, i.e. `cosh λ`, `sinh λ` times `βγ`. |

Podleś: `βγ` is `U(1)`-invariant, so it lies in the standard Podleś sphere `O_q(S²)`. Every stage-2
correction to the Cayley chart is a function on the quantum sphere (its height generator), vanishing
on the torus. The arctan coordinate itself lives on the `U(1)` fibre, not on `S²_q`.
