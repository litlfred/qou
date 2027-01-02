import BraidKnotOctonion.RibbonTwoEigenvalueLoop
import MathlibExt.StrandDuality

/-!
# The time and the loop value of a strand of degree `k` in a ribbon category

Let `V` be a strand of degree `k + 1` with trivial determinant, whose crossing has the eigenvalues
`a` and `-b`. Let its twist be the unit `s`, and let `d` be the value of its loop, closed with the
twist.

* `curlFree`: the loop without the twist, which closes one crossing to the identity.
* `degree_loop`: `a ^ (k + 1) d = s [k + 1]` and `s² b ^ k = a ^ (k + 2)`.
* `degree_time`: `(s b ^ k) ^ (k + 1) = 1`, because the time of the vacuum is trivial.
* `odd_degree_time`: `(s b ^ k)² = 1`, and `s b ^ k = 1` when the degree `k + 1` is odd.

For `a = r q` and `b = r q⁻¹` this is `s² = r² q ^ (2 (k + 1))`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RibbonStrandOfDegree

open CategoryTheory MonoidalCategory Category BraidedCategory QOU.MathlibExt
open _root_.MathlibExt MathlibExt.ForceOfAStrand RibbonTwoEigenvalueLoop

section Braided

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- **Closing the first strand with the braided cup cancels the curl.** -/
theorem closeFirst_braiding (V V' : C) [ExactPairing V V'] :
    closeFirst (η_ V V' ≫ (β_ V V').hom) (ε_ V V') (β_ V V).hom = 𝟙 V := by
  have hex : (β_ V V').hom ▷ V ≫ (α_ V' V V).hom ≫ V' ◁ (β_ V V).hom ≫ (α_ V' V V).inv =
      (α_ V V' V).hom ≫ (β_ V (V' ⊗ V)).hom := by
    rw [braiding_tensor_right_hom, Iso.hom_inv_id_assoc]
  have hn : (β_ V (V' ⊗ V)).hom ≫ ε_ V V' ▷ V = V ◁ ε_ V V' ≫ (ρ_ V).hom ≫ (λ_ V).inv := by
    rw [← braiding_naturality_right, braiding_tensorUnit_right]
  calc closeFirst (η_ V V' ≫ (β_ V V').hom) (ε_ V V') (β_ V V).hom
      = (λ_ V).inv ≫ η_ V V' ▷ V ≫ ((β_ V V').hom ▷ V ≫ (α_ V' V V).hom ≫
          V' ◁ (β_ V V).hom ≫ (α_ V' V V).inv) ≫ ε_ V V' ▷ V ≫ (λ_ V).hom := by
        simp only [closeFirst, comp_whiskerRight, assoc]
    _ = (λ_ V).inv ≫ (η_ V V' ▷ V ≫ (α_ V V' V).hom ≫ V ◁ ε_ V V') ≫ (ρ_ V).hom := by
        rw [hex]; simp only [assoc]; rw [reassoc_of% hn]; simp
    _ = 𝟙 V := by rw [ExactPairing.evaluation_coevaluation]; simp

end Braided

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [Preadditive C]
  [MonoidalPreadditive C] {R : Type*} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The loop without the twist**: one crossing closes to the identity. -/
def curlFree (V V' : C) [ExactPairing V V'] (d : R)
    (h : η_ V V' ≫ (β_ V V').hom ≫ ε_ V V' = d • 𝟙 (𝟙_ C)) : Loop V d where
  back := V'
  cup := η_ V V' ≫ (β_ V V').hom
  cap := ε_ V V'
  value := by rw [assoc]; exact h
  curl := closeFirst_braiding V V'

