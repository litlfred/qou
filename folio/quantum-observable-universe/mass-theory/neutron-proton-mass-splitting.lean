import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic


/-!
# Model neutron-proton mass splitting

`Δm := α · |Φ(udd) − Φ(uud)|`, the change of the quark-ordering traced volume under the
uu → dd crossing change, converted to energy by the binding scale `α` (hypothesis (H_α)).

The quark-ordering volumes are the canonical **Hecke traced volume**
`Φ(K) = log|∏ᵢ V̂ᵢ(K)|` of the quark orderings (uud = `[1,1,0]`, udd = `[1,0,0]`), each
strand paired with every later strand, at the convention-D Markov parameter
`z = q³/(q²+1)`. Each `V̂ᵢ` is a rational function of `q`, so `Φ` is the `log` of a rational
function of `q`; it is defined here symbolically in `q`. No value of `q`, of `α`, or of the
measured splitting enters this file: the evaluation at `q₀` and the comparison with
measurement are in `rem:neutron-proton-mass-splitting-comparison`.
Provenance of the closed forms: `docs/audits/2026-07-11-quark-volume-provenance.md`.

-- Ref: [leitner2026] def:neutron-proton-mass-splitting
-/

namespace QOU.NeutronProtonSplitting

/-- Convention-D Markov parameter `z = q³/(q²+1)` (owner rulings 2026-08-15, 2026-11-15). -/
noncomputable def markovZ (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- Traced volume of the proton ordering uud:
    `Φ(uud) = log|(z q² + 2q − z)(q² − 2z q − 1) / (4 q²)|` at `z = markovZ q`. -/
noncomputable def phiUUD (q : ℝ) : ℝ :=
  Real.log |(markovZ q * q ^ 2 + 2 * q - markovZ q) *
    (q ^ 2 - 2 * markovZ q * q - 1) / (4 * q ^ 2)|

/-- Traced volume of the neutron ordering udd:
    `Φ(udd) = log|(q²+1)² (q² − z q − 1) / (4 q³)|` at `z = markovZ q`. -/
noncomputable def phiUDD (q : ℝ) : ℝ :=
  Real.log |(q ^ 2 + 1) ^ 2 * (q ^ 2 - markovZ q * q - 1) / (4 * q ^ 3)|

/-- **The model neutron–proton mass splitting** `Δm = α · |Φ(udd) − Φ(uud)|`, as a function
    of the binding scale `α` and the parameter `q`. -/
noncomputable def massSplitting (α q : ℝ) : ℝ :=
  α * |phiUDD q - phiUUD q|

/-- The model splitting is non-negative for a non-negative binding scale. -/
theorem massSplitting_nonneg {α : ℝ} (hα : 0 ≤ α) (q : ℝ) : 0 ≤ massSplitting α q :=
  mul_nonneg hα (abs_nonneg _)

/-- The model splitting is linear in the binding scale. -/
theorem massSplitting_smul (c α q : ℝ) :
    massSplitting (c * α) q = c * massSplitting α q := by
  unfold massSplitting; ring

/-- **Hypothesis (H_α), not derived.** A mass difference `Δm` arises from the change of the
    quark-ordering traced volume converted to energy by the binding scale `α`. A
    content-bearing class with **no instance**: nothing in the corpus derives it
    (owner ruling 2026-11-15: state it as a named hypothesis).
    Audit: `docs/audits/2026-11-15-np-splitting-error-budget.md` §15–§19. -/
class ScaleHypothesis (α q Δm : ℝ) : Prop where
  conversion : Δm = massSplitting α q

/-- Under (H_α), a non-negative binding scale gives a non-negative mass difference. -/
theorem nonneg_of_scaleHypothesis {α q Δm : ℝ} [h : ScaleHypothesis α q Δm] (hα : 0 ≤ α) :
    0 ≤ Δm := by
  rw [h.conversion]; exact massSplitting_nonneg hα q

end QOU.NeutronProtonSplitting
