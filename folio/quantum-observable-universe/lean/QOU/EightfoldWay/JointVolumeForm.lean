import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Category
import QOU.EightfoldWay.ChargeVersusVolumeForms
import MathlibExt.VolumeCharge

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

/-- **Every item of the joint-form page.** Over a commutative ring `R`:
1. if `ε ∘ η = δ · 1_L`, the cup–cap `e = η ∘ ε` satisfies `e² = δ e`, and every crossing
   `σ = a + b e` satisfies `(σ − a)(σ − (a + b δ)) = 0`; `L` need not be the unit;
2. when `1 − q'` is not a zero divisor, the charges that act on the rank-two form by a weight `w`
   are exactly `diag(x, w − x)`;
3. with charges `h + 3y`, `−h + 3y` on `V` and `−2y` on each line of `W*`, the five charges sum to
   `0`, and the charge acts on the volume form of the five lines by `0`; the proton `uud` has charge `h + 3y`, the neutron `udd` has charge `−h + 3y`, and a neutral
   neutron gives the proton the charge `6y`. -/
theorem joint_forms_every_item {R : Type*} [CommRing R] {C : Type*} [Category C] [Preadditive C]
    [Linear R C] {X L : C} :
    (∀ (ε : X ⟶ L) (η : L ⟶ X) (δ : R), η ≫ ε = δ • 𝟙 L →
      (ε ≫ η) ≫ (ε ≫ η) = δ • (ε ≫ η) ∧
      ∀ a b : R, (a • 𝟙 X + b • (ε ≫ η) - a • 𝟙 X) ≫
        (a • 𝟙 X + b • (ε ≫ η) - (a + b * δ) • 𝟙 X) = 0) ∧
    (∀ q' : R, (∀ x, (1 - q') * x = 0 → x = 0) → ∀ (w : R) (Q : Fin 2 → Fin 2 → R),
      (∀ i j, ∑ k, Q k i * form q' k j + ∑ k, Q k j * form q' i k = w * form q' i j)
        ↔ ∃ x, Q = fun i j => if i = j then (if i = 0 then x else w - x) else 0) ∧
    ∀ h y : R, ((h + 3 * y) + (-h + 3 * y) + ∑ _i : Fin 3, -2 * y = 0) ∧
      (let c : Fin 2 ⊕ Fin 3 → R := Sum.elim ![h + 3 * y, -h + 3 * y] fun _ => -2 * y
        ∀ v : Fin 2 ⊕ Fin 3 → Fin 2 ⊕ Fin 3 → R, ∑ i, (Pi.basisFun R (Fin 2 ⊕ Fin 3)).det
          (Function.update v i fun k => c k * v i k) = 0) ∧
      ∀ u d : R, u = (h + 3 * y) + -2 * y → d = (-h + 3 * y) + -2 * y →
        u + u + d = h + 3 * y ∧ u + d + d = -h + 3 * y ∧ (u + d + d = 0 → u + u + d = 6 * y) := by
  refine ⟨fun ε η δ e => ⟨cupcap_sq ε η e, crossing_quadratic ε η e⟩, fun q' hq w Q => ?_,
    fun h y => ⟨by simp; ring, fun v => ?_, ?_⟩⟩
  · rw [fibre_charge_weight hq]
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨Q 0 0, ?_⟩
      funext i j
      fin_cases i <;> fin_cases j <;> simp [h1, h2, h3]
    · rintro ⟨x, rfl⟩
      simp
  · exact MathlibExt.VolumeCharge.joint_preserved h y _ rfl rfl (fun _ => rfl) v
  · rintro u d rfl rfl
    exact ⟨by ring, by ring, fun e => by linear_combination -e⟩

/-- **Every item of the separate-forms page.** Over a commutative ring `K`:
1. when `1 − q'` is not a zero divisor, the charges that preserve the rank-two form are exactly
   `diag(t, −t)`;
2. a charge `c`, the same on the three colours, preserves the volume form of `W`, by the Leibniz
   rule, if and only if `3c = 0`;
3. with strand charges `u = t + c`, `d = −t + c` and `3c = 0`, the proton has charge `t`, the neutron
   `−t`, and the neutron is neutral if and only if the proton is;
4. the weights `3y` on `V` and `−2y` on `W*` sum to `0` over the five lines and to `6y` over the two
   lines of `V`; they preserve the volume form of the five lines, and the form of `V` only if
   `6y = 0`. -/
theorem separate_forms_every_item {K : Type*} [CommRing K] :
    (∀ q' : K, (∀ x, (1 - q') * x = 0 → x = 0) → ∀ Q : Fin 2 → Fin 2 → K,
      Preserves q' Q ↔ ∃ t, Q = fun i j => if i = j then (if i = 0 then t else -t) else 0) ∧
    (∀ c : K, (∀ v : Fin 3 → Fin 3 → K, ∑ i, (Pi.basisFun K (Fin 3)).det
      (Function.update v i fun k => c * v i k) = 0) ↔ 3 * c = 0) ∧
    (∀ t c u d : K, 3 * c = 0 → u = t + c → d = -t + c →
      u + u + d = t ∧ u + d + d = -t ∧ (u + d + d = 0 ↔ u + u + d = 0)) ∧
    ∀ y : K, (∑ _i : Fin 2, 3 * y) + (∑ _i : Fin 3, -2 * y) = 0 ∧ (∑ _i : Fin 2, 3 * y) = 6 * y ∧
      (let c : Fin 2 ⊕ Fin 3 → K := Sum.elim (fun _ => 3 * y) fun _ => -2 * y
        ∀ v : Fin 2 ⊕ Fin 3 → Fin 2 ⊕ Fin 3 → K, ∑ i, (Pi.basisFun K (Fin 2 ⊕ Fin 3)).det
          (Function.update v i fun k => c k * v i k) = 0) ∧
      ∀ q' : K, Preserves q' (fun i j => if i = j then 3 * y else 0) → 6 * y = 0 := by
  refine ⟨fun q' hq Q => ?_, MathlibExt.VolumeCharge.colour_preserved_iff, ?_, fun y =>
    ⟨(hypercharge_not_separate y).1, (hypercharge_not_separate y).2, fun v => ?_, fun q' e => ?_⟩⟩
  · rw [fibre_charge hq]
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨Q 0 0, ?_⟩
      funext i j
      fin_cases i <;> fin_cases j <;> simp [h1, h2, h3]
    · rintro ⟨x, rfl⟩
      simp
  · rintro t c u d hc rfl rfl
    exact ⟨(nucleon_charges hc).1, (nucleon_charges hc).2, neutron_neutral_iff hc⟩
  · exact MathlibExt.VolumeCharge.joint_preserved 0 y _ (zero_add _).symm (by simp) (fun _ => rfl) v
  · have := e 0 1
    simp [form] at this
    linear_combination this

end QOU.EightfoldWay.JointVolumeForm
