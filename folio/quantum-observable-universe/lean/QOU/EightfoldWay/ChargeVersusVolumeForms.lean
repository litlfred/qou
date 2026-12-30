import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Which electric charges the two volume forms allow

Ref: [leitner2026] `def:quantum-observable-universe` (condition 5: the volume form `Λ²V ≅ 𝟙` is
preserved by all monoidal gauge automorphisms), `def:flavoured-quantum-observable-universe` (the
colour volume form `Λ³W ≅ 𝟙`, with `Λ²V ≅ 𝟙` kept) and `def:categorical-lagrangian` (a state is a
morphism `ψ : 𝟙 ⟶ A`).

An additive charge is an infinitesimal gauge automorphism: it acts on a tensor product by the Leibniz
rule and by zero on the unit. Everything is over a commutative ring.

* `fibre_charge`: on the rank-two fibre with the standard form `(0, 1; −q', 0)`, `1 − q'` not a zero
  divisor, every charge is `diag(t, −t)`.
* `colour_charge`: a charge `c`, the same on the three colours, that preserves `Λ³W` has `3c = 0`.
* `nucleon_charges`: with `u = t + c`, `d = −t + c`, the proton `uud` has charge `t` and the neutron
  `udd` has charge `−t`. So `neutron_neutral_iff`: the neutron is neutral only if every charge
  vanishes, and `pair_like`: two neutrons have the same product of charges as two protons.
* `hypercharge_not_separate`: the weights `(3y, −2y)` on `V ⊕ W*` preserve the joint form of
  `Λ⁵(V ⊕ W*)`, but they preserve `Λ²V` only if `6y = 0`. A charge that preserves only the joint form is
  what `EightfoldWay.HyperchargeUniqueness` and `StandardModel.QuarkHyperchargeFromDeterminant` use.
* `state_neutral`: a natural transformation of a functor that is the identity at the unit fixes every
  state `𝟙 ⟶ X`. So a state of the Lagrangian is neutral for every charge.

Not claimed: which of the two conditions, joint or separate, nature or the paper should use.
-/

namespace QOU.EightfoldWay.ChargeVersusVolumeForms

variable {K : Type*} [CommRing K]

/-- The standard form of the rank-two fibre: `B(e₀, e₁) = 1`, `B(e₁, e₀) = −q'`. -/
def form (q' : K) (i j : Fin 2) : K :=
  if i = 0 ∧ j = 1 then 1 else if i = 1 ∧ j = 0 then -q' else 0

/-- `X` is an additive charge for the form: `B(Xv, w) + B(v, Xw) = 0` on the basis. -/
def Preserves (q' : K) (X : Fin 2 → Fin 2 → K) : Prop :=
  ∀ i j, ∑ k, X k i * form q' k j + ∑ k, X k j * form q' i k = 0

/-- **Every charge of the fibre is `diag(t, −t)`.** -/
theorem fibre_charge {q' : K} (hq : ∀ x, (1 - q') * x = 0 → x = 0) (X : Fin 2 → Fin 2 → K) :
    Preserves q' X ↔ X 1 0 = 0 ∧ X 0 1 = 0 ∧ X 1 1 = -X 0 0 := by
  constructor
  · intro h
    have h00 := h 0 0; have h11 := h 1 1; have h01 := h 0 1
    simp [form] at h00 h11 h01
    refine ⟨hq _ ?_, hq _ ?_, ?_⟩
    · linear_combination h00
    · linear_combination h11
    · linear_combination h01
  · rintro ⟨h10, h01, h11⟩ i j
    fin_cases i <;> fin_cases j <;> simp [form, h10, h01, h11]

/-- **A charge that does not see colour vanishes**, up to `3`-torsion: the volume form of `W` carries
the sum of the three line charges. -/
theorem colour_charge {c : K} (h : ∑ _i : Fin 3, c = 0) : 3 * c = 0 := by
  simpa using h

/-- **The proton and the neutron have opposite charges**, for strands of charge `u = t + c` and
`d = −t + c` with `3c = 0`. -/
theorem nucleon_charges {t c : K} (hc : 3 * c = 0) :
    (t + c) + (t + c) + (-t + c) = t ∧ (t + c) + (-t + c) + (-t + c) = -t := by
  constructor <;> linear_combination hc

/-- A neutral neutron makes the proton neutral. -/
theorem neutron_neutral_iff {t c : K} (hc : 3 * c = 0) :
    (t + c) + (-t + c) + (-t + c) = 0 ↔ (t + c) + (t + c) + (-t + c) = 0 := by
  rw [(nucleon_charges hc).1, (nucleon_charges hc).2, neg_eq_zero]

/-- Two neutrons have the same product of charges as two protons. -/
theorem pair_like {t c : K} (hc : 3 * c = 0) :
    ((t + c) + (-t + c) + (-t + c)) ^ 2 = ((t + c) + (t + c) + (-t + c)) ^ 2 := by
  rw [(nucleon_charges hc).1, (nucleon_charges hc).2, neg_sq]

/-- **Hypercharge preserves the joint volume form, not the two separate ones.** On `V ⊕ W*` the
weights `(3y, −2y)` have sum zero over the five lines, and their sum over the two lines of `V` is
`6y`. -/
theorem hypercharge_not_separate (y : K) :
    (∑ _i : Fin 2, 3 * y) + (∑ _i : Fin 3, -2 * y) = 0 ∧ (∑ _i : Fin 2, 3 * y) = 6 * y := by
  constructor <;> simp <;> ring

section States

open CategoryTheory MonoidalCategory

universe v v' u u'

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {D : Type u'} [Category.{v'} D]

/-- **States are neutral.** A symmetry of a functor that is trivial at the unit object fixes the image
of every state `ψ : 𝟙 ⟶ X`. With the identity functor this is a phase on the objects of `C`; with
the transcription it is a gauge automorphism of the fibres. -/
theorem state_neutral (F : C ⥤ D) (g : F ⟶ F) (hg : g.app (𝟙_ C) = 𝟙 _) {X : C} (ψ : 𝟙_ C ⟶ X) :
    F.map ψ ≫ g.app X = F.map ψ := by
  rw [g.naturality, hg, Category.id_comp]

end States

/-- **Separate volume forms and the nucleon charges.** The four items of the proposition: the charges
of the rank-two form, the charge of a colour, the charges of the proton and the neutron, and the
weights that preserve only the joint form. -/
theorem separate_volume_forms :
    (∀ q' : K, (∀ x, (1 - q') * x = 0 → x = 0) → ∀ X : Fin 2 → Fin 2 → K,
      (Preserves q' X ↔ X 1 0 = 0 ∧ X 0 1 = 0 ∧ X 1 1 = -X 0 0)) ∧
    (∀ c : K, ∑ _i : Fin 3, c = 0 → 3 * c = 0) ∧
    (∀ t c : K, 3 * c = 0 →
      ((t + c) + (t + c) + (-t + c) = t ∧ (t + c) + (-t + c) + (-t + c) = -t) ∧
      ((t + c) + (-t + c) + (-t + c) = 0 ↔ (t + c) + (t + c) + (-t + c) = 0)) ∧
    ∀ y : K, (∑ _i : Fin 2, 3 * y) + (∑ _i : Fin 3, -2 * y) = 0 ∧ (∑ _i : Fin 2, 3 * y) = 6 * y :=
  ⟨fun _ hq X => fibre_charge hq X, fun _ h => colour_charge h,
    fun _ _ hc => ⟨nucleon_charges hc, neutron_neutral_iff hc⟩, hypercharge_not_separate⟩

end QOU.EightfoldWay.ChargeVersusVolumeForms
