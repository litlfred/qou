import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Reflect.SndPosOfBfPos

/-!
# The two halves of a prism have the same volume

The reflection in the truncating plane at the vertex `i` changes the coordinate `xᵢ` to
`2 ∑ cᵢⱼ xⱼ - xᵢ` and keeps the others, so it exchanges the two halves of the prism.

The other steps are in the modules of `Reflect/`, one theorem in each.

Archimedean step: T3 vol_prism_halves
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedRegions

variable {K : Fin 4 → ℝ × ℂ × ℝ} {w : Fin 4 → Fin 4 → ℝ} {s c r : Fin 4 → Fin 4 → ℝ}

/-- The reflection as a linear map. -/
noncomputable def reflL (N : ℝ × ℂ × ℝ) : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ where
  toFun := refl N
  map_add' := refl_add N
  map_smul' := refl_smul N

theorem vol_prism_halves (hw₁ : ∀ Y, Y = ∑ i, lin (w i) Y • K i)
    (hw : ∀ i j, lin (w i) (K j) = if j = i then 1 else 0)
    (h₁ : ∀ i, Bf (K i) (K i) = -1) (h₂ : ∀ i j, i ≠ j → Bf (K i) (K j) = c i j)
    (hr : ∀ i j, r i j = 2 * c i j - s i j) (hs : ∀ i j, 0 ≤ s i j) (hc : ∀ i j, 0 ≤ c i j)
    (i : Fin 4) :
    H3.vol {p | (∀ j, 0 ≤ lin (w j) (liftH p)) ∧
        off c (fun j => lin (w j) (liftH p)) i < lin (w i) (liftH p) ∧
        lin (w i) (liftH p) < off r (fun j => lin (w j) (liftH p)) i} =
      H3.vol {p | (∀ j, 0 ≤ lin (w j) (liftH p)) ∧
        off s (fun j => lin (w j) (liftH p)) i < lin (w i) (liftH p) ∧
        lin (w i) (liftH p) < off c (fun j => lin (w j) (liftH p)) i} := by
  set x : ℝ × ℂ × ℝ → Fin 4 → ℝ := fun Y j => lin (w j) Y with hx
  have hoff : ∀ (a : Fin 4 → Fin 4 → ℝ) (y z : Fin 4 → ℝ), (∀ j, j ≠ i → y j = z j) →
      off a y i = off a z i := fun a y z h => by
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs with hj
    · rfl
    · rw [h j hj]
  have hR : ∀ Y j, x (refl (K i) Y) j = if j = i then 2 * off c (x Y) i - x Y i else x Y j := by
    intro Y j
    simp only [x, refl_apply, lin_add, lin_smul, hw, Bf_vertex hw₁ h₁ h₂]
    split_ifs with h h' h'
    · rw [h]; ring
    · exact absurd h.symm h'
    · exact absurd h'.symm h
    · ring
  have hpos : ∀ (a : Fin 4 → Fin 4 → ℝ), (∀ i j, 0 ≤ a i j) → ∀ y : Fin 4 → ℝ,
      (∀ j, j ≠ i → 0 ≤ y j) → off a y i < y i → ∀ j, 0 ≤ y j := by
    intro a ha y hy h j
    by_cases hj : j = i
    · rw [hj]
      refine le_trans (Finset.sum_nonneg fun l _ => ?_) h.le
      split_ifs with hl
      · exact le_rfl
      · exact mul_nonneg (ha i l) (hy l hl)
    · exact hy j hj
  have hroff : ∀ y : Fin 4 → ℝ, off r y i = 2 * off c y i - off s y i := fun y => by
    simp only [off, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    split_ifs
    · ring
    · rw [hr]; ring
  have key := vol_preimage_lorentz (A := reflL (K i)) (B := reflL (K i)) (Bf_refl (h₁ i))
    (refl_refl (h₁ i)) (p₀ := ⟨0, 1, one_pos⟩) (snd_pos_of_Bf_pos (p := ⟨0, 1, one_pos⟩) (by
        have := Bf_refl (h₁ i) (liftH ⟨0, 1, one_pos⟩) (liftH ⟨0, 1, one_pos⟩)
        have e : ∀ X : ℝ × ℂ × ℝ, Bf X X = Q X := fun X => by simp only [Bf, Q_eq]; ring
        rw [e, e] at this
        show 0 < Q (refl (K i) _)
        rw [this, Q_liftH]; norm_num) (by
        have := Bf_add_smul (liftH ⟨0, 1, one_pos⟩) (liftH ⟨0, 1, one_pos⟩) (K i)
          (2 * Bf (K i) (liftH ⟨0, 1, one_pos⟩)) 0
        rw [zero_smul, add_zero] at this
        show 0 < Bf (refl (K i) _) _
        rw [refl_apply, this]
        have h := Bf_liftH_pos ⟨0, 1, one_pos⟩ ⟨0, 1, one_pos⟩
        nlinarith [sq_nonneg (Bf (K i) (liftH ⟨0, 1, one_pos⟩))]))
    (s := {Y | (∀ j, 0 ≤ x Y j) ∧ off s (x Y) i < x Y i ∧ x Y i < off c (x Y) i}) (by
      rintro Y ⟨h1, h2, h3⟩ ρ hρ
      have e : x (ρ • Y) = fun j => ρ * x Y j := funext fun j => lin_smul _ _ _
      have e' : ∀ a : Fin 4 → Fin 4 → ℝ, off a (fun j => ρ * x Y j) i = ρ * off a (x Y) i :=
        fun a => by
          simp only [off, Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          split_ifs <;> ring
      refine ⟨fun j => ?_, ?_, ?_⟩
      · rw [e]; exact mul_nonneg hρ.le (h1 j)
      · rw [e, e']; exact mul_lt_mul_of_pos_left h2 hρ
      · rw [e, e']; exact mul_lt_mul_of_pos_left h3 hρ)
  refine Eq.trans ?_ key
  congr 1
  ext p
  set Y := liftH p
  have hc' : off c (x (refl (K i) Y)) i = off c (x Y) i := hoff c _ _ fun j hj => by
    rw [hR, if_neg hj]
  have hs' : off s (x (refl (K i) Y)) i = off s (x Y) i := hoff s _ _ fun j hj => by
    rw [hR, if_neg hj]
  have hi : x (refl (K i) Y) i = 2 * off c (x Y) i - x Y i := by rw [hR, if_pos rfl]
  change ((∀ j, 0 ≤ x Y j) ∧ off c (x Y) i < x Y i ∧ x Y i < off r (x Y) i) ↔
    (∀ j, 0 ≤ x (refl (K i) Y) j) ∧ off s (x (refl (K i) Y)) i < x (refl (K i) Y) i ∧
      x (refl (K i) Y) i < off c (x (refl (K i) Y)) i
  rw [hroff]
  constructor
  · rintro ⟨h1, h2, h3⟩
    have a : off s (x (refl (K i) Y)) i < x (refl (K i) Y) i := by rw [hs', hi]; linarith
    refine ⟨hpos s hs _ (fun j hj => ?_) a, a, by rw [hc', hi]; linarith⟩
    rw [hR, if_neg hj]; exact h1 j
  · rintro ⟨h1, h2, h3⟩
    rw [hs', hi] at h2
    rw [hc', hi] at h3
    have a : off c (x Y) i < x Y i := by linarith
    refine ⟨hpos c hc _ (fun j hj => ?_) a, a, by linarith⟩
    have := h1 j
    rwa [hR, if_neg hj] at this

end QOU.HyperbolicVolume.TruncatedTetrahedron
