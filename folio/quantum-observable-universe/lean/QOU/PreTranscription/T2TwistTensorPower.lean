import Mathlib.Tactic.LinearCombination
import QOU.PreTranscription.T2Sl2Casimir
import QOU.PreTranscription.T2WeightFormulaTwist

/-!
# The twist on tensor powers and on symmetric powers

Let `C` be a braided monoidal category, linear over a commutative ring `k`, with a twist `θ`, and
let `V` be an object with `θ_V = c • 𝟙`. By the balancing axiom the twist of a tensor power of `V`
is `c` to the number of factors, times the full twist braid (`twist_tpow`). So the twist of any
object `Z` that embeds in a tensor power is known as soon as the full twist acts on `Z` by a scalar.

If every crossing acts on `Z` by the scalar `u`, as on a symmetric power, then on `m` factors the
full twist has `m (m - 1)` crossings and

  `θ_Z = c ^ m * u ^ (m * (m - 1))`                                  (`twist_of_symmetric`).

For `U_q(sl₂)` one has `c = u ^ 3` and gets `u ^ (a * (a + 2))`: this proves the Casimir form of the
twist, which `Sl2CasimirTwist` takes as a hypothesis (`sl2CasimirTwist_of_symmetric`). For `sl₃` one
has `u = t ^ 2`, `c = t ^ 8` and gets the value `3 (λ, λ + 2 ρ)` for `λ = a ω₁`
(`weightTwist_of_symmetric`). The value `c ^ 2 = u ^ 6` is itself forced by an invariant vector in
`V ⊗ V` (`twist_sq_of_invariant`).

No field, no semisimplicity and no root-of-unity condition is used.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2TwistTensorPower

open CategoryTheory MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T2TwistScalars
open QOU.PreTranscription.T2Sl2Casimir QOU.PreTranscription.T2WeightFormulaTwist

universe v w

variable {C : Type w} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The tensor power of `V` with `m + 1` factors. -/
def tpow (V : C) : ℕ → C
  | 0 => V
  | m + 1 => tpow V m ⊗ V

/-- The crossing of the last two factors of `(X ⊗ V) ⊗ V`. -/
def last (X V : C) : (X ⊗ V) ⊗ V ⟶ (X ⊗ V) ⊗ V :=
  (α_ X V V).hom ≫ X ◁ (β_ V V).hom ≫ (α_ X V V).inv

/-- The crossings of neighbouring factors of a tensor power. -/
inductive Crossing (V : C) : (m : ℕ) → (tpow V m ⟶ tpow V m) → Prop
  | two : Crossing V 1 (β_ V V).hom
  | last (m : ℕ) : Crossing V (m + 2) (last (tpow V m) V)
  | whisker {m : ℕ} {f : tpow V m ⟶ tpow V m} : Crossing V m f → Crossing V (m + 1) (f ▷ V)

/-- Positive braid words of a given length. -/
inductive Word (V : C) (m : ℕ) : ℕ → (tpow V m ⟶ tpow V m) → Prop
  | nil : Word V m 0 (𝟙 _)
  | cons {l : ℕ} {f g : tpow V m ⟶ tpow V m} :
      Crossing V m f → Word V m l g → Word V m (l + 1) (f ≫ g)

variable {V : C}

theorem Word.single {m : ℕ} {f : tpow V m ⟶ tpow V m} (h : Crossing V m f) : Word V m 1 f := by
  simpa using Word.cons h Word.nil

