import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.TriTermSmulScale

/-!
# The terms of the straight triangles are invariant under the group

Archimedean step: T3 LabelSystem.triTerm_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {u : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **Invariance.** Let `g` map the labelled points `a` to the labelled points `b`: the positions as points of the closed upper half space, the
linear forms up to a common sign, and the logarithms. If the frame is invariant under `g`, the two triangles have the same term. -/
theorem LabelSystem.triTerm_smul (L : LabelSystem u A) (g : SL2) {a b : Fin 3 → A} {w : Fin 3 → ℝ} (hw : ∀ i, 0 < w i)
    (hpos : ∀ i, hermAct (ent g) (hermVec (L.pos (a i))) = w i • hermVec (L.pos (b i))) {ε : ℂ} (hε : ε ^ 2 = 1)
    (hx : ∀ i j, L.x (b i) 0 * toSL2C g 0 j + L.x (b i) 1 * toSL2C g 1 j = ε * L.x (a i) j) (hc : ∀ i j, L.c (b i) (b j) = L.c (a i) (a j))
    (hl : ∀ i, ∀ p ∈ L.N (a i), L.l (b i) (toSL2C g • p) = L.l (a i) p) {β β' : (Fin 3 → ℝ) → SL2C} {U U' : Set (Fin 3 → ℝ)}
    (hu : ∀ p ∈ upperHalfSpace, toSL2C g • p ∈ U' → SameFrame (u (toSL2C g • p)) (toSL2C g * u p)) (h : IsSheet u U β) (h' : IsSheet u U' β')
    (hra : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ a) r) (hrb : ∀ r ∈ corner ℝ 2, 0 < rad (L.pos ∘ b) r)
    (hUa : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ U) (hUb : ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ b) r ∈ U')
    (hNa : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a) r ∈ L.N (a i)) (hNb : ∀ i, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ b) r ∈ L.N (b i)) :
    L.triTerm β' b = L.triTerm β a := by
  have hedge : ∀ t ∈ Set.Icc (0 : ℝ) 1, (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 := fun t ht =>
    ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩
  have h := L.triTerm_smul_scale L g hw hpos hε one_ne_zero (m := 0) (fun j => by rw [one_mul]; exact hx 0 j) (fun i _ => hx i)
    (fun i _ => by rw [add_zero]; exact hc 0 i) (hc 1 2) (fun p hp => by rw [add_zero]; exact hl 0 p hp) (fun i _ => hl i) hu h h'
    (fun r hr => hra r hr.1) (fun r hr => hrb r hr.1) (fun r hr => ⟨hUa r hr.1, hNa 0 r hr.1⟩) (fun r hr => ⟨hUb r hr.1, hNb 0 r hr.1⟩)
    (fun i _ t ht => hNa i _ (hedge t ht)) fun i _ t ht => hNb i _ (hedge t ht)
  rw [h, zero_div, zero_mul, map_zero, add_zero]

end QOU.HyperbolicVolume.Neumann
