import CompactQuantumMetrics.DatumObservability
import CompactQuantumMetrics.UniverseModelDescent
import QOU.StandardModel.StandardModelOfDatum

/-!
# The axioms of the Standard Model in a quantum observable universe

Over a field, let a datum have two different strands of degrees two and three with the same `q`, and a charge. `axioms_and_observability`:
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
    (gj : (D.strand j).Generic) (he : (D.strand i).q = (D.strand j).q) (g : D.G) (hg : ∀ m : ℕ, 0 < m → ((D.χ g g : K) ^ 2) ^ m ≠ 1) {k : ℤ} (hk : k ≠ 0) :
    (∃ M : Fin 3 → Position → D.Cat,
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 M) ∧ Observability D.model :=
  letI := hK.toField
  ⟨⟨_, axioms_of_datum D (D.flat_of_isField hK) hij hi hj gi gj he g hg hk⟩, D.observability_of_isField hK hq⟩

/-- The unit `q` of each strand of `oneQDatum` meets the condition for W0 and W1, if no positive power of `s` is `1`. -/
theorem oneQDatum_qIntNeZero (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) :
    ∀ j, QIntNeZero ((oneQDatum s).strand j).q := by
  have h : ∀ e : ℕ, 0 < e → ∀ m : ℕ, 0 < m → ((s ^ e : Kˣ) : K) ^ m ≠ 1 := fun e he m hm => by
    rw [Units.val_pow_eq_pow_val, ← pow_mul]
    exact hs _ (Nat.mul_pos he hm)
  exact Fin.forall_fin_two.2 ⟨qIntNeZero_unitStrand (s ^ 3) (h 3 three_pos) le_rfl,
    qIntNeZero_unitStrand (s ^ 2) (h 2 two_pos) (Nat.le_succ 2)⟩

/-- **An example**, from one unit `s` of a field no positive power of which is `1`: strands of degrees two and three, both
with `q = s ^ 6`, and whole charges. -/
theorem exists_axioms_and_observability (hK : IsField K) (s : Kˣ) (hs : ∀ m : ℕ, 0 < m → (s : K) ^ m ≠ 1) {k : ℤ}
    (hk : k ≠ 0) :
    ∃ (D : UniverseDatum K) (i j : Fin D.n) (g : D.G), (∃ M : Fin 3 → Position → D.Cat,
      Axioms (D.strand i).antiScalar (D.strand j).antiScalar (D.line g) (D.line g⁻¹) (D.Y i) (D.Y' i) (D.Y j) (D.Y' j)
        (-2 * k) (3 * k) 3 M) ∧ Observability D.model := by
  have hu : ∀ m : ℕ, 0 < m → IsUnit ((s : K) ^ m - 1) := fun m hm =>
    let ⟨b, hb⟩ := hK.mul_inv_cancel (sub_ne_zero.2 (hs m hm))
    .of_mul_eq_one b hb
  have : Nontrivial K := hK.nontrivial
  exact ⟨oneQDatum s, (0 : Fin 2), (1 : Fin 2), ⟨.ofAdd 1⟩, axioms_and_observability hK _ (oneQDatum_qIntNeZero s hs)
    (show (0 : Fin 2) ≠ 1 by decide) rfl rfl (oneQDatum_generic s hu _) (oneQDatum_generic s hu _) (oneQDatum_q s)
    ⟨.ofAdd 1⟩ (oneQDatum_charge s hs) hk⟩

end QOU.StandardModel