/-- **The time and the loop of a strand of degree `k + 1`.** -/
theorem degree_loop [RightRigidCategory C] [RibbonCategory C] {a b a' b' d : R} (s : Rˣ) {V : C}
    {k : ℕ} (h : TwoEigenvalues a b V) (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (hR : ∀ r t : R, r • 𝟙 (𝟙_ C) = t • 𝟙 (𝟙_ C) → r = t)
    (hV : ∀ r t : R, r • 𝟙 V = t • 𝟙 V → r = t)
    (T : ExteriorPower (-b) V (k + 1)) (t : T.obj ≅ 𝟙_ C)
    (top : ∀ {Z : C} (f : copies V (k + 2) ⟶ Z), Antisymm (-b) f → f = 0)
    (hθ : BalancedCategory.twist V = (s : R) • 𝟙 V)
    (hd : qDimTwistedWith V Vᘁ = d • 𝟙 (𝟙_ C)) :
    a ^ (k + 1) * d = s * qnum a b (k + 1) ∧ (s : R) ^ 2 * b ^ k = a ^ (k + 2) := by
  have si := s.inv_mul
  have h0 : η_ V Vᘁ ≫ (β_ V Vᘁ).hom ≫ ε_ V Vᘁ = (((s⁻¹ : Rˣ) : R) * d) • 𝟙 (𝟙_ C) := by
    rw [mul_smul, ← hd, qDimTwistedWith, hθ]
    simp [smul_smul]
  have e1 : a ^ (k + 1) * (((s⁻¹ : Rˣ) : R) * d) = qnum a b (k + 1) :=
    hR _ _ ((curlFree V Vᘁ _ h0).dimension h hu (volumePair h hu T t) top)
  have e2 : (a - b) * d = s - a * b * (s⁻¹ : Rˣ) := by
    have := two_eigenvalue_loop V a (-b) d s (by
      rw [show (β_ V V).hom ≫ (β_ V V).hom = _ from h, sub_eq_add_neg, mul_neg, neg_smul,
        sub_neg_eq_add]) hθ hd
    have := hV _ _ this
    linear_combination this
  have e3 : a ^ (k + 1) * d = s * qnum a b (k + 1) := by
    linear_combination (s : R) * e1 - a ^ (k + 1) * d * si
  refine ⟨e3, ?_⟩
  have g := qnum_geom a b (k + 1)
  have e4 : b * ((s : R) ^ 2 * b ^ k - a ^ (k + 2)) = 0 := by
    linear_combination -(s : R) * a ^ (k + 1) * e2 + (s : R) * (a - b) * e3 +
      (s : R) ^ 2 * g + a ^ (k + 2) * b * si
  linear_combination b' * e4 - ((s : R) ^ 2 * b ^ k - a ^ (k + 2)) * hb

/-- **One strand once around `k` others**, in front of an antisymmetric map. -/
theorem turn_acts (c : R) (V : C) :
    ∀ k, Acts c V (k + 1) ((β_ V (copies V k)).hom ≫ (β_ (copies V k) V).hom) (c ^ (2 * k))
  | 0 => by
    have e : (β_ V (copies V 0)).hom ≫ (β_ (copies V 0) V).hom = 𝟙 (copies V 1) := by
      change (β_ V (𝟙_ C)).hom ≫ (β_ (𝟙_ C) V).hom = 𝟙 _
      simp
    rw [e, Nat.mul_zero, pow_zero]
    exact .id _
  | k + 1 => by
    have e : (β_ V (copies V (k + 1))).hom ≫ (β_ (copies V (k + 1)) V).hom =
        firstCrossing V k ≫ V ◁ ((β_ V (copies V k)).hom ≫ (β_ (copies V k) V).hom) ≫
          firstCrossing V k := by
      change (β_ V (V ⊗ copies V k)).hom ≫ (β_ (V ⊗ copies V k) V).hom = _
      simp only [braiding_tensor_right_hom, braiding_tensor_left_hom, firstCrossing,
        MonoidalCategory.whiskerLeft_comp, assoc, Iso.inv_hom_id_assoc]
    rw [e, show c ^ (2 * (k + 1)) = c * (c ^ (2 * k) * c) by ring]
    exact .comp (.crossing (.first k)) (.comp (turn_acts c V k).whisker (.crossing (.first k)))

/-- **The time of `k` copies**, in front of an antisymmetric map. -/
theorem twist_acts [BalancedCategory C] (c s : R) {V : C}
    (hθ : BalancedCategory.twist V = s • 𝟙 V) :
    ∀ k, Acts c V k (BalancedCategory.twist (copies V k)) (s ^ k * c ^ (k * (k - 1)))
  | 0 => by
    rw [show BalancedCategory.twist (copies V 0) = 𝟙 _ from BalancedCategory.twist_unit]
    simpa using Acts.id (c := c) (Y := V) 0
  | k + 1 => by
    have e : BalancedCategory.twist (copies V (k + 1)) =
        ((β_ V (copies V k)).hom ≫ (β_ (copies V k) V).hom) ≫
          (s • 𝟙 (copies V (k + 1))) ≫ V ◁ BalancedCategory.twist (copies V k) := by
      change BalancedCategory.twist (V ⊗ copies V k) = _
      rw [BalancedCategory.twist_tensor, hθ, tensorHom_def]
      simp [MonoidalLinear.smul_whiskerRight]
    have r := Acts.comp (turn_acts c V k)
      (Acts.comp (Acts.smul s (.id _)) (twist_acts c s hθ k).whisker)
    rw [e]
    convert r using 1
    rcases k with _ | k
    · simp
    · simp only [Nat.add_sub_cancel]; ring

/-- **The time of the volume form is trivial**: `(s b ^ k) ^ (k + 1) = 1` in degree `k + 1`. -/
theorem degree_time [BalancedCategory C] {a b : R} {V : C} (s : R) {k : ℕ}
    (h : TwoEigenvalues a b V) (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (hR : ∀ r t : R, r • 𝟙 (𝟙_ C) = t • 𝟙 (𝟙_ C) → r = t)
    (T : ExteriorPower (-b) V (k + 1)) (t : T.obj ≅ 𝟙_ C)
    (hθ : BalancedCategory.twist V = s • 𝟙 V) : (s * b ^ k) ^ (k + 1) = 1 := by
  let S := volumePair h hu T t
  have e := (twist_acts (-b) s hθ (k + 1)).comp_antisymm S.anti
  rw [BalancedCategory.twist_naturality, BalancedCategory.twist_unit, comp_id] at e
  have e' := congrArg (fun f => S.covol ≫ f) e
  simp only [Linear.comp_smul] at e'
  rw [S.covol_vol] at e'
  have e1 : (1 : R) = s ^ (k + 1) * (-b) ^ ((k + 1) * (k + 1 - 1)) :=
    hR _ _ (by rw [one_smul]; exact e')
  rw [e1, Nat.add_sub_cancel, mul_pow, ← pow_mul, Even.neg_pow
    (by rw [mul_comm]; exact Nat.even_mul_succ_self k), mul_comm k]

/-- **In odd degree the time is the inverse of `b ^ k`.** In every degree `k + 1` the square of
`s b ^ k` is `1`. For odd `k + 1` also `s b ^ k = 1`. -/
theorem odd_degree_time [RightRigidCategory C] [RibbonCategory C] {a b a' b' d : R} (s : Rˣ)
    {V : C} {k : ℕ} (h : TwoEigenvalues a b V) (ha : a * a' = 1) (hb : b * b' = 1)
    (hu : ∀ i, 0 < i → i ≤ k + 1 → IsUnit (qnum a b i))
    (hR : ∀ r t : R, r • 𝟙 (𝟙_ C) = t • 𝟙 (𝟙_ C) → r = t)
    (hV : ∀ r t : R, r • 𝟙 V = t • 𝟙 V → r = t)
    (T : ExteriorPower (-b) V (k + 1)) (t : T.obj ≅ 𝟙_ C)
    (top : ∀ {Z : C} (f : copies V (k + 2) ⟶ Z), Antisymm (-b) f → f = 0)
    (hθ : BalancedCategory.twist V = (s : R) • 𝟙 V)
    (hd : qDimTwistedWith V Vᘁ = d • 𝟙 (𝟙_ C)) :
    ((s : R) * b ^ k) ^ 2 = 1 ∧ (Even k → (s : R) * b ^ k = 1) := by
  have h1 := (degree_loop s h ha hb hu hR hV T t top hθ hd).2
  have h2 : a ^ (k + 2) * b ^ k = 1 :=
    hV _ _ (by rw [one_smul]; exact (volumePair h hu T t).scale h ha hb hu top)
  have h3 : ((s : R) * b ^ k) ^ 2 = 1 := by linear_combination b ^ k * h1 + h2
  refine ⟨h3, fun ⟨m, hm⟩ => ?_⟩
  have h4 := degree_time (s : R) h hu hR T t hθ
  have e : ((s : R) * b ^ k) ^ (k + 1) = (((s : R) * b ^ k) ^ 2) ^ m * (s * b ^ k) := by
    rw [← pow_mul, ← pow_succ]; congr 1; omega
  rwa [e, h3, one_pow, one_mul] at h4

end QOU.BraidKnot.RibbonStrandOfDegree
