# The two-loop form of 1/α: what is proved, what is independent, what is missing (2026-12-23)

Conjecture: `conj:alpha-em-two-loop-bloch-schwinger`. Beans `qou-3l2l`, `qou-l4t2`, `qou-amvo`.
No measured value enters any statement or proof, and nothing is fitted.

## Summary

The conjecture is **not proved and not refuted**. Write, for `q > 1`,

`1/α = T + α H (1 − h² α) + c α²`, with `T = q[9][10] + 2/(3π)`, `H = [2]/(8π)`, `h = q − q⁻¹`.

The conjecture says `c = H Δ/(8π)`, where `Δ = ζ(3) − Li₃(q⁻²)`. Its rival (Form B) says `c = 0`.

1. **Independence.** For every `q > 1` and every `c ≥ 0` the equation has exactly one solution with
   `0 < α` and `T α ≤ 1`, and different `c` give different `α`. So the tree term, the zero mode, the
   one-loop factor and `c ≥ 0` do not decide `c`: at each `q` there is a solution that satisfies the
   conjecture and one that does not. This is independence from *these* statements. The quantum-universe axioms do not
   mention `α`, so they say nothing about `c` until a definition of `α` ties the two together.
2. **The statement needs one more condition.** With `α > 0` alone it does not name one number. When
   `π < 48 h` (this holds for every `q ≥ 1.04`) there is a second positive solution, with `T α > 1`.
   The condition `T α ≤ 1` is now part of the conjecture (owner card, 2026-12-23). The solution then exists and is unique for every `q > 1`
   (before: existence only, for `q ≤ 2`).
3. **The two-loop term breaks the q ↔ q⁻¹ symmetry of the one-loop term.** `[2](1 − h² α)` is a
   Laurent polynomial invariant under `q ↦ q⁻¹`. Neither `Δ` nor `c` agrees near `q = 1`, `q > 1`, with
   any function of `log q` that is even and differentiable at `0`. An invariant extension exists only with a corner at
   `q = 1`, that is, in `|log q|`.
4. **What restores the symmetry.** For `0 < ħ = log q < π`, `Δ = (π²/3)ħ − (2/3)ħ³ + E(ħ)` with `E`
   even and differentiable at `0`. The odd bracket is the polynomial that backup B1 of the
   2026-12-13 audit (the genus-zero Chern–Simons free energy) subtracts, so `E` is B1.
5. **Exactly one Bose mode.** A thermal line with log-trace weights `cₙ` gives `Σ cₙ(1 − q^{−2n})/n³`.
   One Bose mode gives `Δ`. The quantum plane gives `2Δ`, and one Fermi mode gives less than `Δ`; for
   `q > 1` both contradict the conjecture.

## What exactly is missing

To derive `c = H Δ/(8π)` one needs all of these. None follows from the statements listed in item 1.

| Missing statement | Status |
|---|---|
| The α² term is the thermal sum of the Dirac zero-mode line (`DiracZeroModeLine.slot_eq`) | premise |
| That line carries one mode, not two | premise, new here |
| Its Fock space is the q-symmetric algebra, not the q-exterior one | premise |
| The plane is the continuum plane with a single species | premise |
| One factor `1/(8π)` per loop, at both loops | premise; kept by the thread "Derive the Coulomb potential and α" |

The one-mode line matters because `BoseFromQSymmetric` obtains Bose statistics from the q-symmetric
algebra of a **rank-2** space, the quantum plane, and that algebra has two modes. Used as it stands it
gives `2Δ`. A derivation must either single out a rank-1 line or explain a factor `1/2`.

Items 3 and 4 give a choice to the owner. The 2026-12-18 electroweak ruling chose `h²` over `(1 − q⁻¹)²`
because the law is invariant under `q ↦ q⁻¹`. If the same requirement, with smoothness at `q = 1`, is
put on the two-loop term, the conjecture's `c` fails it and the odd polynomial must be subtracted. The thermal
line gives no such polynomial, so the two principles disagree. The tree term `q[9][10]` is not
invariant either, so the symmetry is not a property of the whole equation, and items 3 and 4 do not
refute the conjecture.

The two-loop term is not read here as the exchange of a virtual photon (ruling of 2026-11-16). The
line is a thermal line; which physical object carries it is part of the first missing statement.

## Lean

Directory `QOU/Transcendental/MassTheory/FormCTwoLoopIndependence/`, and
`QOU/Core/TwoLoopCubicWindow.lean` (over an ordered commutative ring). One analytic theorem per file.

| Result | Theorem |
|---|---|
| at most one root in the window | `TwoLoopCubicWindow.root_unique` |
| one solution for each `c ≥ 0`; `c` determined by `α` | `existsUnique_window`, `coeff_injective` |
| conjecture and its negation both satisfiable | `independent` |
| existence and uniqueness for the conjecture | `FormCInWindow`, `formCInWindow_existsUnique` |
| second positive solution | `formC_second_root` |
| no smooth invariant extension | `deltaB3_no_even_extension`, `formCCoeff_no_even_extension` |
| odd and even parts | `deltaB3_eq_odd_add_even`, `evenPart_neg`, `evenPart_hasDerivAt` |
| both series as located cuts, with explicit rates | `evenPart_convergesTo`, `modeSlot_convergesTo` |
| mode count | `modeSlot_bose`, `modeSlot_qplane`, `modeSlot_fermi_lt`, `formC_excludes_two_modes_and_fermi` |

## Literature and earlier audits

DLMF §25.12 (expansion of `Li₃` near 1); Gopakumar–Vafa, hep-th/9811131, §3.1 (as cited in the
2026-12-13 audit; not re-read here). Earlier audits:
[`2026-12-13-formc-two-loop-coefficient.md`](2026-12-13-formc-two-loop-coefficient.md),
[`2026-12-22-two-loop-c2-resummation-scoping.md`](2026-12-22-two-loop-c2-resummation-scoping.md).
The second root of the analogous electroweak cubic is noted in `QOU/Nuclear/BetaDecayConjectureAudit.lean`.
