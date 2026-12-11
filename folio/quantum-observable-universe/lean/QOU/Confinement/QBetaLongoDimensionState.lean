import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Longo's dimension-weighted state on `V^{⊗3}` is the convention-D Markov trace

Longo (CMP 186, 1997, gr-qc/9605073, eq. (0.5)) gives the relative free energy of two
superselection sectors as `β⁻¹·log(d(σ)/d(ρ))`, with `d` the statistical dimension. The thermal
state it uses weights each sector by `d`. On `V^{⊗3} = V_{3/2} ⊕ 2·V_{1/2}` of `U_q(sl₂)` the
weights per copy are `d(V_{3/2})/d(V)³ = [4]/[2]³` (block `(3)`) and `[2]/[2]³` (block `(2,1)`);
the block `(1³)` is absent.

## Results (generic commutative ring, `q⁻¹` carried as `qi` with `q·qi = 1`)

* `longo_y3_eq_yD`: `[4]·(q² + 1)² = (q⁴ + 1)·[2]³`, i.e. `[4]/[2]³ = (q⁴+1)/(q²+1)²`, the
  convention-D value `y_D`.
* `longo_normalised`: `[4] + 2·[2] = [2]³`, so the weights form a state.
* `longo_markov_zD`: `q·[4] + (q − qi)·[2]` times `(q² + 1)` equals `q³·[2]³`, i.e. the
  state's value on a generator is `z_D = q³/(q²+1)`.

So Longo's state gives no new `y₃`: the ε route stays on the ruled trace. No measured value
enters. Comparison: `docs/audits/2026-12-04-qbeta-longo-free-energy-findings.md`.
-/

namespace QOU.Confinement.QBetaLongoDimensionState

variable {R : Type*} [CommRing R]

/-- `[2]_q = q + q⁻¹`. -/
def qint2 (q qi : R) : R := q + qi

/-- `[4]_q = q³ + q + q⁻¹ + q⁻³`. -/
def qint4 (q qi : R) : R := q ^ 3 + q + qi + qi ^ 3

theorem longo_normalised (q qi : R) (hqi : q * qi = 1) :
    qint4 q qi + 2 * qint2 q qi = qint2 q qi ^ 3 := by
  unfold qint4 qint2
  linear_combination (-3 * q - 3 * qi) * hqi

theorem longo_y3_eq_yD (q qi : R) (hqi : q * qi = 1) :
    qint4 q qi * (q ^ 2 + 1) ^ 2 = (q ^ 4 + 1) * qint2 q qi ^ 3 := by
  unfold qint4 qint2
  linear_combination -(q + qi) * (3 * q ^ 4 + 2 * q ^ 2 - 2 * q * qi + 1) * hqi

theorem longo_markov_zD (q qi : R) (hqi : q * qi = 1) :
    (q * qint4 q qi + (q - qi) * qint2 q qi) * (q ^ 2 + 1) = q ^ 3 * qint2 q qi ^ 3 := by
  unfold qint4 qint2
  linear_combination -(q + qi) * (3 * q ^ 3 + 2 * q - qi) * hqi

end QOU.Confinement.QBetaLongoDimensionState
