import CompactQuantumMetrics.DatumObservability
import CompactQuantumMetrics.UniverseModelDescent
import QOU.StandardModel.StandardModelOfDatum

/-!
# The axioms of the Standard Model in a quantum observable universe

Over a field, let a datum have two different strands of degrees two and three, and a charge. `axioms_and_observability`:
in the quantum universe of the datum the axioms of `def:standard-model` (`Axioms`) hold, and it has a model that satisfies W0
and W1 of `def:quantum-observable-universe` (`Observability`). `exists_axioms_and_observability` gives an example from one
unit `s` no positive power of which is `1`.

Causal chirality descent, the third condition on a model, holds for the presheaves that are the same at every prefix
(`UniverseModel.constantDescent`).
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open QOU.QuantumUniverse QOU.AlgebraicSubstrate.OqMat QOU.Core.FunctorialModels

universe u

namespace QOU.StandardModel

open StrandGrid

variable {K : Type u} [CommRing K]

/-- **The Standard Model axioms together with W0 and W1**, over a field. -/
theorem axioms_and_observability (hK : IsField K) (D : UniverseDatum K) (hq : ∀ j, QIntNeZero (D.strand j).q)
    {i j : Fin D.n} (hij : i ≠ j) (hi : (D.strand i).k = 2) (hj : (D.strand j).k = 3) (gi : (D.strand i).Generic)
    (gj : (D.strand j).Generic) (g : D.G) (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : K) ^ 2) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    (∃ M : Fin 3 → Position → D.Cat,
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 M) ∧ Observability D.model :=
  letI := hK.toField
  ⟨⟨_, axioms_of_datum D (D.flat_of_isField hK) hij hi hj gi gj g hg hk⟩, D.observability_of_isField hK hq⟩
