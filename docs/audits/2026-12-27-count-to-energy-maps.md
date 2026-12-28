# Does a count of states give an energy?

Bean `qou-phb0`. Two maps are assumed in the corpus and have no instance:

- **Isospin:** `FlavourCountEnergy`, `E(s) = κ [ln C(2M, M-s) - ln C(2M, M)]` with `κ ≥ 0`. It would turn the proved shape `-(N-Z)²/(6A)` of the count into an energy.
- **Shells:** an energy for the shells with `(N+1)(N+2)` places.

**Answer.**

1. **The isospin map is closed** for every energy functional now in the corpus. The count cancels, or it enters with the opposite sign, or the energy is not a count energy for any unit.
2. **The shell map is derived up to one number,** if the energy is additive over quanta. The number is the energy of one quantum. It needs the energy of motion, which the energy thread has as an open quantity. I stopped there.

Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/CountEnergyMaps.lean`, over commutative or ordered rings, no measured value. No paper text and no scored value was changed. `L` below is any map with `L(ab) = L(a) + L(b)`, so the logarithm is not needed.

## 1. Isospin

| Functional | What the count does | Where |
|---|---|---|
| A normalised state, as in the adopted `M(W)` | It cancels | proved before: `normalised_ratio_scale_invariant` |
| The ruled law `B = E₀ log(tr_free / tr_bound)` | It gives `E₀ (a - b) L(count)` if it multiplies the free trace `a` times and the bound trace `b` times | `ledger` |
| The energy of one braid word (adopted for the energy thread's derivation only) | It is not a count energy | `no_fixed_isospin_energy` |
| The lowest energy of a system with levels | It does not depend on the number of states of a level | `ground_ignores_count` |

**On the ruled law.** Free and bound nucleons have the same numbers of protons and neutrons. So both traces are taken in the same isospin sector, `a = b`, and the count cancels. If only the bound trace is restricted, the unit is `-E₀`, and more neutron excess would mean **more** binding. The sign that `FlavourCountEnergy` asks for needs the count in the free trace alone, `a = 1` and `b = 0` (`ledger_pos`), and I see no reason for that. The audit of 1 December used this sign, `B + α ln(count)`, and marked it as assumed.

**On one braid word.** Its isospin energy does not depend on `A`. Suppose it were `L(count)`, with any fixed unit. The first step of the count is `L(M+1) - L(M)`. If this has the same value `e` for `M = 1, 2, 3`, then `L(4) = 3e`, but also `L(4) = 2 L(2) = 2e`. So `e = 0`. The word's energy `f(2) - f(0) = (q - 1/q)² (q + 1/q)` is not zero for real `q > 0`, `q ≠ 1`.

**The reason behind it.** The logarithm of a number of states is an entropy. It becomes an energy only when multiplied by a temperature. A nucleus in its ground state has none, and the corpus does not have one either.

**What is left for the `(N-Z)²/A` shape.** The filling of levels gives it without a count: `PauliKineticSymmetryShape`, with the level spacing in place of `κ`. That spacing is again an energy of motion. So nothing is lost by closing this map.

## 2. Shells

- **The counts alone say nothing about energy.** The lowest places are filled first for every increasing list of level energies (`filling_least`). So the closed shells `2, 8, 20, 40, 70` are the same for all of them.
- **With one hypothesis the form is fixed.** A nucleon in shell `N` carries `N` quanta. If the energy is additive over quanta it is `N ω` (`shell_energy_linear`). For closed shells up to `n` this gives `4E = ω n(n+1)(n+2)(n+3)` for one species (`closed_shell_energy`).
- **`ω` is free.** The statements hold for every `ω`. Its size, and the law `ω ∝ A^(-1/3)`, need the energy of motion and the size of the nucleus.
- The additivity over quanta is a hypothesis. It is not derived from the postulates.

`PauliLadderSpacingFreedom` found the same for the ladder: exactly one number is missing.

## 3. What this means for the shell closures

The derived closures `2, 8, 20, 40, 70` need the capacities and the order of the shells, not an energy. The measured closures above 20 differ, and the difference needs a term that changes the order. So `ω` alone cannot give them, whatever its value. This is the open point of issue #18338, and this note does not change it.

## 4. Proposed next steps

- **Isospin map:** retract `FlavourCountEnergy` and `flavourEnergy_bounds`, with a move to fsh-guts. The counting results stay. This needs litlfred's approval.
- **Shell map:** keep it open, with one named quantity, the energy of one quantum.

## 5. Literature

The count is the classical entropy of the isospin projection, and an entropy enters a free energy only with a temperature in front. In nuclear physics the symmetry energy and the symmetry free energy of warm matter are kept apart for this reason, for example in arXiv:nucl-th/0609035. I know that paper from its title only. One web search was made and gave no source for the statements in Lean.
