import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Category
import QOU.EightfoldWay.ChargeVersusVolumeForms

/-!
# One joint volume form in place of two: what survives and what it allows

Ref: [leitner2026] `def:quantum-observable-universe` (condition 5, `Λ²V ≅ 𝟙`),
`prop:fusion-rule-semisimple` (the cup–cap and its quadratic relation) and
`def:flavoured-quantum-observable-universe` (`Λ³W ≅ 𝟙`). `EightfoldWay.ChargeVersusVolumeForms` shows
that the two separate forms allow no charge with a neutral neutron and a charged proton.

Here the exterior square of `V` is an object `L` that need not be the unit. Everything is over a
commutative ring.

* `cupcap_sq`: with `ε : X ⟶ L`, `η : L ⟶ X` and `η ≫ ε = δ`, the cup–cap `e = ε ≫ η` has
  `e² = δ e`. The object `L` does not enter.
* `crossing_quadratic`: so every crossing `a + b e` satisfies
  `(σ − a)(σ − (a + b δ)) = 0`, the same two eigenvalues as before.
* `fibre_charge_weight`: a charge that acts on the volume form of the rank-two fibre by `w` is
  `diag(x, w − x)`; `w = 0` is the old case.
* `nucleon_joint`: a strand carries one line of `V ⊕ W*` from each part, of weights `h + 3y` or
  `−h + 3y`, and `−2y`. The joint form is preserved for every `h` and `y`; proton and neutron have
  charges `h + 3y` and `−h + 3y`; if the neutron is neutral the proton has charge `6y`.

Not claimed: that the paper should adopt `L`, or that its other results survive.
-/

namespace QOU.EightfoldWay.JointVolumeForm

open CategoryTheory QOU.EightfoldWay.ChargeVersusVolumeForms

section CupCap

universe v u

variable {R : Type*} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  {X L : C}

/-- **The cup–cap relation does not need `L` to be the unit.** -/
theorem cupcap_sq (ε : X ⟶ L) (η : L ⟶ X) {δ : R} (h : η ≫ ε = δ • 𝟙 L) :
    (ε ≫ η) ≫ (ε ≫ η) = δ • (ε ≫ η) := by
  rw [Category.assoc, ← Category.assoc η, h, Linear.smul_comp, Category.id_comp,
    Linear.comp_smul]

/-- **The crossing keeps its quadratic relation**, with eigenvalues `a` and `a + b δ`. -/
theorem crossing_quadratic (ε : X ⟶ L) (η : L ⟶ X) {δ : R} (h : η ≫ ε = δ • 𝟙 L) (a b : R) :
    (a • 𝟙 X + b • (ε ≫ η) - a • 𝟙 X) ≫ (a • 𝟙 X + b • (ε ≫ η) - (a + b * δ) • 𝟙 X) = 0 := by
  rw [add_sub_cancel_left, Linear.smul_comp, Preadditive.comp_sub, Preadditive.comp_add,
    Linear.comp_smul, Linear.comp_smul, Linear.comp_smul, Category.comp_id, cupcap_sq ε η h,
    smul_smul b δ, add_smul, sub_self, smul_zero]

end CupCap

variable {K : Type*} [CommRing K]

/-- **Charges of weight `w` on the volume form** are `diag(x, w − x)`, when `1 − q'` is not a zero
divisor. -/
theorem fibre_charge_weight {q' : K} (hq : ∀ x, (1 - q') * x = 0 → x = 0) (w : K)
    (X : Fin 2 → Fin 2 → K) :
    (∀ i j, ∑ k, X k i * form q' k j + ∑ k, X k j * form q' i k = w * form q' i j)
      ↔ X 1 0 = 0 ∧ X 0 1 = 0 ∧ X 1 1 = w - X 0 0 := by
  constructor
  · intro h
    have h00 := h 0 0; have h11 := h 1 1; have h01 := h 0 1
    simp [form] at h00 h11 h01
    refine ⟨hq _ ?_, hq _ ?_, ?_⟩
    · linear_combination h00
    · linear_combination h11
    · linear_combination h01
  · rintro ⟨h10, h01, h11⟩ i j
    fin_cases i <;> fin_cases j <;> simp [form, h10, h01, h11]; ring

/-- **The joint form allows a neutral neutron and a charged proton.** The lines of `V` have charges
`h + 3y` and `−h + 3y`, those of `W*` have `−2y`, and a strand has the sum of one of each. -/
theorem nucleon_joint (h y : K) :
    ((h + 3 * y) + (-h + 3 * y) + 3 * (-2 * y) = 0)
      ∧ 2 * (h + 3 * y - 2 * y) + (-h + 3 * y - 2 * y) = h + 3 * y
      ∧ (h + 3 * y - 2 * y) + 2 * (-h + 3 * y - 2 * y) = -h + 3 * y
      ∧ (-h + 3 * y = 0 → h + 3 * y = 6 * y) := by
  refine ⟨by ring, by ring, by ring, fun hn => by linear_combination -hn⟩

end QOU.EightfoldWay.JointVolumeForm
