/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.AddSample
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.ExistsFineSample
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# The knot type of a closed curve

Under `FineBounds γ δ η M`, every fine inscribed polygon of `γ` (mesh at most `h`, with
`h ≤ δ/8` and `2Mh < η`) is simple, and any two of them are Δ-equivalent:

* `FineBounds.deltaEquiv_of_card_eq`: two fine samples with the same number of times. The fine
  samples of a given size form a convex set, and `deltaEquiv_of_preconnected` joins them.
* `FineBounds.exists_deltaEquiv_add`: a fine sample extends, one time at a time in the closing
  gap, to fine samples of every larger size, each step a Δ-move (`FineBounds.move_snoc`).
* `FineBounds.deltaEquiv_of_fine`: any two fine samples.

`IsKnotTypeOf γ K` says that every sufficiently fine inscribed polygon of `γ` has link type `K`.
`FineBounds.existsUnique_isKnotTypeOf`: under `FineBounds`, there is exactly one such `K`; the
fine samples come from `exists_isFineSample`.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The fine samples of a given size form a convex set. -/
lemma convex_setOf_isFineSample (m : ℕ) (h : ℝ) :
    Convex ℝ {σ : Fin (m + 1) → ℝ | IsFineSample σ h} := by
  intro σ hσ σ' hσ' a b ha hb hab
  have e : ∀ i, (a • σ + b • σ') i = a * σ i + b * σ' i := fun i => rfl
  have e0 := e 0
  have eL := e (Fin.last m)
  have eh : h = a * h + b * h := by rw [← add_mul, hab, one_mul]
  refine ⟨fun i j hij => ?_, fun i hi => ?_, ?_, ?_⟩
  · rw [e, e]
    have d1 := hσ.mono hij; have d2 := hσ'.mono hij
    rcases lt_or_eq_of_le ha with ha' | rfl
    · nlinarith [mul_lt_mul_of_pos_left d1 ha', mul_le_mul_of_nonneg_left d2.le hb]
    · simp only [zero_add] at hab; subst hab; simpa using d2
  · rw [e, e]
    nlinarith [eh, mul_le_mul_of_nonneg_left (hσ.gap i hi) ha,
      mul_le_mul_of_nonneg_left (hσ'.gap i hi) hb]
  · rw [eL, e0]
    rcases lt_or_eq_of_le ha with ha' | rfl
    · nlinarith [mul_lt_mul_of_pos_left hσ.wrap_lt ha', mul_le_mul_of_nonneg_left hσ'.wrap_lt.le hb]
    · simp only [zero_add] at hab; subst hab; simpa using hσ'.wrap_lt
  · rw [eL, e0]
    nlinarith [eh, mul_le_mul_of_nonneg_left hσ.wrap ha, mul_le_mul_of_nonneg_left hσ'.wrap hb]

namespace FineBounds

variable {γ : ℝ → E} {δ η M : ℝ} (hB : FineBounds γ δ η M) {h : ℝ} (hh : h ≤ δ / 8)
  (hMh : 2 * (M * h) < η)
include hB hh hMh

omit hh hMh in
lemma continuous : Continuous γ :=
  (LipschitzWith.of_dist_le' (K := M) fun x y => by
    rw [dist_eq_norm, Real.dist_eq]; exact hB.lip y x).continuous

/-- **Fine samples of one size give Δ-equivalent polygons.** -/
theorem deltaEquiv_of_card_eq {m : ℕ} (hm : 2 ≤ m) {σ σ' : Fin (m + 1) → ℝ}
    (hS : IsFineSample σ h) (hS' : IsFineSample σ' h) :
    DeltaEquiv (knotOf (inscribed γ hm σ) (hB.isSimple_inscribed hm hS hh hMh))
      (knotOf (inscribed γ hm σ') (hB.isSimple_inscribed hm hS' hh hMh)) := by
  obtain ⟨N, rfl⟩ : ∃ N, m = N + 2 := ⟨m - 2, by omega⟩
  let X := {σ : Fin (N + 3) → ℝ | IsFineSample σ h}
  haveI : PreconnectedSpace X :=
    isPreconnected_iff_preconnectedSpace.mp (convex_setOf_isFineSample (N + 2) h).isPreconnected
  let V : X → (i : Fin 1) → Fin ((fun _ => N) i + 3) → E := fun x _ j => γ (x.1 j)
  have hV : ∀ i, Continuous fun x => V x i := fun _ =>
    continuous_pi fun j => hB.continuous |>.comp ((continuous_apply j).comp continuous_subtype_val)
  have hreal : ∀ x : X, PolygonalLink.Realizes (V x)
      (knotOf (inscribed γ hm x.1) (hB.isSimple_inscribed hm x.2 hh hMh)) :=
    fun x => ⟨rfl, fun _ => rfl⟩
  exact PolygonalLink.deltaEquiv_of_preconnected V hV (fun x => ⟨_, hreal x⟩) ⟨σ, hS⟩ ⟨σ', hS'⟩
    (hreal ⟨σ, hS⟩) (hreal ⟨σ', hS'⟩)

/-- **A fine sample extends to every larger size**, by Δ-moves. -/
theorem exists_deltaEquiv_add {m : ℕ} (hm : 2 ≤ m) {σ : Fin (m + 1) → ℝ}
    (hS : IsFineSample σ h) (k : ℕ) :
    ∃ (σ' : Fin (m + k + 1) → ℝ) (hS' : IsFineSample σ' h),
      DeltaEquiv (knotOf (inscribed γ hm σ) (hB.isSimple_inscribed hm hS hh hMh))
        (knotOf (inscribed γ (hm.trans (Nat.le_add_right m k)) σ')
          (hB.isSimple_inscribed _ hS' hh hMh)) := by
  induction k with
  | zero => exact ⟨σ, hS, Relation.EqvGen.refl _⟩
  | succ k ih =>
    obtain ⟨σ', hS', hΔ⟩ := ih
    have h1 : σ' (Fin.last (m + k)) < (σ' (Fin.last (m + k)) + (σ' 0 + 1)) / 2 := by
      linarith [hS'.wrap_lt]
    have h2 : (σ' (Fin.last (m + k)) + (σ' 0 + 1)) / 2 < σ' 0 + 1 := by linarith [hS'.wrap_lt]
    exact ⟨_, hS'.snoc h1 h2, Relation.EqvGen.trans _ _ _ hΔ (Relation.EqvGen.rel _ _
      (hB.move_snoc (hm.trans (Nat.le_add_right m k)) hS' hh hMh h1 h2))⟩

/-- **Any two fine inscribed polygons are Δ-equivalent.** -/
theorem deltaEquiv_of_fine {m m' : ℕ} (hm : 2 ≤ m) (hm' : 2 ≤ m') {σ : Fin (m + 1) → ℝ}
    {σ' : Fin (m' + 1) → ℝ} (hS : IsFineSample σ h) (hS' : IsFineSample σ' h) :
    DeltaEquiv (knotOf (inscribed γ hm σ) (hB.isSimple_inscribed hm hS hh hMh))
      (knotOf (inscribed γ hm' σ') (hB.isSimple_inscribed hm' hS' hh hMh)) := by
  wlog hle : m ≤ m' generalizing m m'
  · exact Relation.EqvGen.symm _ _ (this hm' hm hS' hS (by omega))
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hle
  obtain ⟨σ'', hS'', hΔ⟩ := hB.exists_deltaEquiv_add hh hMh hm hS k
  exact Relation.EqvGen.trans _ _ _ hΔ (hB.deltaEquiv_of_card_eq hh hMh _ hS'' hS')

end FineBounds

/-- `K` is **the knot type of the closed curve `γ`**: every sufficiently fine inscribed polygon of
`γ` is a knot of type `K`. -/
def IsKnotTypeOf (γ : ℝ → E) (K : Quotient (deltaSetoid (𝕜 := ℝ) (E := E))) : Prop :=
  ∃ h > 0, ∀ (m : ℕ) (hm : 2 ≤ m) (σ : Fin (m + 1) → ℝ), IsFineSample σ h →
    ∀ hP : (inscribed γ hm σ).IsSimple, Quotient.mk _ (knotOf _ hP) = K

/-- **A closed curve with `FineBounds` has exactly one knot type.** -/
theorem FineBounds.existsUnique_isKnotTypeOf {γ : ℝ → E} {δ η M : ℝ} (hB : FineBounds γ δ η M) :
    ∃! K, IsKnotTypeOf γ K := by
  have hδ := hB.delta_pos; have hη := hB.eta_pos; have hM := hB.M_nonneg
  set h₀ := min (δ / 8) (η / (2 * (M + 1)))
  have h₀pos : 0 < h₀ := lt_min (by positivity) (by positivity)
  have hh : h₀ ≤ δ / 8 := min_le_left _ _
  have hMh : 2 * (M * h₀) < η := by
    have hb : h₀ * (2 * (M + 1)) ≤ η := (le_div_iff₀ (by positivity)).mp (min_le_right _ _)
    nlinarith
  obtain ⟨m₀, hm₀, σ₀, hS₀⟩ := exists_isFineSample h₀pos
  refine ⟨Quotient.mk _ (knotOf _ (hB.isSimple_inscribed hm₀ hS₀ hh hMh)), ⟨h₀, h₀pos,
    fun m hm σ hS hP => Quotient.sound (hB.deltaEquiv_of_fine hh hMh hm hm₀ hS hS₀)⟩, ?_⟩
  rintro K ⟨h', h'pos, hK⟩
  obtain ⟨m, hm, σ, hS⟩ := exists_isFineSample (lt_min h₀pos h'pos)
  have hS₁ := hS.of_le (min_le_left h₀ h')
  rw [← hK m hm σ (hS.of_le (min_le_right h₀ h')) (hB.isSimple_inscribed hm hS₁ hh hMh)]
  exact Quotient.sound (hB.deltaEquiv_of_fine hh hMh hm hm₀ hS₁ hS₀)

end QOU.MathlibExt.PL