theorem Word.comp {m l l' : ℕ} {f g : tpow V m ⟶ tpow V m} (hf : Word V m l f)
    (hg : Word V m l' g) : Word V m (l + l') (f ≫ g) := by
  induction hf with
  | nil => simpa using hg
  | cons h _ ih => rw [Category.assoc, Nat.add_right_comm]; exact Word.cons h ih

theorem Word.whisker {m l : ℕ} {f : tpow V m ⟶ tpow V m} (hf : Word V m l f) :
    Word V (m + 1) l (f ▷ V) := by
  induction hf with
  | nil => rw [id_whiskerRight]; exact Word.nil
  | cons h _ ih => rw [comp_whiskerRight]; exact Word.cons h.whisker ih

/-- The monodromy with one more factor. -/
theorem mono_tensor (X V : C) : mono (X ⊗ V) V = last X V ≫ mono X V ▷ V ≫ last X V := by
  rw [mono, braiding_tensor_left_hom, braiding_tensor_right_hom, last, mono]
  simp only [comp_whiskerRight, Category.assoc, Iso.hom_inv_id_assoc]

/-- The last strand runs once around the others: a word of length `2 (m + 1)`. -/
theorem word_mono (V : C) (m : ℕ) : Word V (m + 1) (2 * (m + 1)) (mono (tpow V m) V) := by
  induction m with
  | zero => exact (Word.single Crossing.two).comp (Word.single Crossing.two)
  | succ m ih =>
    have h := (Word.single (Crossing.last (V := V) m)).comp
      (ih.whisker.comp (Word.single (Crossing.last (V := V) m)))
    rw [show 2 * (m + 1 + 1) = 1 + (2 * (m + 1) + 1) by ring,
      show mono (tpow V (m + 1)) V = _ from mono_tensor (tpow V m) V]
    exact h

variable (V) in
/-- The full twist braid on `m + 1` strands. -/
def fullTwist : (m : ℕ) → (tpow V m ⟶ tpow V m)
  | 0 => 𝟙 V
  | m + 1 => fullTwist m ▷ V ≫ mono (tpow V m) V

/-- The full twist on `m + 1` strands has `m (m + 1)` crossings. -/
theorem word_fullTwist (V : C) (m : ℕ) : Word V m (m * (m + 1)) (fullTwist V m) := by
  induction m with
  | zero => exact Word.nil
  | succ m ih =>
    have h := ih.whisker.comp (word_mono V m)
    convert h using 1
    all_goals first | rfl | ring | simp [fullTwist]

/-- The component of a twist, as an endomorphism of `X`. -/
def tw (T : Twist C) (X : C) : X ⟶ X := T.θ.hom.app X

theorem tw_comp (T : Twist C) {X Y : C} (f : X ⟶ Y) : tw T X ≫ f = f ≫ tw T Y :=
  (T.θ.hom.naturality f).symm

theorem tw_tensor (T : Twist C) (X Y : C) :
    tw T (X ⊗ Y) = (tw T X ⊗ₘ tw T Y) ≫ mono X Y := T.balance X Y

/-- The twist of the unit object is the identity. -/
theorem tw_unit (T : Twist C) : tw T (𝟙_ C) = 𝟙 (𝟙_ C) := by
  have hm : mono (𝟙_ C) (𝟙_ C) = 𝟙 _ := by
    simp only [mono, braiding_tensorUnit_left, unitors_equal, Iso.hom_inv_id, Category.comp_id]
  have hb : tw T (𝟙_ C ⊗ 𝟙_ C) = tw T (𝟙_ C) ⊗ₘ tw T (𝟙_ C) := by
    rw [tw_tensor, hm, Category.comp_id]
  have hn := tw_comp T (λ_ (𝟙_ C)).hom
  rw [hb, tensorHom_def', Category.assoc, unitors_equal, rightUnitor_naturality,
    ← unitors_equal, ← Category.assoc, leftUnitor_naturality, Category.assoc] at hn
  have h2 : tw T (𝟙_ C) ≫ tw T (𝟙_ C) = tw T (𝟙_ C) ≫ 𝟙 _ := by
    rw [Category.comp_id, ← cancel_epi (λ_ (𝟙_ C)).hom]; exact hn
  have hi : IsIso (tw T (𝟙_ C)) := inferInstanceAs (IsIso (T.θ.hom.app (𝟙_ C)))
  exact (cancel_epi (tw T (𝟙_ C))).1 h2

section Linear

variable {k : Type*} [CommRing k] [Preadditive C] [Linear k C] [MonoidalPreadditive C]
  [MonoidalLinear k C]

/-- **The twist of a tensor power is the full twist braid**, up to the twists of the factors. -/
theorem twist_tpow (T : Twist C) {c : k} (hV : T.θ.hom.app V = c • 𝟙 V) (m : ℕ) :
    T.θ.hom.app (tpow V m) = c ^ (m + 1) • fullTwist V m := by
  induction m with
  | zero => rw [zero_add, pow_one]; exact hV
  | succ m ih =>
    change tw T (tpow V m ⊗ V) = _ • (fullTwist V m ▷ V ≫ mono (tpow V m) V)
    replace ih : tw T (tpow V m) = _ := ih
    replace hV : tw T V = _ := hV
    rw [tw_tensor, ih, hV, tensorHom_def, MonoidalLinear.whiskerLeft_smul, whiskerLeft_id,
      MonoidalLinear.smul_whiskerRight]
    simp only [Linear.smul_comp, Linear.comp_smul, Category.comp_id, smul_smul, ← pow_succ']
    try rfl

omit [MonoidalPreadditive C] [MonoidalLinear k C] in
/-- A morphism on which every crossing acts by `u` is multiplied by `u ^ l` by a word of length
`l`. -/
theorem comp_word {m l : ℕ} {Z : C} {ι : Z ⟶ tpow V m} {u : k}
    (hι : ∀ f, Crossing V m f → ι ≫ f = u • ι) {f : tpow V m ⟶ tpow V m} (hf : Word V m l f) :
    ι ≫ f = u ^ l • ι := by
  induction hf with
  | nil => simp
  | cons h _ ih => rw [← Category.assoc, hι _ h, Linear.smul_comp, ih, smul_smul, ← pow_succ']

/-- **The twist of an object on which the full twist is a scalar.** -/
theorem twist_of_fullTwist (T : Twist C) {c z : k} (hV : T.θ.hom.app V = c • 𝟙 V) {m : ℕ} {Z : C}
    (ι : Z ⟶ tpow V m) [Mono ι] (hz : ι ≫ fullTwist V m = z • ι) :
    T.θ.hom.app Z = (c ^ (m + 1) * z) • 𝟙 Z := by
  change tw T Z = _
  have h : tw T (tpow V m) = _ := twist_tpow T hV m
  rw [← cancel_mono ι, tw_comp, h, Linear.comp_smul, hz, smul_smul, Linear.smul_comp,
    Category.id_comp]

/-- **The twist of a symmetric power** with `m + 1` factors: `c ^ (m + 1) * u ^ (m * (m + 1))`. -/
theorem twist_of_symmetric (T : Twist C) {c u : k} (hV : T.θ.hom.app V = c • 𝟙 V) {m : ℕ} {Z : C}
    (ι : Z ⟶ tpow V m) [Mono ι] (hι : ∀ f, Crossing V m f → ι ≫ f = u • ι) :
    T.θ.hom.app Z = (c ^ (m + 1) * u ^ (m * (m + 1))) • 𝟙 Z :=
  twist_of_fullTwist T hV ι (comp_word hι (word_fullTwist V m))

/-- An invariant vector in `V ⊗ V` on which the crossing is `v` forces `c ^ 2 * v ^ 2 = 1`. -/
theorem twist_sq_of_invariant (T : Twist C) {c v : k} (hV : T.θ.hom.app V = c • 𝟙 V)
    (ι : 𝟙_ C ⟶ V ⊗ V) (hι : ι ≫ (β_ V V).hom = v • ι) : (c ^ 2 * v ^ 2) • ι = ι := by
  have h := tw_comp T ι
  have h2 : tw T (V ⊗ V) = _ := twist_tensor_scalar k T c c hV hV
  rw [tw_unit, Category.id_comp, h2, Linear.comp_smul, mono, ← Category.assoc, hι,
    Linear.smul_comp, hι, smul_smul, smul_smul] at h
  conv_rhs => rw [h]
  congr 1
  ring

/-- For a braiding in Kauffman form, `β = u + u⁻¹ (cap ≫ cup)` with loop value `-(u² + u⁻²)`, the
crossing on the cup is `-u⁻³`, so the twist of `V` satisfies `c ^ 2 = u ^ 6` on the cup. -/
theorem twist_sq_of_kauffman (T : Twist C) {c : k} {u : kˣ} (hV : T.θ.hom.app V = c • 𝟙 V)
    (cup : 𝟙_ C ⟶ V ⊗ V) (cap : V ⊗ V ⟶ 𝟙_ C)
    (hloop : cup ≫ cap = (-((u : k) ^ 2 + (↑u⁻¹ : k) ^ 2)) • 𝟙 (𝟙_ C))
    (hβ : (β_ V V).hom = (u : k) • 𝟙 (V ⊗ V) + (↑u⁻¹ : k) • (cap ≫ cup)) :
    cup ≫ (β_ V V).hom = (-(↑u⁻¹ : k) ^ 3) • cup ∧ c ^ 2 • cup = (u : k) ^ 6 • cup := by
  have hu : (u : k) * (↑u⁻¹ : k) = 1 := u.mul_inv
  have h : cup ≫ (β_ V V).hom = (-(↑u⁻¹ : k) ^ 3) • cup := by
    rw [hβ, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id,
      ← Category.assoc, hloop, Linear.smul_comp, Category.id_comp, smul_smul, ← add_smul]
    congr 1
    linear_combination (-(u : k)) * hu
  refine ⟨h, ?_⟩
  have h2 := congrArg (fun f => (u : k) ^ 6 • f) (twist_sq_of_invariant T hV cup h)
  simp only [smul_smul] at h2
  rw [← h2]
  congr 1
  have h6 : ((u : k) * (↑u⁻¹ : k)) ^ 6 = 1 := by rw [hu, one_pow]
  linear_combination (-c ^ 2) * h6

/-- **The Casimir form of the twist for `U_q(sl₂)`**, proved: if `θ_V = u ^ 3` and `S a` is the
`a`-th symmetric power, that is, `S 0 = 𝟙` and `S (m + 1)` embeds in `V ^ ⊗ (m + 1)` with every
crossing acting by `u`, then `θ` acts on `S a` by `u ^ (a (a + 2))`. -/
theorem sl2CasimirTwist_of_symmetric (T : Twist C) {u : k} (hV : T.θ.hom.app V = u ^ 3 • 𝟙 V)
    (S : ℕ → C) (e : S 0 ≅ 𝟙_ C) (ι : ∀ m, S (m + 1) ⟶ tpow V m) [∀ m, Mono (ι m)]
    (hι : ∀ m f, Crossing V m f → ι m ≫ f = u • ι m) : Sl2CasimirTwist k T u S where
  twist_V a := by
    cases a with
    | zero =>
      change tw T (S 0) = _
      rw [← cancel_mono e.hom, tw_comp, tw_unit]
      simp [theta]
    | succ m =>
      rw [twist_of_symmetric T hV (ι m) (hι m), theta]
      congr 1
      ring

/-- **The twist of the symmetric powers for `sl₃`**: `3 (λ, λ + 2 ρ)` at `λ = (m + 1) ω₁`. -/
theorem weightTwist_of_symmetric (T : Twist C) {t : k} (hV : T.θ.hom.app V = t ^ 8 • 𝟙 V) {m : ℕ}
    {Z : C} (ι : Z ⟶ tpow V m) [Mono ι] (hι : ∀ f, Crossing V m f → ι ≫ f = t ^ 2 • ι) :
    WeightTwist T Z t (weight3 (m + 1) 0) where
  twist_eq := by
    rw [twist_of_symmetric T hV ι hι, weight3]
    congr 1
    ring

/-- **The twist of a symmetric power**, with its three special cases, in one statement: the general
value; the Casimir exponent for `U_q(sl₂)`; the exponent `3 (λ, λ + 2 ρ)` for `sl₃`; and the
constraint on `c` from an invariant vector, which for a braiding in Kauffman form is `c² = u⁶`. -/
theorem twist_symmetric_power (T : Twist C) {c u : k} (hV : T.θ.hom.app V = c • 𝟙 V) :
    (∀ (m : ℕ) (Z : C) (ι : Z ⟶ tpow V m), Mono ι → (∀ f, Crossing V m f → ι ≫ f = u • ι) →
      T.θ.hom.app Z = (c ^ (m + 1) * u ^ (m * (m + 1))) • 𝟙 Z ∧
      (c = u ^ 3 → T.θ.hom.app Z = u ^ ((m + 1) * (m + 3)) • 𝟙 Z) ∧
      (∀ t : k, c = t ^ 8 → u = t ^ 2 → T.θ.hom.app Z = t ^ weight3 (m + 1) 0 • 𝟙 Z)) ∧
    (∀ (v : k) (ι : 𝟙_ C ⟶ V ⊗ V), ι ≫ (β_ V V).hom = v • ι → (c ^ 2 * v ^ 2) • ι = ι) ∧
    ∀ (w : kˣ) (cup : 𝟙_ C ⟶ V ⊗ V) (cap : V ⊗ V ⟶ 𝟙_ C),
      cup ≫ cap = (-((w : k) ^ 2 + (↑w⁻¹ : k) ^ 2)) • 𝟙 (𝟙_ C) →
      (β_ V V).hom = (w : k) • 𝟙 (V ⊗ V) + (↑w⁻¹ : k) • (cap ≫ cup) →
      cup ≫ (β_ V V).hom = (-(↑w⁻¹ : k) ^ 3) • cup ∧ c ^ 2 • cup = (w : k) ^ 6 • cup := by
  refine ⟨fun m Z ι hm hι => ?_, fun v ι hι => twist_sq_of_invariant T hV ι hι,
    fun w cup cap => twist_sq_of_kauffman T hV cup cap⟩
  have h := twist_of_symmetric T hV ι hι
  refine ⟨h, ?_, ?_⟩
  · rintro rfl
    rw [h]
    congr 1
    ring
  · rintro t rfl rfl
    rw [h, weight3]
    congr 1
    ring

end Linear

end QOU.PreTranscription.T2TwistTensorPower
